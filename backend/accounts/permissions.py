from rest_framework.permissions import BasePermission


class _RolePermission(BasePermission):
    role = None
    message = "Bu amal sizning rolingiz uchun ruxsat etilmagan."

    def has_permission(self, request, view):
        return bool(request.user and request.user.is_authenticated and request.user.role == self.role)


class IsTeacher(_RolePermission):
    role = "teacher"


class IsStudent(_RolePermission):
    role = "student"


class IsParent(_RolePermission):
    role = "parent"
