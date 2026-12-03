from django.urls import path
from rest_framework.routers import DefaultRouter

from . import views

router = DefaultRouter()
router.register("subjects", views.SubjectViewSet, basename="subject")
router.register("topics", views.TopicViewSet, basename="topic")
router.register("materials", views.MaterialViewSet, basename="material")
router.register("quizzes", views.QuizViewSet, basename="quiz")
router.register("attempts", views.AttemptViewSet, basename="attempt")

urlpatterns = [
    path("ai/chat/", views.ChatView.as_view()),
    path("ai/status/", views.AIStatusView.as_view()),
    path("language/profile/", views.LanguageProfileView.as_view()),
    path("language/placement/", views.LanguagePlacementView.as_view()),
    path("language/lesson/", views.LanguageLessonView.as_view()),
    path("teacher/results/", views.TeacherResultsView.as_view()),
    path("student/progress/", views.StudentProgressView.as_view()),
    path("parent/children/", views.ParentChildrenView.as_view()),
    path("parent/children/<int:student_id>/progress/", views.ParentChildProgressView.as_view()),
    *router.urls,
]
