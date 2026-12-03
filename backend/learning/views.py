import os
from collections import defaultdict

from django.db import transaction
from django.db.models import Avg, Count, F, Prefetch, Q, Sum
from django.http import FileResponse
from django.shortcuts import get_object_or_404
from django.utils import timezone
from rest_framework import mixins, status, viewsets
from rest_framework.decorators import action
from rest_framework.exceptions import PermissionDenied, ValidationError
from rest_framework.parsers import FormParser, JSONParser, MultiPartParser
from rest_framework.response import Response
from rest_framework.throttling import ScopedRateThrottle
from rest_framework.views import APIView

from accounts.models import ParentLink, User
from accounts.permissions import IsParent, IsStudent, IsTeacher
from accounts.serializers import UserBriefSerializer

from . import ai
from .extract import extract_text
from .models import (
    Attempt, AttemptAnswer, ChatMessage, Choice, LanguageProfile, Material, Question, Quiz, Subject, Topic,
)
from .progress import compute_progress, progress_summary
from .serializers import (
    AttemptDetailSerializer, AttemptSerializer, LanguageProfileSerializer, MaterialSerializer,
    QuizPublicSerializer, QuizTakeSerializer, QuizTeacherSerializer, SubjectSerializer, TopicSerializer,
)

WRITE_ACTIONS = {"create", "update", "partial_update", "destroy"}


def visible_subjects(user):
    if user.role == User.Role.TEACHER:
        return Subject.objects.filter(teacher=user)
    if user.role == User.Role.STUDENT:
        return Subject.objects.filter(teacher__institution__iexact=user.institution).filter(
            Q(group="") | Q(group__iexact=user.group)
        )
    return Subject.objects.none()


def ai_throttled(view, actions):
    if view.action in actions:
        view.throttle_scope = "ai"
        return [ScopedRateThrottle()]
    return []


def save_questions(quiz, questions):
    for qi, q in enumerate(questions):
        question = Question.objects.create(quiz=quiz, text=q["text"], explanation=q.get("explanation", ""), order=qi)
        Choice.objects.bulk_create(
            Choice(question=question, text=opt[:500], is_correct=(ci == q["correct_index"]), order=ci)
            for ci, opt in enumerate(q["options"])
        )


def ai_error(exc):
    return Response({"detail": str(exc)}, status=status.HTTP_503_SERVICE_UNAVAILABLE)


# ---------------------------------------------------------------------------
# Fan, mavzu, material
# ---------------------------------------------------------------------------

class SubjectViewSet(viewsets.ModelViewSet):
    serializer_class = SubjectSerializer

    def get_permissions(self):
        return [IsTeacher()] if self.action in WRITE_ACTIONS else super().get_permissions()

    def get_queryset(self):
        return visible_subjects(self.request.user).select_related("teacher")

    def perform_create(self, serializer):
        serializer.save(teacher=self.request.user)


class TopicViewSet(viewsets.ModelViewSet):
    serializer_class = TopicSerializer

    def get_permissions(self):
        return [IsTeacher()] if self.action in WRITE_ACTIONS else super().get_permissions()

    def get_throttles(self):
        return ai_throttled(self, {"lesson"}) or super().get_throttles()

    def get_queryset(self):
        qs = Topic.objects.filter(subject__in=visible_subjects(self.request.user)).select_related("subject")
        subject = self.request.query_params.get("subject")
        return qs.filter(subject_id=subject) if subject else qs

    def _check_subject(self, serializer):
        subject = serializer.validated_data.get("subject")
        if subject and subject.teacher_id != self.request.user.id:
            raise PermissionDenied("Bu fan sizga tegishli emas.")

    def perform_create(self, serializer):
        self._check_subject(serializer)
        serializer.save()

    def perform_update(self, serializer):
        self._check_subject(serializer)
        serializer.save()

    @action(detail=True, methods=["get", "post"])
    def lesson(self, request, pk=None):
        """'Bilmayman' rejimi: mavzuni AI yordamida bosqichma-bosqich o'rganish."""
        topic = self.get_object()
        regenerate = request.method == "POST" and request.data.get("regenerate") and request.user.role == "teacher"
        if request.method == "GET" and not topic.ai_lesson:
            return Response({"lesson": ""})
        if not topic.ai_lesson or regenerate:
            context = topic.source_text()
            if not context:
                return Response({"detail": "Bu mavzuga hali matnli material yuklanmagan."}, status=400)
            try:
                topic.ai_lesson = ai.topic_lesson(topic.title, context)
            except ai.AIError as exc:
                return ai_error(exc)
            topic.save(update_fields=["ai_lesson"])
        return Response({"lesson": topic.ai_lesson})


class MaterialViewSet(mixins.ListModelMixin, mixins.RetrieveModelMixin, mixins.CreateModelMixin,
                      mixins.DestroyModelMixin, viewsets.GenericViewSet):
    serializer_class = MaterialSerializer
    parser_classes = [MultiPartParser, FormParser, JSONParser]

    def get_permissions(self):
        if self.action in WRITE_ACTIONS or self.action == "stats":
            return [IsTeacher()]
        return super().get_permissions()

    def get_queryset(self):
        qs = Material.objects.filter(topic__subject__in=visible_subjects(self.request.user))
        topic = self.request.query_params.get("topic")
        return qs.filter(topic_id=topic) if topic else qs

    def perform_create(self, serializer):
        topic = serializer.validated_data["topic"]
        if topic.subject.teacher_id != self.request.user.id:
            raise PermissionDenied("Bu mavzu sizga tegishli emas.")
        f = serializer.validated_data["file"]
        title = serializer.validated_data.get("title") or os.path.splitext(f.name)[0]
        material = serializer.save(uploaded_by=self.request.user, original_name=f.name[:255], size=f.size, title=title)
        material.extracted_text = extract_text(material.file.path, os.path.splitext(f.name)[1])
        material.save(update_fields=["extracted_text"])

    def perform_destroy(self, instance):
        instance.file.delete(save=False)
        instance.delete()

    @action(detail=True, methods=["get"])
    def download(self, request, pk=None):
        material = self.get_object()
        return FileResponse(material.file.open("rb"), filename=material.original_name or "material")

    @action(detail=False, methods=["get"])
    def stats(self, request):
        qs = Material.objects.filter(topic__subject__teacher=request.user)
        by_kind = {row["kind"]: {"count": row["n"], "size": row["s"] or 0}
                   for row in qs.values("kind").annotate(n=Count("id"), s=Sum("size"))}
        by_subject = list(
            qs.values("topic__subject__id", "topic__subject__name").annotate(n=Count("id"), s=Sum("size"))
            .order_by("topic__subject__name")
        )
        return Response({
            "total": qs.count(),
            "total_size": qs.aggregate(s=Sum("size"))["s"] or 0,
            "by_kind": by_kind,
            "by_subject": [{"id": r["topic__subject__id"], "name": r["topic__subject__name"], "count": r["n"],
                            "size": r["s"] or 0} for r in by_subject],
            "subjects": Subject.objects.filter(teacher=request.user).count(),
            "topics": Topic.objects.filter(subject__teacher=request.user).count(),
            "quizzes": Quiz.objects.filter(created_by=request.user, kind=Quiz.Kind.TEACHER).count(),
            "published": Quiz.objects.filter(created_by=request.user, kind=Quiz.Kind.TEACHER,
                                             status=Quiz.Status.PUBLISHED).count(),
        })


# ---------------------------------------------------------------------------
# Testlar
# ---------------------------------------------------------------------------

class QuizViewSet(viewsets.ModelViewSet):
    TEACHER_ACTIONS = WRITE_ACTIONS | {"generate", "publish", "unpublish"}

    def get_permissions(self):
        return [IsTeacher()] if self.action in self.TEACHER_ACTIONS else super().get_permissions()

    def get_throttles(self):
        return ai_throttled(self, {"generate", "submit"}) or super().get_throttles()

    def get_queryset(self):
        u = self.request.user
        cond = Q(created_by=u)
        if u.role == User.Role.STUDENT:
            cond |= Q(kind=Quiz.Kind.TEACHER, status=Quiz.Status.PUBLISHED, topic__subject__in=visible_subjects(u))
        qs = Quiz.objects.filter(cond).select_related("topic__subject")
        if u.role != User.Role.TEACHER:
            qs = qs.prefetch_related(Prefetch("attempts", queryset=Attempt.objects.filter(student=u)))
        if self.action in WRITE_ACTIONS - {"create"} or self.action in {"publish", "unpublish"}:
            qs = qs.filter(kind=Quiz.Kind.TEACHER)
        params = self.request.query_params
        if self.action == "list":
            if params.get("topic"):
                qs = qs.filter(topic_id=params["topic"])
            kind = params.get("kind") or (Quiz.Kind.TEACHER if u.role == User.Role.TEACHER else None)
            if kind:
                qs = qs.filter(kind=kind)
        return qs

    def get_serializer_class(self):
        return QuizTeacherSerializer if self.request.user.role == User.Role.TEACHER else QuizPublicSerializer

    def retrieve(self, request, *args, **kwargs):
        quiz = self.get_object()
        is_author = quiz.kind == Quiz.Kind.TEACHER and quiz.created_by_id == request.user.id
        cls = QuizTeacherSerializer if is_author else QuizTakeSerializer
        return Response(cls(quiz, context=self.get_serializer_context()).data)

    def perform_create(self, serializer):
        serializer.save(created_by=self.request.user, kind=Quiz.Kind.TEACHER)

    @action(detail=False, methods=["post"])
    def generate(self, request):
        """Manba asosida AI test loyihasini yaratish (qoralama sifatida, o'qituvchi tasdiqlaydi)."""
        topic = get_object_or_404(Topic, pk=request.data.get("topic"), subject__teacher=request.user)
        material = None
        if request.data.get("material"):
            material = get_object_or_404(Material, pk=request.data["material"], topic=topic)
            source = material.extracted_text
        else:
            source = topic.source_text()
        try:
            count = max(1, min(30, int(request.data.get("count", 10))))
        except (TypeError, ValueError):
            raise ValidationError({"count": "Son bo'lishi kerak."})
        difficulty = request.data.get("difficulty", "medium")
        if difficulty not in Quiz.Difficulty.values:
            difficulty = "medium"
        try:
            questions, used = ai.generate_quiz(source, count, difficulty)
        except ai.AIError as exc:
            return Response({"detail": str(exc)}, status=400)
        with transaction.atomic():
            quiz = Quiz.objects.create(
                topic=topic, title=request.data.get("title") or f"{topic.title} — test",
                difficulty=difficulty, kind=Quiz.Kind.TEACHER, created_by=request.user,
                source_material=material, ai_provider=used,
            )
            save_questions(quiz, questions)
        return Response(QuizTeacherSerializer(quiz, context={"request": request}).data, status=201)

    @action(detail=True, methods=["post"])
    def publish(self, request, pk=None):
        quiz = self.get_object()
        questions = list(quiz.questions.prefetch_related("choices"))
        if not questions:
            return Response({"detail": "Testda savol yo'q."}, status=400)
        for i, q in enumerate(questions, start=1):
            if sum(c.is_correct for c in q.choices.all()) != 1:
                return Response({"detail": f"{i}-savolda aynan bitta to'g'ri javob bo'lishi kerak."}, status=400)
        quiz.status = Quiz.Status.PUBLISHED
        quiz.published_at = timezone.now()
        quiz.save()
        return Response(QuizTeacherSerializer(quiz, context={"request": request}).data)

    @action(detail=True, methods=["post"])
    def unpublish(self, request, pk=None):
        quiz = self.get_object()
        quiz.status = Quiz.Status.DRAFT
        quiz.save()
        return Response(QuizTeacherSerializer(quiz, context={"request": request}).data)

    @action(detail=True, methods=["post"])
    def submit(self, request, pk=None):
        """Javoblarni qabul qilish. Ball faqat serverda hisoblanadi: to'g'ri / jami × 100."""
        quiz = self.get_object()
        user = request.user
        if quiz.kind == Quiz.Kind.TEACHER:
            if user.role != User.Role.STUDENT or quiz.status != Quiz.Status.PUBLISHED:
                raise PermissionDenied("Bu testni faqat talabalar topshira oladi.")
        elif quiz.created_by_id != user.id:
            raise PermissionDenied()
        answers = request.data.get("answers") or {}
        if not isinstance(answers, dict):
            raise ValidationError({"answers": "{savol_id: variant_id} ko'rinishida bo'lishi kerak."})
        questions = list(quiz.questions.prefetch_related("choices"))
        if not questions:
            return Response({"detail": "Testda savol yo'q."}, status=400)

        mistakes = []
        with transaction.atomic():
            attempt = Attempt.objects.create(quiz=quiz, student=user, total=len(questions))
            rows, correct = [], 0
            for q in questions:
                chosen_id = answers.get(str(q.id))
                choices = list(q.choices.all())
                chosen = next((c for c in choices if str(c.id) == str(chosen_id)), None)
                ok = bool(chosen and chosen.is_correct)
                correct += ok
                rows.append(AttemptAnswer(attempt=attempt, question=q, choice=chosen, is_correct=ok))
                if not ok:
                    right = next((c for c in choices if c.is_correct), None)
                    mistakes.append({
                        "question": q.text, "chosen": chosen.text if chosen else "(javob berilmagan)",
                        "correct": right.text if right else "", "explanation": q.explanation,
                    })
            AttemptAnswer.objects.bulk_create(rows)
            attempt.correct_count = correct
            attempt.score = round(correct / len(questions) * 100, 1)
            attempt.save()

        if quiz.kind == Quiz.Kind.LANG_PLACEMENT:
            level = ai.level_from_score(attempt.score)
            LanguageProfile.objects.update_or_create(
                user=user, language=quiz.language, defaults={"level": level, "placement_score": attempt.score}
            )
            attempt.feedback = (
                f"Tavsiyaviy darajangiz: **{level}** (rasmiy CEFR sertifikati emas). "
                "Endi shu darajaga mos darslarni boshlashingiz mumkin."
            )
        else:
            if quiz.kind == Quiz.Kind.LANG_LESSON:
                LanguageProfile.objects.filter(user=user, language=quiz.language).update(
                    lessons_completed=F("lessons_completed") + 1
                )
            try:
                attempt.feedback = ai.mistakes_feedback(quiz.topic.title if quiz.topic else quiz.title,
                                                        attempt.score, mistakes)
            except ai.AIError:
                attempt.feedback = "AI tahlili hozircha mavjud emas. Xatolar izohini quyida ko'ring."
        attempt.save(update_fields=["feedback"])
        return Response(AttemptDetailSerializer(attempt, context={"request": request}).data, status=201)


class AttemptViewSet(viewsets.ReadOnlyModelViewSet):
    def get_throttles(self):
        return ai_throttled(self, {"practice"}) or super().get_throttles()

    def get_queryset(self):
        u = self.request.user
        qs = Attempt.objects.select_related("quiz__topic__subject", "student")
        if u.role == User.Role.TEACHER:
            qs = qs.filter(Q(quiz__created_by=u, quiz__kind=Quiz.Kind.TEACHER) | Q(student=u))
        elif u.role == User.Role.PARENT:
            children = ParentLink.objects.filter(parent=u, status=ParentLink.Status.APPROVED).values("student_id")
            qs = qs.filter(student_id__in=children)
        else:
            qs = qs.filter(student=u)
        if self.request.query_params.get("quiz"):
            qs = qs.filter(quiz_id=self.request.query_params["quiz"])
        return qs

    def get_serializer_class(self):
        return AttemptDetailSerializer if self.action == "retrieve" else AttemptSerializer

    @action(detail=True, methods=["post"])
    def practice(self, request, pk=None):
        """Xatolar asosida individual mashq testi yaratish."""
        attempt = self.get_object()
        if attempt.student_id != request.user.id or not attempt.quiz.topic:
            raise PermissionDenied()
        topic = attempt.quiz.topic
        wrong = attempt.answers.filter(is_correct=False).select_related("question")
        query = " ".join(a.question.text for a in wrong) or topic.title
        context = ai.relevant_context(topic.source_text(), query, 8000)
        try:
            questions, used = ai.generate_quiz(context, 5, attempt.quiz.difficulty)
        except ai.AIError as exc:
            return Response({"detail": str(exc)}, status=400)
        with transaction.atomic():
            quiz = Quiz.objects.create(
                topic=topic, title=f"Mashq: {topic.title}", kind=Quiz.Kind.PRACTICE, status=Quiz.Status.PUBLISHED,
                difficulty=attempt.quiz.difficulty, created_by=request.user, ai_provider=used,
            )
            save_questions(quiz, questions)
        return Response(QuizPublicSerializer(quiz, context={"request": request}).data, status=201)


# ---------------------------------------------------------------------------
# AI yordamchi (chat)
# ---------------------------------------------------------------------------

class AIStatusView(APIView):
    def get(self, request):
        return Response(ai.status())


class ChatView(APIView):
    throttle_scope = "ai"

    def get_throttles(self):
        return [ScopedRateThrottle()] if self.request.method == "POST" else []

    def _filter(self, request, data):
        qs = ChatMessage.objects.filter(user=request.user, mode=data.get("mode", "general"))
        if data.get("topic"):
            qs = qs.filter(topic_id=data["topic"])
        if data.get("language"):
            qs = qs.filter(language=data["language"])
        return qs

    def get(self, request):
        qs = self._filter(request, request.query_params).order_by("-created_at")[:50]
        return Response([{"role": m.role, "content": m.content, "created_at": m.created_at} for m in reversed(qs)])

    def delete(self, request):
        self._filter(request, request.query_params).delete()
        return Response(status=204)

    def post(self, request):
        message = (request.data.get("message") or "").strip()[:4000]
        if not message:
            return Response({"detail": "Xabar bo'sh."}, status=400)
        mode = request.data.get("mode", "general")
        if mode not in ChatMessage.Mode.values:
            mode = "general"
        language = request.data.get("language", "") if mode == "language" else ""
        topic, context = None, ""
        if request.data.get("topic"):
            topic = get_object_or_404(Topic, pk=request.data["topic"], subject__in=visible_subjects(request.user))
            context = ai.relevant_context(topic.source_text(), message)
            mode = "topic"
        history_qs = self._filter(request, {"mode": mode, "topic": topic.id if topic else None, "language": language})
        history = [{"role": m.role, "content": m.content} for m in history_qs.order_by("-created_at")[:10]][::-1]
        try:
            student_info = progress_summary(request.user) if (
                mode == "general" and request.user.role == User.Role.STUDENT) else ""
            answer = ai.answer_question(message, context, history, mode=mode, language=language,
                                        student_info=student_info)
        except ai.AIError as exc:
            return ai_error(exc)
        common = {"user": request.user, "topic": topic, "mode": mode, "language": language}
        ChatMessage.objects.create(role="user", content=message, **common)
        reply = ChatMessage.objects.create(role="assistant", content=answer, **common)
        return Response({"role": "assistant", "content": answer, "created_at": reply.created_at})


# ---------------------------------------------------------------------------
# Chet tillari (ENG / RU)
# ---------------------------------------------------------------------------

def _lang(request):
    lang = request.data.get("language")
    if lang not in LanguageProfile.Language.values:
        raise ValidationError({"language": "en yoki ru bo'lishi kerak."})
    return lang


class LanguageProfileView(APIView):
    def get(self, request):
        profiles = {p.language: p for p in LanguageProfile.objects.filter(user=request.user)}
        return Response([
            LanguageProfileSerializer(profiles[code]).data if code in profiles
            else {"language": code, "level": "", "placement_score": None, "lessons_completed": 0}
            for code in LanguageProfile.Language.values
        ])


class LanguagePlacementView(APIView):
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = "ai"

    def post(self, request):
        lang = _lang(request)
        questions, used = ai.language_quiz(lang, None, 10, seed=request.user.id + Quiz.objects.count())
        with transaction.atomic():
            quiz = Quiz.objects.create(
                title=f"{'Ingliz' if lang == 'en' else 'Rus'} tili — diagnostik test", kind=Quiz.Kind.LANG_PLACEMENT,
                status=Quiz.Status.PUBLISHED, language=lang, created_by=request.user, ai_provider=used,
            )
            save_questions(quiz, questions)
        return Response(QuizPublicSerializer(quiz, context={"request": request}).data, status=201)


class LanguageLessonView(APIView):
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = "ai"

    def post(self, request):
        lang = _lang(request)
        profile = LanguageProfile.objects.filter(user=request.user, language=lang).first()
        if not profile or not profile.level:
            return Response({"detail": "Avval diagnostik testni topshiring."}, status=400)
        lesson_no = profile.lessons_completed + 1
        try:
            lesson = ai.language_lesson(lang, profile.level, lesson_no)
        except ai.AIError as exc:
            return ai_error(exc)
        questions, used = ai.language_quiz(lang, profile.level, 5, seed=request.user.id * 100 + lesson_no)
        with transaction.atomic():
            quiz = Quiz.objects.create(
                title=f"{'Ingliz' if lang == 'en' else 'Rus'} tili — {profile.level}, {lesson_no}-dars",
                kind=Quiz.Kind.LANG_LESSON, status=Quiz.Status.PUBLISHED, language=lang, level=profile.level,
                lesson_text=lesson, created_by=request.user, ai_provider=used,
            )
            save_questions(quiz, questions)
        return Response(QuizPublicSerializer(quiz, context={"request": request}).data, status=201)


# ---------------------------------------------------------------------------
# Analitika: o'qituvchi, talaba, ota-ona
# ---------------------------------------------------------------------------

class TeacherResultsView(APIView):
    permission_classes = [IsTeacher]

    def get(self, request):
        p = request.query_params
        qs = Attempt.objects.filter(
            quiz__created_by=request.user, quiz__kind=Quiz.Kind.TEACHER, student__role=User.Role.STUDENT
        ).select_related("quiz__topic__subject", "student")
        if p.get("subject"):
            qs = qs.filter(quiz__topic__subject_id=p["subject"])
        if p.get("topic"):
            qs = qs.filter(quiz__topic_id=p["topic"])
        if p.get("quiz"):
            qs = qs.filter(quiz_id=p["quiz"])
        if p.get("group"):
            qs = qs.filter(student__group__iexact=p["group"])
        if p.get("course"):
            qs = qs.filter(student__course=p["course"])

        agg = qs.aggregate(avg=Avg("score"), n=Count("id"), students=Count("student", distinct=True))
        by_group = list(qs.values("student__group").annotate(avg=Avg("score"), n=Count("id")).order_by("student__group"))
        by_topic = list(
            qs.values("quiz__topic_id", "quiz__topic__title").annotate(avg=Avg("score"), n=Count("id"))
            .order_by("avg")
        )
        per_student = defaultdict(list)
        for a in qs:
            per_student[a.student].append(a.score)
        by_student = sorted(
            ({"student": UserBriefSerializer(s).data, "avg": round(sum(v) / len(v), 1), "best": max(v), "n": len(v)}
             for s, v in per_student.items()),
            key=lambda r: r["avg"],
        )
        groups = sorted(set(User.objects.filter(role="student", institution__iexact=request.user.institution)
                            .exclude(group="").values_list("group", flat=True)))
        return Response({
            "summary": {"attempts": agg["n"], "students": agg["students"],
                        "avg": round(agg["avg"], 1) if agg["avg"] is not None else None},
            "by_group": [{"group": r["student__group"] or "—", "avg": round(r["avg"], 1), "n": r["n"]} for r in by_group],
            "by_topic": [{"id": r["quiz__topic_id"], "title": r["quiz__topic__title"], "avg": round(r["avg"], 1),
                          "n": r["n"]} for r in by_topic],
            "by_student": by_student,
            "attempts": AttemptSerializer(qs[:200], many=True).data,
            "groups": groups,
        })


class StudentProgressView(APIView):
    permission_classes = [IsStudent]

    def get(self, request):
        return Response(compute_progress(request.user))


class ParentChildrenView(APIView):
    permission_classes = [IsParent]

    def get(self, request):
        links = ParentLink.objects.filter(parent=request.user, status=ParentLink.Status.APPROVED).select_related("student")
        return Response([UserBriefSerializer(link.student).data for link in links])


class ParentChildProgressView(APIView):
    permission_classes = [IsParent]

    def get(self, request, student_id):
        link = get_object_or_404(
            ParentLink, parent=request.user, student_id=student_id, status=ParentLink.Status.APPROVED
        )
        return Response({"student": UserBriefSerializer(link.student).data, **compute_progress(link.student)})
