from django.contrib.auth.password_validation import validate_password
from rest_framework import serializers

from .models import ParentLink, User

PROFILE_FIELDS = [
    "full_name", "institution", "position", "academic_title", "subjects_taught",
    "birth_date", "course", "group", "phone",
]


class UserBriefSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ["id", "username", "full_name", "institution", "course", "group"]


class UserSerializer(serializers.ModelSerializer):
    avatar_url = serializers.SerializerMethodField()

    class Meta:
        model = User
        fields = ["id", "username", "email", "role", *PROFILE_FIELDS, "avatar", "avatar_url"]
        read_only_fields = ["id", "username", "role"]
        extra_kwargs = {"avatar": {"write_only": True, "required": False}}

    def get_avatar_url(self, obj):
        if not obj.avatar:
            return None
        request = self.context.get("request")
        return request.build_absolute_uri(obj.avatar.url) if request else obj.avatar.url

    def validate_avatar(self, value):
        if value and value.size > 3 * 1024 * 1024:
            raise serializers.ValidationError("Rasm hajmi 3 MB dan oshmasligi kerak.")
        return value


class RegisterSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True, min_length=8)

    class Meta:
        model = User
        fields = ["username", "email", "password", "role", *PROFILE_FIELDS]

    def validate_role(self, value):
        if value not in User.Role.values:
            raise serializers.ValidationError("Noto'g'ri rol.")
        return value

    def validate(self, attrs):
        user = User(username=attrs.get("username"), email=attrs.get("email", ""))
        validate_password(attrs["password"], user)
        if not attrs.get("full_name"):
            raise serializers.ValidationError({"full_name": "F.I.Sh. kiritilishi shart."})
        return attrs

    def create(self, validated_data):
        password = validated_data.pop("password")
        user = User(**validated_data)
        user.set_password(password)
        user.save()
        return user


class ParentLinkSerializer(serializers.ModelSerializer):
    parent = UserBriefSerializer(read_only=True)
    student = UserBriefSerializer(read_only=True)
    student_username = serializers.CharField(write_only=True)

    class Meta:
        model = ParentLink
        fields = ["id", "parent", "student", "student_username", "relation", "status", "created_at", "decided_at"]
        read_only_fields = ["id", "status", "created_at", "decided_at"]
