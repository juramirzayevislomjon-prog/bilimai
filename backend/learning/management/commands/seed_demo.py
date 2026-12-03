import random
from datetime import timedelta

from django.core.files.base import ContentFile
from django.core.management.base import BaseCommand
from django.db import transaction
from django.utils import timezone

from accounts.models import ParentLink, User
from learning import ai
from learning.demo_content import CHAT, COURSES, MAIN_STUDENT_PLAN, STUDENTS, TEACHERS
from learning.models import (
    Attempt, AttemptAnswer, ChatMessage, Choice, LanguageProfile, Material, Question, Quiz, Subject, Topic,
)

PASSWORD = "Demo12345!"
INSTITUTION = "Demo universiteti"
DAYS = 35


class Command(BaseCommand):
    help = (
        "Demo ma'lumotlar: o'qituvchilar, ~17 talaba (3 guruh), ota-onalar, 4 fan, mavzular, materiallar, "
        "testlar va so'nggi 5 haftadagi natijalar. Takroriy ishga tushirish xavfsiz."
    )

    def add_arguments(self, parser):
        parser.add_argument("--reset", action="store_true", help="Avvalgi demo ma'lumotlarni o'chirib qayta yaratish")

    def handle(self, *args, **options):
        if options["reset"]:
            User.objects.filter(username__in=self._demo_usernames()).delete()
        if User.objects.filter(username="teacher").exists():
            self.stdout.write("Demo ma'lumotlar allaqachon mavjud (qayta yaratish: seed_demo --reset).")
            return
        # Demo yaratishda tashqi AI chaqirilmaydi
        ai.provider = lambda: "mock"
        self.rnd = random.Random(2026)
        self.now = timezone.now()
        with transaction.atomic():
            self._seed()
        self.stdout.write(self.style.SUCCESS(
            f"Demo tayyor. Loginlar: teacher, teacher2, student, student2..17, parent, parent2, admin — parol: {PASSWORD}"
        ))

    @staticmethod
    def _demo_usernames():
        return ["teacher", "teacher2", "parent", "parent2", "admin"] + [s[0] for s in STUDENTS]

    # ------------------------------------------------------------------
    def _user(self, username, role, **extra):
        extra.setdefault("institution", INSTITUTION)
        u = User(username=username, role=role, **extra)
        u.set_password(PASSWORD)
        u.save()
        return u

    def _ago(self, days, hour=None):
        dt = self.now - timedelta(days=days)
        return dt.replace(hour=hour if hour is not None else self.rnd.randint(9, 21), minute=self.rnd.randint(0, 59))

    def _seed(self):
        teachers = {login: self._user(login, "teacher", **data) for login, data in TEACHERS.items()}
        students = []
        for login, name, course, group, ability in STUDENTS:
            u = self._user(login, "student", full_name=name, course=course, group=group,
                           email=f"{login}@demo.uz")
            students.append((u, ability))
        main = students[0][0]
        main.birth_date = "2006-04-12"
        main.phone = "+998 90 000 00 00"
        main.save()

        parent = self._user("parent", "parent", full_name="Aliyev Bahodir Karimovich", institution="")
        parent2 = self._user("parent2", "parent", full_name="Aliyeva Gulnora Saidovna", institution="")
        ParentLink.objects.create(parent=parent, student=main, relation="Otasi",
                                  status=ParentLink.Status.APPROVED, decided_at=self._ago(20))
        ParentLink.objects.create(parent=parent2, student=main, relation="Onasi")  # talaba tasdig'ini kutmoqda
        ParentLink.objects.create(parent=parent2, student=students[4][0], relation="Onasi",
                                  status=ParentLink.Status.APPROVED, decided_at=self._ago(15))
        if not User.objects.filter(is_superuser=True).exists():
            User.objects.create_superuser("admin", "", PASSWORD, role="teacher", full_name="Administrator",
                                          institution=INSTITUTION)

        quizzes = []  # (quiz, topic_title, questions)
        for course in COURSES:
            teacher = teachers[course["teacher"]]
            subject = Subject.objects.create(teacher=teacher, name=course["subject"], description=course["description"])
            Subject.objects.filter(pk=subject.pk).update(created_at=self._ago(DAYS + 5))
            for order, t in enumerate(course["topics"], start=1):
                topic = Topic.objects.create(subject=subject, title=t["title"], description=t["description"],
                                             order=order, ai_lesson=t.get("lesson", ""))
                first_material = None
                for title, kind, text in t["materials"]:
                    data = text.encode("utf-8")
                    m = Material(topic=topic, title=title, kind=kind, uploaded_by=teacher,
                                 original_name=f"{title.split(' — ')[0].lower().replace(' ', '_')}.txt",
                                 size=len(data), extracted_text=text)
                    m.file.save(m.original_name, ContentFile(data), save=False)
                    m.save()
                    Material.objects.filter(pk=m.pk).update(created_at=self._ago(DAYS + 2 - order))
                    first_material = first_material or m
                q_title, difficulty, qs = t["quiz"]
                draft = t.get("draft", False)
                quiz = Quiz.objects.create(
                    topic=topic, title=q_title, difficulty=difficulty, created_by=teacher,
                    status=Quiz.Status.DRAFT if draft else Quiz.Status.PUBLISHED,
                    published_at=None if draft else self._ago(DAYS - order), source_material=first_material,
                    ai_provider="",
                )
                questions = self._save_questions(quiz, qs)
                if not draft:
                    quizzes.append((quiz, topic.title, questions, order))

        # Natijalar
        for student, ability in students:
            for quiz, topic_title, questions, order in quizzes:
                if student == main:
                    plan = MAIN_STUDENT_PLAN.get(topic_title)
                    if not plan:
                        continue
                    targets = [p / 100 for p in plan]
                else:
                    if self.rnd.random() < 0.15:  # ba'zi talabalar hali topshirmagan
                        continue
                    n = self.rnd.choices([1, 2, 3], weights=[5, 3, 1])[0]
                    targets = [min(0.98, max(0.1, ability + self.rnd.uniform(-0.18, 0.12) + 0.12 * i)) for i in range(n)]
                start = max(1, DAYS - order * 4 - self.rnd.randint(0, 4))
                for i, target in enumerate(targets):
                    days_ago = max(0, start - i * self.rnd.randint(3, 7))
                    self._attempt(quiz, student, questions, target, self._ago(days_ago), exact=student == main)

        self._extras(main, students, quizzes)

    def _save_questions(self, quiz, qs):
        out = []
        for qi, (text, options, explanation) in enumerate(qs):
            question = Question.objects.create(quiz=quiz, text=text, explanation=explanation, order=qi)
            order = list(range(len(options)))
            self.rnd.shuffle(order)
            choices = [Choice(question=question, text=options[i], is_correct=(i == 0), order=pos)
                       for pos, i in enumerate(order)]
            Choice.objects.bulk_create(choices)
            out.append((question, list(question.choices.all())))
        return out

    def _attempt(self, quiz, student, questions, target, when, exact=False):
        total = len(questions)
        if exact:
            n_correct = round(target * total)
            correct_idx = set(self.rnd.sample(range(total), n_correct))
        else:
            correct_idx = {i for i in range(total) if self.rnd.random() < target}
        attempt = Attempt.objects.create(quiz=quiz, student=student, total=total)
        rows, mistakes = [], []
        for i, (q, choices) in enumerate(questions):
            right = next(c for c in choices if c.is_correct)
            if i in correct_idx:
                chosen = right
            else:
                chosen = self.rnd.choice([c for c in choices if not c.is_correct])
                mistakes.append({"question": q.text, "chosen": chosen.text, "correct": right.text,
                                 "explanation": q.explanation})
            rows.append(AttemptAnswer(attempt=attempt, question=q, choice=chosen, is_correct=chosen.is_correct))
        AttemptAnswer.objects.bulk_create(rows)
        correct = total - len(mistakes)
        score = round(correct / total * 100, 1)
        Attempt.objects.filter(pk=attempt.pk).update(
            correct_count=correct, score=score, created_at=when,
            feedback=ai.mistakes_feedback(quiz.topic.title, score, mistakes),
        )

    def _extras(self, main, students, quizzes):
        # Asosiy talabaning mavzu bo'yicha AI suhbati
        topic = quizzes[0][0].topic
        for i, (role, content) in enumerate(CHAT):
            m = ChatMessage.objects.create(user=main, topic=topic, mode="topic", role=role, content=content)
            ChatMessage.objects.filter(pk=m.pk).update(created_at=self._ago(9, hour=19) + timedelta(minutes=i))

        # Chet tillari
        LanguageProfile.objects.create(user=main, language="en", level="B1", placement_score=52, lessons_completed=4)
        LanguageProfile.objects.create(user=main, language="ru", level="A2", placement_score=31, lessons_completed=1)
        for student, ability in students[1:]:
            if self.rnd.random() < 0.6:
                score = round(min(95, max(5, ability * 100 + self.rnd.uniform(-25, 15))), 0)
                LanguageProfile.objects.create(user=student, language=self.rnd.choice(["en", "ru"]),
                                               level=ai.level_from_score(score), placement_score=score,
                                               lessons_completed=self.rnd.randint(0, 6))

        # Asosiy talaba uchun bitta ingliz tili dars testi natijasi
        questions, _ = ai.language_quiz("en", "B1", 5, seed=7)
        quiz = Quiz.objects.create(title="Ingliz tili — B1, 4-dars", kind=Quiz.Kind.LANG_LESSON,
                                   status=Quiz.Status.PUBLISHED, language="en", level="B1", created_by=main,
                                   lesson_text=ai.language_lesson("en", "B1", 4), ai_provider="mock")
        saved = []
        for qi, q in enumerate(questions):
            question = Question.objects.create(quiz=quiz, text=q["text"], explanation=q["explanation"], order=qi)
            Choice.objects.bulk_create(Choice(question=question, text=o, is_correct=(ci == q["correct_index"]), order=ci)
                                       for ci, o in enumerate(q["options"]))
            saved.append((question, list(question.choices.all())))
        self._attempt_lang(quiz, main, saved)

    def _attempt_lang(self, quiz, student, questions):
        total = len(questions)
        attempt = Attempt.objects.create(quiz=quiz, student=student, total=total)
        rows = []
        for i, (q, choices) in enumerate(questions):
            right = next(c for c in choices if c.is_correct)
            chosen = right if i != 2 else next(c for c in choices if not c.is_correct)
            rows.append(AttemptAnswer(attempt=attempt, question=q, choice=chosen, is_correct=chosen.is_correct))
        AttemptAnswer.objects.bulk_create(rows)
        correct = total - 1
        Attempt.objects.filter(pk=attempt.pk).update(
            correct_count=correct, score=round(correct / total * 100, 1), created_at=self._ago(3),
            feedback="Yaxshi natija! Bitta xato: zamonlarni moslashtirishni takrorlang.",
        )
