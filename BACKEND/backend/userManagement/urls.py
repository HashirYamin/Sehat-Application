from django.urls import path
from . import views

urlpatterns = [
    # User CRUD
    path("users/", views.list_users, name="list_users"),
    path("details/<int:user_id>/", views.user_detail, name="user_detail"),
    path("create/", views.create_user, name="create_user"),
    path("<int:user_id>/update/", views.update_user, name="update_user"),
    path("<int:user_id>/delete/", views.delete_user, name="delete_user"),
    
    # Authentication
    path('login/', views.login_user, name='login_user'),

    # Personalized Workout Plan
    # Personalized Workout Plan
path("user/<int:user_id>/personalized-plan/", views.personalized_plan, name="personalized_plan"),
path("me/personalized-plan/", views.personalized_plan, name="my_personalized_plan"),  # current user
]