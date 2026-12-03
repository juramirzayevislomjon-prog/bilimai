"""Talaba progressi: talaba, ota-ona va o'qituvchi uchun umumiy hisob."""
from collections import defaultdict

from django.contrib.auth import get_user_model

from .models import Attempt, LanguageProfile, Quiz

User = get_user_model()


def _mastery(student_ids):
    """Har bir talaba uchun: mavzular bo'yicha eng yaxshi natijalarning o'rtachasi."""
    best = defaultdict(dict)  # student -> topic -> best score
    qs = Attempt.objects.filter(student_id__in=student_ids, quiz__kind=Quiz.Kind.TEACHER).values_list(
        "student_id", "quiz__topic_id", "score"
    )
    for sid, tid, score in qs:
        best[sid][tid] = max(best[sid].get(tid, 0), score)
    return {sid: (sum(t.values()) / len(t) if t else None) for sid, t in ((s, best.get(s, {})) for s in student_ids)}


def group_rating(student):
    """Maxfiylikni saqlaydigan reyting: boshqa talabalarning ismlari ko'rsatilmaydi."""
    peers = User.objects.filter(
        role=User.Role.STUDENT, institution__iexact=student.institution, group__iexact=student.group
    ).values_list("id", flat=True)
    mastery = _mastery(list(peers))
    ranked = sorted(((sid, m) for sid, m in mastery.items() if m is not None), key=lambda x: -x[1])
    rows = [{"position": i + 1, "score": round(m, 1), "is_me": sid == student.id} for i, (sid, m) in enumerate(ranked)]
    me = next((r for r in rows if r["is_me"]), None)
    return {
        "group": student.group,
        "position": me["position"] if me else None,
        "total": len(rows),
        "rows": rows[:30] if not me or me["position"] <= 30 else rows[:29] + [me],
    }


def compute_progress(student):
    attempts = list(
        Attempt.objects.filter(student=student).select_related("quiz__topic__subject").order_by("-created_at")
    )
    teacher_attempts = [a for a in attempts if a.quiz.kind == Quiz.Kind.TEACHER and a.quiz.topic_id]

    subjects = {}
    for a in teacher_attempts:
        topic = a.quiz.topic
        subj = subjects.setdefault(topic.subject_id, {"id": topic.subject_id, "name": topic.subject.name, "topics": {}})
        t = subj["topics"].setdefault(topic.id, {"id": topic.id, "title": topic.title, "best": 0, "attempts": 0,
                                                  "first": None, "last": None})
        t["best"] = max(t["best"], a.score)
        t["attempts"] += 1
        t["last"] = t["last"] if t["last"] is not None else a.score  # birinchi uchragani eng yangisi
        t["first"] = a.score  # oxirgi uchragani eng eskisi
    subject_list = []
    for s in subjects.values():
        topics = list(s["topics"].values())
        s["topics"] = topics
        s["mastery"] = round(sum(t["best"] for t in topics) / len(topics), 1)
        subject_list.append(s)

    all_topics = [t for s in subject_list for t in s["topics"]]
    weak = sorted((t for t in all_topics if t["best"] < 60), key=lambda t: t["best"])
    mastery = round(sum(t["best"] for t in all_topics) / len(all_topics), 1) if all_topics else None

    history = [
        {"id": a.id, "quiz_title": a.quiz.title, "kind": a.quiz.kind,
         "topic_title": a.quiz.topic.title if a.quiz.topic else "", "score": a.score,
         "correct_count": a.correct_count, "total": a.total, "created_at": a.created_at}
        for a in attempts[:30]
    ]
    timeline = [{"date": a.created_at.date().isoformat(), "score": a.score} for a in reversed(teacher_attempts[:20])]

    return {
        "mastery": mastery,
        "attempts_count": len(attempts),
        "subjects": subject_list,
        "weak_topics": weak,
        "history": history,
        "timeline": timeline,
        "rating": group_rating(student) if student.group else None,
        "languages": [
            {"language": p.language, "level": p.level, "lessons_completed": p.lessons_completed}
            for p in LanguageProfile.objects.filter(user=student)
        ],
    }


def progress_summary(student) -> str:
    """AI yordamchi uchun talaba progressining qisqa, anonim matni (ism va guruh nomisiz)."""
    p = compute_progress(student)
    lines = []
    if p["mastery"] is None:
        lines.append("Talaba hali o'qituvchi testlarini topshirmagan.")
    else:
        lines.append(f"Umumiy o'zlashtirish: {p['mastery']}%. Topshirilgan testlar soni: {p['attempts_count']}.")
    if p["rating"] and p["rating"]["position"]:
        lines.append(f"Guruhdagi o'rni: {p['rating']['position']} / {p['rating']['total']}.")
    for s in p["subjects"]:
        topics = ", ".join(f"{t['title']} — eng yaxshi {t['best']}% ({t['attempts']} urinish)" for t in s["topics"])
        lines.append(f"Fan «{s['name']}»: o'zlashtirish {s['mastery']}%. Mavzular: {topics}.")
    if p["weak_topics"]:
        lines.append("Zaif mavzular (60% dan past): " + ", ".join(f"{t['title']} ({t['best']}%)" for t in p["weak_topics"]) + ".")
    recent = [h for h in p["history"][:5]]
    if recent:
        lines.append("Oxirgi testlar: " + "; ".join(
            f"{h['quiz_title']} — {h['score']}% ({h['correct_count']}/{h['total']}, {h['created_at']:%Y-%m-%d})" for h in recent) + ".")
    if p["languages"]:
        names = {"en": "Ingliz", "ru": "Rus"}
        lines.append("Til darajalari: " + ", ".join(
            f"{names.get(l['language'], l['language'])} {l['level'] or 'aniqlanmagan'} ({l['lessons_completed']} dars)" for l in p["languages"]) + ".")
    return "\n".join(lines)
