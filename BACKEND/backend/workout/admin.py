from django.contrib import admin
from .models import (
    WorkoutCategory, Workout, Exercise,
    WorkoutSchedule, WorkoutSession,
    UserPersonalizedPlan, UserExercisePlan, UserDailyTracking
)

admin.site.register(WorkoutCategory)
admin.site.register(Workout)
admin.site.register(Exercise)
admin.site.register(WorkoutSchedule)
admin.site.register(WorkoutSession)
admin.site.register(UserPersonalizedPlan)
admin.site.register(UserExercisePlan)
admin.site.register(UserDailyTracking)
