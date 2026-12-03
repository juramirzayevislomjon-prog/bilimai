import os
import uuid

from django.conf import settings
from django.db import models

User = settings.AUTH_USER_MODEL


def material_path(instance, filename):
    ext = os.path.splitext(filename)[1].lower()[:10]
    return f"materials/{uuid.uuid4().hex}{ext}"


class Subject(models.Model):
    teacher = models.ForeignKey(User, on_delete=models.CASCADE, related_name="subjects")
    name = models.CharField(max_length=255)
    description = models.TextField(blank=True)
    group = models.CharField(
        max_length=50, blank=True, help_text="Bo'sh bo'lsa muassasadagi barcha guruhlarga ko'rinadi"
    )
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["name"]

    def __str__(self):
        return self.name


class Topic(models.Model):
    subject = models.ForeignKey(Subject, on_delete=models.CASCADE, related_name="topics")
    title = models.CharField(max_length=255)
    description = models.TextField(blank=True)
    order = models.PositiveIntegerField(default=0)
    ai_lesson = models.TextField(blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["order", "id"]

    def __str__(self):
        return self.title

    def source_text(self):
        return "\n\n".join(m.extracted_text for m in self.materials.all() if m.extracted_text)


class Material(models.Model):
    class Kind(models.TextChoices):
        LECTURE = "lecture", "Ma'ruza"
        PRESENTATION = "presentation", "Taqdimot"
        LAW = "law", "Qonun hujjati"
        OTHER = "other", "Qo'shimcha manba"

    topic = models.ForeignKey(Topic, on_delete=models.CASCADE, related_name="materials")
    title = models.CharField(max_length=255)
    kind = models.CharField(max_length=20, choices=Kind.choices, default=Kind.LECTURE)
    file = models.FileField(upload_to=material_path)
    original_name = models.CharField(max_length=255, blank=True)
    size = models.PositiveBigIntegerField(default=0)
    extracted_text = models.TextField(blank=True)
    uploaded_by = models.ForeignKey(User, on_delete=models.SET_NULL, null=True, related_name="materials")
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]


class Quiz(models.Model):
    class Kind(models.TextChoices):
        TEACHER = "teacher", "O'qituvchi testi"
        PRACTICE = "practice", "Individual mashq"
        LANG_PLACEMENT = "lang_placement", "Til diagnostikasi"
        LANG_LESSON = "lang_lesson", "Til darsi testi"

    class Difficulty(models.TextChoices):
        EASY = "easy", "Oson"
        MEDIUM = "medium", "O'rta"
        HARD = "hard", "Qiyin"

    class Status(models.TextChoices):
        DRAFT = "draft", "Qoralama"
        PUBLISHED = "published", "E'lon qilingan"

    topic = models.ForeignKey(Topic, on_delete=models.CASCADE, null=True, blank=True, related_name="quizzes")
    title = models.CharField(max_length=255)
    kind = models.CharField(max_length=20, choices=Kind.choices, default=Kind.TEACHER)
    difficulty = models.CharField(max_length=10, choices=Difficulty.choices, default=Difficulty.MEDIUM)
    status = models.CharField(max_length=10, choices=Status.choices, default=Status.DRAFT)
    language = models.CharField(max_length=2, blank=True)
    level = models.CharField(max_length=2, blank=True)
    lesson_text = models.TextField(blank=True)
    source_material = models.ForeignKey(Material, on_delete=models.SET_NULL, null=True, blank=True)
    created_by = models.ForeignKey(User, on_delete=models.CASCADE, related_name="quizzes")
    ai_provider = models.CharField(max_length=20, blank=True)
    created_at = models.DateTimeField(auto_now_add=True)
    published_at = models.DateTimeField(null=True, blank=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return self.title


class Question(models.Model):
    quiz = models.ForeignKey(Quiz, on_delete=models.CASCADE, related_name="questions")
    text = models.TextField()
    explanation = models.TextField(blank=True)
    order = models.PositiveIntegerField(default=0)

    class Meta:
        ordering = ["order", "id"]


class Choice(models.Model):
    question = models.ForeignKey(Question, on_delete=models.CASCADE, related_name="choices")
    text = models.CharField(max_length=500)
    is_correct = models.BooleanField(default=False)
    order = models.PositiveIntegerField(default=0)

    class Meta:
        ordering = ["order", "id"]


class Attempt(models.Model):
    quiz = models.ForeignKey(Quiz, on_delete=models.CASCADE, related_name="attempts")
    student = models.ForeignKey(User, on_delete=models.CASCADE, related_name="attempts")
    correct_count = models.PositiveIntegerField(default=0)
    total = models.PositiveIntegerField(default=0)
    score = models.FloatField(default=0)
    feedback = models.TextField(blank=True)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]


class AttemptAnswer(models.Model):
    attempt = models.ForeignKey(Attempt, on_delete=models.CASCADE, related_name="answers")
    question = models.ForeignKey(Question, on_delete=models.CASCADE)
    choice = models.ForeignKey(Choice, on_delete=models.SET_NULL, null=True, blank=True)
    is_correct = models.BooleanField(default=False)


class ChatMessage(models.Model):
    class Mode(models.TextChoices):
        GENERAL = "general", "Erkin savol-javob"
        TOPIC = "topic", "Mavzu bo'yicha"
        LANGUAGE = "language", "Til amaliyoti"

    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name="chat_messages")
    topic = models.ForeignKey(Topic, on_delete=models.SET_NULL, null=True, blank=True)
    mode = models.CharField(max_length=10, choices=Mode.choices, default=Mode.GENERAL)
    language = models.CharField(max_length=2, blank=True)
    role = models.CharField(max_length=10)  # user | assistant
    content = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["created_at", "id"]


class LanguageProfile(models.Model):
    class Language(models.TextChoices):
        EN = "en", "Ingliz tili"
        RU = "ru", "Rus tili"

    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name="language_profiles")
    language = models.CharField(max_length=2, choices=Language.choices)
    level = models.CharField(max_length=2, blank=True)
    placement_score = models.FloatField(null=True, blank=True)
    lessons_completed = models.PositiveIntegerField(default=0)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        unique_together = ("user", "language")
