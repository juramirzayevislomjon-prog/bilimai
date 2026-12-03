from django.contrib import admin
from django.contrib.auth.admin import UserAdmin as BaseUserAdmin

from .models import ParentLink, User


@admin.register(User)
class UserAdmin(BaseUserAdmin):
    list_display = ("username", "full_name", "role", "institution", "course", "group", "is_active")
    list_filter = ("role", "institution", "course", "group")
    search_fields = ("username", "full_name", "email")
    fieldsets = BaseUserAdmin.fieldsets + (
        (
            "BILIM AI profili",
            {
                "fields": (
                    "role", "full_name", "institution", "position", "academic_title",
                    "subjects_taught", "birth_date", "course", "group", "phone", "avatar",
                )
            },
        ),
    )


@admin.register(ParentLink)
class ParentLinkAdmin(admin.ModelAdmin):
    list_display = ("parent", "student", "status", "created_at", "decided_at")
    list_filter = ("status",)
