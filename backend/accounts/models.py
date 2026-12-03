import os
import uuid

from django.contrib.auth.models import AbstractUser
from django.db import models


def avatar_path(instance, filename):
    ext = os.path.splitext(filename)[1].lower()[:10]
    return f"avatars/{uuid.uuid4().hex}{ext}"


class User(AbstractUser):
    class Role(models.TextChoices):
        TEACHER = "teacher", "O'qituvchi"
        STUDENT = "student", "Talaba"
        PARENT = "parent", "Ota-ona"

    role = models.CharField(max_length=10, choices=Role.choices, default=Role.STUDENT)
    full_name = models.CharField("F.I.Sh.", max_length=255, blank=True)
    institution = models.CharField("Ta'lim muassasasi", max_length=255, blank=True)
    position = models.CharField("Lavozim", max_length=255, blank=True)
    academic_title = models.CharField("Unvon", max_length=255, blank=True)
    subjects_taught = models.CharField("Fanlar", max_length=255, blank=True)
    birth_date = models.DateField(null=True, blank=True)
    course = models.PositiveSmallIntegerField("Kurs", null=True, blank=True)
    group = models.CharField("Guruh", max_length=50, blank=True)
    phone = models.CharField(max_length=30, blank=True)
    avatar = models.ImageField(upload_to=avatar_path, null=True, blank=True)

    @property
    def display_name(self):
        return self.full_name or self.username

    def __str__(self):
        return f"{self.display_name} ({self.role})"


class ParentLink(models.Model):
    """Ota-onani talaba akkauntiga bog'lash. Talaba tasdiqlamaguncha ma'lumot ko'rinmaydi."""

    class Status(models.TextChoices):
        PENDING = "pending", "Kutilmoqda"
        APPROVED = "approved", "Tasdiqlangan"
        REJECTED = "rejected", "Rad etilgan"

    parent = models.ForeignKey(User, on_delete=models.CASCADE, related_name="child_links")
    student = models.ForeignKey(User, on_delete=models.CASCADE, related_name="parent_links")
    relation = models.CharField(max_length=50, blank=True)
    status = models.CharField(max_length=10, choices=Status.choices, default=Status.PENDING)
    created_at = models.DateTimeField(auto_now_add=True)
    decided_at = models.DateTimeField(null=True, blank=True)

    class Meta:
        unique_together = ("parent", "student")
        ordering = ["-created_at"]
