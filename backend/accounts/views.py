from django.shortcuts import get_object_or_404
from django.utils import timezone
from rest_framework import generics, status
from rest_framework.parsers import FormParser, JSONParser, MultiPartParser
from rest_framework.permissions import AllowAny
from rest_framework.response import Response
from rest_framework.throttling import ScopedRateThrottle
from rest_framework.views import APIView
from rest_framework_simplejwt.views import TokenObtainPairView

from .models import ParentLink, User
from .permissions import IsParent, IsStudent
from .serializers import ParentLinkSerializer, RegisterSerializer, UserSerializer


class RegisterView(generics.CreateAPIView):
    serializer_class = RegisterSerializer
    permission_classes = [AllowAny]
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = "auth"

    def create(self, request, *args, **kwargs):
        serializer = self.get_serializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        user = serializer.save()
        return Response(UserSerializer(user, context={"request": request}).data, status=status.HTTP_201_CREATED)


class LoginView(TokenObtainPairView):
    throttle_classes = [ScopedRateThrottle]
    throttle_scope = "auth"


class MeView(generics.RetrieveUpdateAPIView):
    serializer_class = UserSerializer
    parser_classes = [JSONParser, MultiPartParser, FormParser]

    def get_object(self):
        return self.request.user


class ParentLinkListCreateView(generics.ListCreateAPIView):
    """Ota-ona: farzandiga bog'lanish so'rovi yuboradi va o'z so'rovlarini ko'radi."""

    serializer_class = ParentLinkSerializer
    permission_classes = [IsParent]

    def get_queryset(self):
        return ParentLink.objects.filter(parent=self.request.user).select_related("student", "parent")

    def create(self, request, *args, **kwargs):
        username = (request.data.get("student_username") or "").strip()
        student = User.objects.filter(username__iexact=username, role=User.Role.STUDENT).first()
        if not student:
            return Response({"detail": "Bunday login bilan talaba topilmadi."}, status=400)
        link, created = ParentLink.objects.get_or_create(
            parent=request.user, student=student, defaults={"relation": request.data.get("relation", "")}
        )
        if not created and link.status == ParentLink.Status.REJECTED:
            link.status = ParentLink.Status.PENDING
            link.decided_at = None
            link.save()
        return Response(ParentLinkSerializer(link).data, status=201 if created else 200)


class StudentLinkRequestsView(generics.ListAPIView):
    """Talaba: unga yuborilgan ota-ona so'rovlari."""

    serializer_class = ParentLinkSerializer
    permission_classes = [IsStudent]

    def get_queryset(self):
        return ParentLink.objects.filter(student=self.request.user).select_related("student", "parent")


class StudentLinkDecisionView(APIView):
    permission_classes = [IsStudent]

    def post(self, request, pk):
        link = get_object_or_404(ParentLink, pk=pk, student=request.user)
        action = request.data.get("action")
        if action not in ("approve", "reject"):
            return Response({"detail": "action: approve yoki reject bo'lishi kerak."}, status=400)
        link.status = ParentLink.Status.APPROVED if action == "approve" else ParentLink.Status.REJECTED
        link.decided_at = timezone.now()
        link.save()
        return Response(ParentLinkSerializer(link).data)


class HealthView(APIView):
    permission_classes = [AllowAny]

    def get(self, request):
        return Response({"status": "ok"})
