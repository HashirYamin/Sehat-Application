from django.urls import path, include
from rest_framework.routers import DefaultRouter
from . import views
from .views import UserPersonalizedPlanViewSet, UserExercisePlanViewSet, UserDailyTrackingViewSet

# ============================================================
# DRF ROUTER (ModelViewSets)
# ============================================================

router = DefaultRouter()
router.register(r'user-personalized-plan', UserPersonalizedPlanViewSet, basename='user-personalized-plan')
router.register(r'user-exercise-plan', UserExercisePlanViewSet, basename='user-exercise-plan')
router.register(r'user-daily-tracking', UserDailyTrackingViewSet, basename='user-daily-tracking')

# ============================================================
# FUNCTION BASED API URLS
# ============================================================

urlpatterns = [
    # Router APIs
    path('', include(router.urls)),

    # Categories / Workouts / Exercises
    path('categories/', views.get_categories),
    path('workouts/<int:category_id>/', views.get_workouts),
    path('exercises/<int:workout_id>/', views.get_exercises),

    # Schedule
    path('schedule/add/', views.add_schedule),
    path('schedule/list/', views.list_schedules),
    path('schedule/delete/<int:schedule_id>/', views.delete_schedule),

    # Sessions
    path('session/add/', views.add_session),
    path('session/list/', views.list_sessions),

    # AI + Personalized
    path('recommend/', views.ai_recommendation),
    path('personalized-plan/', views.personalized_plan),

    # UserPlan Models
    path("plan/generate/<int:user_id>/", views.generate_personalized_plan),
    path("plan/user/<int:user_id>/", views.get_user_plan),

    path("plan/generate30/<int:user_id>/", views.generate_30_days_plan),
]