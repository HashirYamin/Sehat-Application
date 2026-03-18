from rest_framework import serializers

from .models import WorkoutCategory, Workout, UserExercisePlan   # ADD THIS
from django.contrib.auth import get_user_model
from .models import (
    WorkoutCategory,
    Workout,
    Exercise,
    WorkoutSchedule,
    WorkoutSession,
    UserPersonalizedPlan,   # <-- THIS WAS MISSING
    UserExercisePlan,
    UserDailyTracking
)


User = get_user_model()
class WorkoutCategorySerializer(serializers.ModelSerializer):
    class Meta:
        model = WorkoutCategory
        fields = "__all__"


class ExerciseSerializer(serializers.ModelSerializer):
    class Meta:
        model = Exercise
        fields = "__all__"


class WorkoutSerializer(serializers.ModelSerializer):
    exercises = ExerciseSerializer(many=True, read_only=True)

    class Meta:
        model = Workout
        fields = "__all__"


class WorkoutScheduleSerializer(serializers.ModelSerializer):
    class Meta:
        model = WorkoutSchedule
        fields = "__all__"


class WorkoutSessionSerializer(serializers.ModelSerializer):
    class Meta:
        model = WorkoutSession
        fields = "__all__"

class UserExercisePlanSerializer(serializers.ModelSerializer):
    exercise_name = serializers.CharField(source="exercise.name", read_only=True)

    class Meta:
        model = UserExercisePlan
        fields = "__all__"


class UserPersonalizedPlanSerializer(serializers.ModelSerializer):
    exercise_plan = UserExercisePlanSerializer(many=True, read_only=True)

    class Meta:
        model = UserPersonalizedPlan
        fields = "__all__"
class UserDailyTrackingSerializer(serializers.ModelSerializer):
    class Meta:
        model = UserDailyTracking
        fields = "__all__"
