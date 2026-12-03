from django.conf import settings
from django.contrib import admin
from django.urls import include, path, re_path
from django.views.static import serve

urlpatterns = [
    path("admin/", admin.site.urls),
    path("api/", include("accounts.urls")),
    path("api/", include("learning.urls")),
    # Faqat profil rasmlari ochiq beriladi. O'quv materiallari faqat
    # ruxsat tekshiriladigan /api/materials/<id>/download/ orqali olinadi.
    re_path(r"^media/avatars/(?P<path>.*)$", serve, {"document_root": settings.MEDIA_ROOT / "avatars"}),
]
