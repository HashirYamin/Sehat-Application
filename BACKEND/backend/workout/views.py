from rest_framework import viewsets
from rest_framework.response import Response
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import IsAuthenticated
from django.utils import timezone
from datetime import timedelta
from django.shortcuts import get_object_or_404

from .models import (
    WorkoutCategory, Workout, Exercise,
    WorkoutSchedule, WorkoutSession,
    UserPersonalizedPlan, UserExercisePlan, UserDailyTracking
)

from .serializers import (
    WorkoutCategorySerializer, WorkoutSerializer,
    ExerciseSerializer, WorkoutScheduleSerializer, WorkoutSessionSerializer,
    UserPersonalizedPlanSerializer, UserExercisePlanSerializer, UserDailyTrackingSerializer
)

# ============================================================
# DRF MODEL VIEWSETS (AUTO CRUD APIs)
# ============================================================

class UserPersonalizedPlanViewSet(viewsets.ModelViewSet):
    queryset = UserPersonalizedPlan.objects.all()
    serializer_class = UserPersonalizedPlanSerializer


class UserExercisePlanViewSet(viewsets.ModelViewSet):
    queryset = UserExercisePlan.objects.all()
    serializer_class = UserExercisePlanSerializer


class UserDailyTrackingViewSet(viewsets.ModelViewSet):
    queryset = UserDailyTracking.objects.all()
    serializer_class = UserDailyTrackingSerializer


# ============================================================
# 1. Get All Categories
# ============================================================

@api_view(['GET'])
def get_categories(request):
    categories = WorkoutCategory.objects.all()
    return Response(WorkoutCategorySerializer(categories, many=True).data)


# ============================================================
# 2. Get Workouts by Category
# ============================================================

@api_view(['GET'])
def get_workouts(request, category_id):
    workouts = Workout.objects.filter(category_id=category_id)
    return Response(WorkoutSerializer(workouts, many=True).data)


# ============================================================
# 3. Get Exercises by Workout
# ============================================================

@api_view(['GET'])
def get_exercises(request, workout_id):
    exercises = Exercise.objects.filter(workout_id=workout_id).order_by("order_in_workout")
    return Response(ExerciseSerializer(exercises, many=True).data)


# ============================================================
# 4. Add Workout Schedule
# ============================================================

@api_view(['POST'])
@permission_classes([IsAuthenticated])
def add_schedule(request):
    serializer = WorkoutScheduleSerializer(data=request.data)
    if serializer.is_valid():
        serializer.save(user=request.user)
        return Response({"success": True, "message": "Workout Scheduled!"})
    return Response(serializer.errors, status=400)


# ============================================================
# 5. List User Schedules
# ============================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def list_schedules(request):
    schedules = WorkoutSchedule.objects.filter(user=request.user).order_by("date", "time")
    return Response(WorkoutScheduleSerializer(schedules, many=True).data)


# ============================================================
# 6. Delete a Schedule
# ============================================================

@api_view(['DELETE'])
@permission_classes([IsAuthenticated])
def delete_schedule(request, schedule_id):
    try:
        schedule = WorkoutSchedule.objects.get(id=schedule_id, user=request.user)
        schedule.delete()
        return Response({"success": True, "message": "Schedule deleted"})
    except WorkoutSchedule.DoesNotExist:
        return Response({"error": "Schedule not found"}, status=404)


# ============================================================
# 7. Add Workout Session (Completed)
# ============================================================

@api_view(['POST'])
@permission_classes([IsAuthenticated])
def add_session(request):
    serializer = WorkoutSessionSerializer(data=request.data)
    if serializer.is_valid():
        serializer.save(user=request.user)
        return Response({"success": True, "message": "Session Saved!"})
    return Response(serializer.errors, status=400)


# ============================================================
# 8. List User Sessions (History)
# ============================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def list_sessions(request):
    sessions = WorkoutSession.objects.filter(user=request.user).order_by("-date")
    return Response(WorkoutSessionSerializer(sessions, many=True).data)


# ============================================================
# 9. AI Recommendation (Simple)
# ============================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def ai_recommendation(request):
    last_session = WorkoutSession.objects.filter(user=request.user).order_by("-date").first()

    if last_session:
        recommend = Workout.objects.exclude(category=last_session.workout.category).first()
    else:
        recommend = Workout.objects.first()

    return Response(WorkoutSerializer(recommend).data)


# ============================================================
# 10. PERSONALIZED WORKOUT PLAN (MAIN FEATURE)
# ============================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def personalized_plan(request, user_id=None):
    """
    Returns a personalized weekly workout plan for a specific user.
    If user_id is None, use request.user
    """
    from django.contrib.auth import get_user_model
    User = get_user_model()

    if user_id:
        user = get_object_or_404(User, id=user_id)
    else:
        user = request.user

    # Safety check: only allow the user to fetch their own plan or admin
    if user != request.user and not request.user.is_staff:
        return Response({"error": "Not authorized"}, status=403)

    intensity = getattr(user, "PreferredIntensity", "Medium")
    experience = getattr(user, "ExperienceLevel", "Beginner")
    goal = getattr(user, "FitnessGoal", "general_fitness")
    injuries = getattr(user, "InjuriesOrLimitations", "No")
    frequency = getattr(user, "WeeklyWorkoutFrequency", 3)
    preferred_time = getattr(user, "PreferredWorkoutTime", timezone.now().time())

    workouts = Workout.objects.all()

    if intensity == "High":
        workouts = workouts.filter(ai_intensity_score__gte=0.7)
    elif intensity == "Medium":
        workouts = workouts.filter(ai_intensity_score__gte=0.4)
    else:
        workouts = workouts.filter(ai_intensity_score__lte=0.4)

    if experience == "Beginner":
        workouts = workouts.filter(difficulty="Beginner")
    elif experience == "Intermediate":
        workouts = workouts.filter(difficulty__in=["Beginner", "Intermediate"])
    else:
        workouts = workouts.filter(difficulty__in=["Intermediate", "Advanced"])

    workouts = workouts.filter(recommended_for_goals__contains=[goal])

    if injuries == "Yes":
        workouts = workouts.exclude(name__icontains="jump").exclude(name__icontains="plyometric")

    recommended_workouts = workouts[:frequency]

    # Optional: save weekly schedule for this user
    WorkoutSchedule.objects.filter(user=user).delete()
    today = timezone.now().date()

    for i, workout in enumerate(recommended_workouts):
        WorkoutSchedule.objects.create(
            user=user,
            workout=workout,
            date=today + timedelta(days=i),
            time=preferred_time
        )

    return Response({
        "message": f"Personalized weekly plan generated for user {user.username}",
        "workouts": WorkoutSerializer(recommended_workouts, many=True).data
    })


# ============================================================
# SIMPLE PLAN GENERATOR (UserPersonalizedPlan Models)
# ============================================================

@api_view(["POST"])
def generate_personalized_plan(request, user_id):
    user = get_object_or_404(User, id=user_id)

    goal = request.data.get("goal", "general_fitness")

    plan = UserPersonalizedPlan.objects.create(
        user=user,
        fitness_goal=goal
    )

    exercises = Exercise.objects.all()[:10]
    days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"]

    for i, ex in enumerate(exercises):
        UserExercisePlan.objects.create(
            user_plan=plan,
            exercise=ex,
            sets=3,
            reps=12,
            rest_seconds=60,
            day=days[i % 5]
        )

    return Response(UserPersonalizedPlanSerializer(plan).data)


@api_view(["GET"])
def get_user_plan(request, user_id):
    plan = UserPersonalizedPlan.objects.filter(user_id=user_id).last()
    if not plan:
        return Response({"message": "No plan found"}, status=404)
    return Response(UserPersonalizedPlanSerializer(plan).data)
@api_view(["POST"])
def generate_30_days_plan(request, user_id):
    user = get_object_or_404(User, id=user_id)

    from .ai_engine import match_exercises_for_user

    all_exercises = match_exercises_for_user(user)

    full_body = all_exercises.filter(workout__category__name__icontains="full")
    abs_ex = all_exercises.filter(workout__category__name__icontains="abs")
    lower = all_exercises.filter(workout__category__name__icontains="lower")

    plan = UserPersonalizedPlan.objects.create(
        user=user,
        fitness_goal=user.FitnessGoal,
        experience_level=user.ExperienceLevel,
        plan_duration_days=30
    )

    day = 1
    for i in range(30):

        if i % 4 == 0:
            day += 1
            continue

        if i % 3 == 0:
            todays = full_body[:5]
            day_type = "Full Body"
        elif i % 3 == 1:
            todays = abs_ex[:5]
            day_type = "Abs"
        else:
            todays = lower[:5]
            day_type = "Lower Body"

        order = 1
        for ex in todays:
            UserExercisePlan.objects.create(
                user_plan=plan,
                exercise=ex,
                sets=ex.sets,
                reps=ex.repetitions,
                rest_seconds=60,
                day=f"Day {day}",
                order=order
            )
            order += 1

        day += 1

    return Response({"success": True, "plan_id": plan.id})