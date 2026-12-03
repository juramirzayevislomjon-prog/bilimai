from django.contrib import admin

from .models import Attempt, ChatMessage, Choice, LanguageProfile, Material, Question, Quiz, Subject, Topic


class ChoiceInline(admin.TabularInline):
    model = Choice
    extra = 0


@admin.register(Question)
class QuestionAdmin(admin.ModelAdmin):
    list_display = ("text", "quiz")
    inlines = [ChoiceInline]


@admin.register(Quiz)
class QuizAdmin(admin.ModelAdmin):
    list_display = ("title", "kind", "status", "topic", "created_by", "created_at")
    list_filter = ("kind", "status", "difficulty")


@admin.register(Attempt)
class AttemptAdmin(admin.ModelAdmin):
    list_display = ("quiz", "student", "score", "created_at")


@admin.register(Material)
class MaterialAdmin(admin.ModelAdmin):
    list_display = ("title", "kind", "topic", "size", "created_at")
    exclude = ("extracted_text",)


admin.site.register([Subject, Topic, ChatMessage, LanguageProfile])
