import os

from django.conf import settings
from django.db import transaction
from rest_framework import serializers

from accounts.serializers import UserBriefSerializer

from .models import Attempt, Choice, LanguageProfile, Material, Question, Quiz, Subject, Topic


class SubjectSerializer(serializers.ModelSerializer):
    teacher = UserBriefSerializer(read_only=True)
    topics_count = serializers.IntegerField(source="topics.count", read_only=True)

    class Meta:
        model = Subject
        fields = ["id", "name", "description", "group", "teacher", "topics_count", "created_at"]


class TopicSerializer(serializers.ModelSerializer):
    subject_name = serializers.CharField(source="subject.name", read_only=True)
    materials_count = serializers.IntegerField(source="materials.count", read_only=True)
    has_lesson = serializers.SerializerMethodField()

    class Meta:
        model = Topic
        fields = ["id", "subject", "subject_name", "title", "description", "order", "materials_count",
                  "has_lesson", "created_at"]

    def get_has_lesson(self, obj):
        return bool(obj.ai_lesson)


class MaterialSerializer(serializers.ModelSerializer):
    has_text = serializers.SerializerMethodField()
    text_length = serializers.SerializerMethodField()

    class Meta:
        model = Material
        fields = ["id", "topic", "title", "kind", "file", "original_name", "size", "has_text", "text_length",
                  "created_at"]
        read_only_fields = ["original_name", "size"]
        extra_kwargs = {"file": {"write_only": True}}

    def get_has_text(self, obj):
        return bool(obj.extracted_text)

    def get_text_length(self, obj):
        return len(obj.extracted_text)

    def validate_file(self, f):
        ext = os.path.splitext(f.name)[1].lower()
        if ext not in settings.ALLOWED_MATERIAL_EXTENSIONS:
            raise serializers.ValidationError(
                "Ruxsat etilgan formatlar: " + ", ".join(settings.ALLOWED_MATERIAL_EXTENSIONS)
            )
        if f.size > settings.FILE_UPLOAD_MAX_MB * 1024 * 1024:
            raise serializers.ValidationError(f"Fayl hajmi {settings.FILE_UPLOAD_MAX_MB} MB dan oshmasligi kerak.")
        return f


# --- O'qituvchi uchun (to'g'ri javoblar bilan) --------------------------------

class ChoiceTeacherSerializer(serializers.ModelSerializer):
    id = serializers.IntegerField(required=False)

    class Meta:
        model = Choice
        fields = ["id", "text", "is_correct"]


class QuestionTeacherSerializer(serializers.ModelSerializer):
    id = serializers.IntegerField(required=False)
    choices = ChoiceTeacherSerializer(many=True)

    class Meta:
        model = Question
        fields = ["id", "text", "explanation", "order", "choices"]

    def validate_choices(self, choices):
        if len(choices) < 2:
            raise serializers.ValidationError("Kamida 2 ta variant bo'lishi kerak.")
        if sum(1 for c in choices if c.get("is_correct")) != 1:
            raise serializers.ValidationError("Aynan bitta to'g'ri javob belgilanishi kerak.")
        return choices


class QuizTeacherSerializer(serializers.ModelSerializer):
    questions = QuestionTeacherSerializer(many=True, required=False)
    topic_title = serializers.CharField(source="topic.title", read_only=True)
    attempts_count = serializers.IntegerField(source="attempts.count", read_only=True)

    class Meta:
        model = Quiz
        fields = ["id", "topic", "topic_title", "title", "kind", "difficulty", "status", "ai_provider",
                  "source_material", "attempts_count", "created_at", "published_at", "questions"]
        read_only_fields = ["kind", "status", "ai_provider", "published_at"]

    def validate_topic(self, topic):
        request = self.context["request"]
        if topic is None or topic.subject.teacher_id != request.user.id:
            raise serializers.ValidationError("Faqat o'zingizning mavzungiz uchun test yaratishingiz mumkin.")
        return topic

    @staticmethod
    def _write_questions(quiz, questions):
        quiz.questions.all().delete()
        for qi, q in enumerate(questions):
            question = Question.objects.create(
                quiz=quiz, text=q["text"], explanation=q.get("explanation", ""), order=qi
            )
            Choice.objects.bulk_create(
                Choice(question=question, text=c["text"], is_correct=bool(c.get("is_correct")), order=ci)
                for ci, c in enumerate(q["choices"])
            )

    @transaction.atomic
    def create(self, validated_data):
        questions = validated_data.pop("questions", [])
        quiz = Quiz.objects.create(**validated_data)
        self._write_questions(quiz, questions)
        return quiz

    @transaction.atomic
    def update(self, instance, validated_data):
        questions = validated_data.pop("questions", None)
        for k, v in validated_data.items():
            setattr(instance, k, v)
        instance.save()
        if questions is not None:
            if instance.attempts.exists():
                raise serializers.ValidationError(
                    {"questions": "Bu testga javoblar topshirilgan, savollarni o'zgartirib bo'lmaydi. Nusxa yarating."}
                )
            self._write_questions(instance, questions)
        return instance


# --- Talaba uchun (javoblar yashirin) ---------------------------------------

class ChoicePublicSerializer(serializers.ModelSerializer):
    class Meta:
        model = Choice
        fields = ["id", "text"]


class QuestionPublicSerializer(serializers.ModelSerializer):
    choices = ChoicePublicSerializer(many=True)

    class Meta:
        model = Question
        fields = ["id", "text", "choices"]


class QuizPublicSerializer(serializers.ModelSerializer):
    topic_title = serializers.CharField(source="topic.title", read_only=True, default="")
    questions_count = serializers.IntegerField(source="questions.count", read_only=True)
    best_score = serializers.SerializerMethodField()

    class Meta:
        model = Quiz
        fields = ["id", "topic", "topic_title", "title", "kind", "difficulty", "language", "level",
                  "lesson_text", "questions_count", "best_score", "created_at"]

    def get_best_score(self, obj):
        user = self.context["request"].user
        scores = [a.score for a in obj.attempts.all() if a.student_id == user.id]
        return max(scores) if scores else None


class QuizTakeSerializer(QuizPublicSerializer):
    questions = QuestionPublicSerializer(many=True)

    class Meta(QuizPublicSerializer.Meta):
        fields = QuizPublicSerializer.Meta.fields + ["questions"]


class AttemptSerializer(serializers.ModelSerializer):
    student = UserBriefSerializer(read_only=True)
    quiz_title = serializers.CharField(source="quiz.title", read_only=True)
    quiz_kind = serializers.CharField(source="quiz.kind", read_only=True)
    topic_id = serializers.IntegerField(source="quiz.topic_id", read_only=True)
    topic_title = serializers.CharField(source="quiz.topic.title", read_only=True, default="")
    subject_name = serializers.CharField(source="quiz.topic.subject.name", read_only=True, default="")

    class Meta:
        model = Attempt
        fields = ["id", "quiz", "quiz_title", "quiz_kind", "topic_id", "topic_title", "subject_name", "student",
                  "correct_count", "total", "score", "created_at"]


class AttemptDetailSerializer(AttemptSerializer):
    review = serializers.SerializerMethodField()
    language = serializers.CharField(source="quiz.language", read_only=True)
    level = serializers.SerializerMethodField()

    class Meta(AttemptSerializer.Meta):
        fields = AttemptSerializer.Meta.fields + ["feedback", "review", "language", "level"]

    def get_level(self, obj):
        if obj.quiz.kind == Quiz.Kind.LANG_PLACEMENT:
            from .ai import level_from_score
            return level_from_score(obj.score)
        return obj.quiz.level

    def get_review(self, obj):
        answers = {a.question_id: a for a in obj.answers.all()}
        out = []
        for q in obj.quiz.questions.prefetch_related("choices"):
            ans = answers.get(q.id)
            out.append({
                "question_id": q.id,
                "text": q.text,
                "explanation": q.explanation,
                "is_correct": bool(ans and ans.is_correct),
                "chosen_id": ans.choice_id if ans else None,
                "choices": [{"id": c.id, "text": c.text, "is_correct": c.is_correct} for c in q.choices.all()],
            })
        return out


class LanguageProfileSerializer(serializers.ModelSerializer):
    class Meta:
        model = LanguageProfile
        fields = ["language", "level", "placement_score", "lessons_completed", "updated_at"]
