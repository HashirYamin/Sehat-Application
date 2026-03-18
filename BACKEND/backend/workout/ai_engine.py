from .models import Exercise
from django.db.models import Q

def match_exercises_for_user(user):
    intensity = getattr(user, "PreferredIntensity", "Medium")
    experience = getattr(user, "ExperienceLevel", "Beginner")
    goal = getattr(user, "FitnessGoal", "General Fitness")
    injuries = getattr(user, "InjuriesOrLimitations", "No")

    exercises = Exercise.objects.all()

    if intensity == "High":
        exercises = exercises.filter(intensity_score__gte=0.7)
    elif intensity == "Medium":
        exercises = exercises.filter(intensity_score__gte=0.4)
    else:
        exercises = exercises.filter(intensity_score__lte=0.5)

    if experience == "Beginner":
        exercises = exercises.filter(workout__difficulty="Beginner")
    elif experience == "Intermediate":
        exercises = exercises.filter(workout__difficulty__in=["Beginner", "Intermediate"])
    else:
        exercises = exercises.filter(workout__difficulty__in=["Intermediate", "Advanced"])

    if "abs" in goal.lower():
        exercises = exercises.filter(Q(muscle_group__icontains="abs"))

    if injuries == "Yes":
        exercises = exercises.exclude(name__icontains="jump")

    return exercises