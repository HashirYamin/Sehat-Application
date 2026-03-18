from django.shortcuts import get_object_or_404
from django.http import JsonResponse
from django.contrib.auth.hashers import make_password, check_password
from django.views.decorators.csrf import csrf_exempt
from django.utils import timezone

from .models import User
from workout.models import Workout


# -----------------------------
# List all users
# -----------------------------
def list_users(request):
    users = User.objects.all()
    user_list = [
        {
            "UserID": u.id,
            "UserFirstName": u.UserFirstName,
            "UserLastName": u.UserLastName,
            "UserEmail": u.UserEmail,
        }
        for u in users
    ]
    return JsonResponse({"users": user_list})


# -----------------------------
# Get details of a specific user
# -----------------------------
def user_detail(request, user_id):
    user_obj = get_object_or_404(User, id=user_id)
    user_data = {
        "UserID": user_obj.id,
        "UserFirstName": user_obj.UserFirstName,
        "UserLastName": user_obj.UserLastName,
        "UserEmail": user_obj.UserEmail,
    }
    return JsonResponse(user_data)


# -----------------------------
# Create a new user
# -----------------------------
@csrf_exempt
def create_user(request):
    if request.method != "POST":
        return JsonResponse({
            "status": "error",
            "message": "Invalid request method"
        }, status=405)

    data = request.POST
    try:
        # Extract fields
        first_name = data.get("UserFirstName")
        last_name = data.get("UserLastName")
        email = data.get("UserEmail")
        password = data.get("UserPassword")
        gender = data.get("UserGender")
        weight = data.get("UserWeight")
        height = data.get("UserHeight")
        dob = data.get("DateOfBirth")
        activity_level = data.get("ActivityLevel")
        fitness_goal = data.get("FitnessGoal")
        experience_level = data.get("ExperienceLevel")
        weekly_workout = data.get("WeeklyWorkoutFrequency")
        injuries = data.get("InjuriesOrLimitations")
        preferred_intensity = data.get("PreferredIntensity")
        preferred_workout_time = data.get("PreferredWorkoutTime")
        fatigue = data.get("FatigueSensitivity")
        recovery = data.get("RecoveryRate")

        # Create user
        user_obj = User(
            UserFirstName=first_name,
            UserLastName=last_name,
            UserEmail=email,
            UserGender=gender,
            UserWeight=float(weight) if weight else 0,
            UserHeight=float(height) if height else 0,
            DateOfBirth=dob if dob else timezone.now().date(),
            ActivityLevel=activity_level,
            FitnessGoal=fitness_goal,
            ExperienceLevel=experience_level,
            WeeklyWorkoutFrequency=int(weekly_workout.split('-')[0]) if weekly_workout else 3,
            InjuriesOrLimitations=injuries,
            PreferredIntensity=preferred_intensity,
            PreferredWorkoutTime=preferred_workout_time,
            FatigueSensitivity=fatigue,
            RecoveryRate=recovery,
        )

        user_obj.set_password(password)
        user_obj.save()

        return JsonResponse({"status": "success", "UserID": user_obj.id})

    except Exception as e:
        return JsonResponse({"status": "error", "message": str(e)}, status=400)


# -----------------------------
# Update an existing user
# -----------------------------
@csrf_exempt
def update_user(request, user_id):
    user_obj = get_object_or_404(User, id=user_id)
    if request.method != "POST":
        return JsonResponse({"status": "error", "message": "Invalid request method"}, status=405)

    data = request.POST
    user_obj.UserFirstName = data.get("UserFirstName", user_obj.UserFirstName)
    user_obj.UserLastName = data.get("UserLastName", user_obj.UserLastName)
    user_obj.UserEmail = data.get("UserEmail", user_obj.UserEmail)
    # You may add more optional update fields later

    user_obj.save()
    return JsonResponse({"status": "success", "message": "User updated successfully"})


# -----------------------------
# Delete a user
# -----------------------------
@csrf_exempt
def delete_user(request, user_id):
    user_obj = get_object_or_404(User, id=user_id)
    user_obj.delete()
    return JsonResponse({"status": "success", "message": "User deleted successfully"})


# -----------------------------
# User login
# -----------------------------
@csrf_exempt
def login_user(request):
    if request.method != "POST":
        return JsonResponse({
            "success": False,
            "error": {"code": "INVALID_METHOD", "message": "Only POST requests are allowed."}
        }, status=405)

    email = request.POST.get("UserEmail")
    password = request.POST.get("UserPassword")

    try:
        user_obj = User.objects.get(UserEmail=email)

        if check_password(password, user_obj.password):
            return JsonResponse({
                "success": True,
                "data": {
                    "UserID": user_obj.id,
                    "UserFirstName": user_obj.UserFirstName,
                    "UserLastName": user_obj.UserLastName,
                    "UserEmail": user_obj.UserEmail,
                    "UserGender": user_obj.UserGender,
                    "UserWeight": user_obj.UserWeight,
                    "UserHeight": user_obj.UserHeight
                },
                "code": 200,
            })
        else:
            return JsonResponse({
                "success": False,
                "error": {"code": "INVALID_CREDENTIALS", "message": "Incorrect email or password."}
            }, status=400)

    except User.DoesNotExist:
        return JsonResponse({
            "success": False,
            "error": {"code": "INVALID_CREDENTIALS", "message": "User does not exist."}
        }, status=400)


# ---------------------------------------------------
# Personalized Workout Plan
# ---------------------------------------------------
def personalized_plan(request, user_id):
    user = get_object_or_404(User, id=user_id)

    # Extract preferences
    preferred_intensity = user.PreferredIntensity
    experience = user.ExperienceLevel
    goal = user.FitnessGoal
    frequency = user.WeeklyWorkoutFrequency
    injuries = user.InjuriesOrLimitations
    fatigue = user.FatigueSensitivity
    recovery = user.RecoveryRate

    # Base Query
    workouts = Workout.objects.all()

    # Filter by Experience Level
    workouts = workouts.filter(Difficulty__iexact=experience)

    # Intensity Mapping
    intensity_map = {"Low": 0.2, "Medium": 0.5, "High": 0.8}
    preferred_score = intensity_map.get(preferred_intensity, 0.5)

    workouts = workouts.filter(
        ai_intensity_score__gte=preferred_score - 0.2,
        ai_intensity_score__lte=preferred_score + 0.3
    )

    # Filter: Goal
    workouts = workouts.filter(RecommendedForGoals__icontains=goal)

    # Filter: Injuries reduce high-impact movements
    if injuries:
        workouts = workouts.exclude(Description__icontains="jump")
        workouts = workouts.exclude(Description__icontains="burpee")
        workouts = workouts.exclude(Description__icontains="sprint")

    # If no results, fallback random selection
    if not workouts.exists():
        workouts = Workout.objects.order_by("?")[:frequency]

    workout_list = [
        {
            "WorkoutID": w.id,
            "Name": w.Name,
            "Difficulty": w.Difficulty,
            "Duration": w.DurationMinutes,
            "Calories": w.Calories,
            "TargetMuscleGroup": w.TargetMuscleGroup,
            "AIIntensityScore": w.ai_intensity_score,
        }
        for w in workouts[:frequency]
    ]

    return JsonResponse({
        "status": "success",
        "TotalWorkoutsRecommended": len(workout_list),
        "workouts": workout_list
    })