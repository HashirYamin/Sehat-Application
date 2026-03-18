from django.db import models
from django.contrib.auth import get_user_model

User = get_user_model()


# -----------------------------
# 1. Workout Category
# -----------------------------
class WorkoutCategory(models.Model):
    name = models.CharField(max_length=100)
    description = models.TextField(blank=True)
    image_url = models.URLField(blank=True)

    def __str__(self):
        return self.name


# -----------------------------
# 2. Workout (AI-ready)
# -----------------------------
class Workout(models.Model):
    DIFFICULTY_CHOICES = [
        ('Beginner', 'Beginner'),
        ('Intermediate', 'Intermediate'),
        ('Advanced', 'Advanced'),
    ]

    category = models.ForeignKey(WorkoutCategory, on_delete=models.CASCADE, related_name="workouts")
    name = models.CharField(max_length=100)
    difficulty = models.CharField(max_length=20, choices=DIFFICULTY_CHOICES, default='Beginner')
    duration_minutes = models.IntegerField()
    calories = models.IntegerField()
    description = models.TextField(blank=True)
    thumbnail_image = models.URLField(blank=True)

    # AI-ready fields
    target_muscle_group = models.CharField(max_length=100, blank=True)
    ai_intensity_score = models.FloatField(default=1.0)  # used by AI for adaptation
    recommended_for_goals = models.JSONField(default=list)  # e.g ["weight_loss","muscle_gain"]

    equipment_needed = models.JSONField(default=list)  # ["Dumbbells", "Mat"]

    def __str__(self):
        return f"{self.name} ({self.difficulty})"


# -----------------------------
# 3. Exercise (with order)
# -----------------------------
class Exercise(models.Model):
    workout = models.ForeignKey(Workout, on_delete=models.CASCADE, related_name="exercises")
    name = models.CharField(max_length=100)
    video_url = models.URLField(blank=True)
    muscle_group = models.CharField(max_length=100)
    equipment_required = models.CharField(max_length=100, blank=True)

    description = models.TextField(blank=True)
    steps = models.TextField(blank=True)

    duration_seconds = models.IntegerField(default=30)
    repetitions = models.IntegerField(default=10)
    sets = models.IntegerField(default=3)
    order_in_workout = models.IntegerField(default=1)

    # AI fields
    intensity_score = models.FloatField(default=1.0)

    def __str__(self):
        return self.name


# -----------------------------
# 4. Workout Schedule (User Planned)
# -----------------------------
class WorkoutSchedule(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    workout = models.ForeignKey(Workout, on_delete=models.CASCADE)
    date = models.DateField()
    time = models.TimeField()

    # User customizations
    custom_repetitions = models.IntegerField(null=True, blank=True)
    custom_weight = models.FloatField(null=True, blank=True)
    difficulty_override = models.CharField(max_length=20, blank=True)

    notes = models.TextField(blank=True)

    def __str__(self):
        return f"{self.user} - {self.workout.name} on {self.date}"


# -----------------------------
# 5. Workout Session (AI Adaptation Engine)
# -----------------------------
class WorkoutSession(models.Model):
    SESSION_STATUS = [
        ('completed', 'Completed'),
        ('skipped', 'Skipped'),
        ('partial', 'Partially Completed'),
    ]

    user = models.ForeignKey(User, on_delete=models.CASCADE)
    workout = models.ForeignKey(Workout, on_delete=models.SET_NULL, null=True)
    date = models.DateField(auto_now_add=True)
    status = models.CharField(max_length=20, choices=SESSION_STATUS)

    calories_burned = models.IntegerField(default=0)
    time_spent_minutes = models.IntegerField(default=0)
    exercises_completed = models.JSONField(default=list)

    # AI learning fields
    fatigue_score = models.FloatField(default=0.5)   # 0-1 scale
    performance_score = models.FloatField(default=0.5)
    recovery_time_hours = models.IntegerField(default=24)

    def __str__(self):
        return f"{self.user} - {self.workout} - {self.status}"

class UserPersonalizedPlan(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)

    fitness_goal = models.CharField(max_length=100)      # weight loss, muscle gain, abs, etc.
    experience_level = models.CharField(max_length=50, default="Beginner")  
    plan_duration_days = models.IntegerField(default=7)  # 7-day plan by default

    generated_on = models.DateTimeField(auto_now_add=True)
    is_active = models.BooleanField(default=True)        # latest active plan

    notes = models.TextField(blank=True)                 # AI-detailed notes

    def __str__(self):
        return f"{self.user.username} - {self.fitness_goal}"
    
class UserExercisePlan(models.Model):
    user_plan = models.ForeignKey(
        UserPersonalizedPlan,
        on_delete=models.CASCADE,
        related_name="exercise_plan"
    )
    exercise = models.ForeignKey(Exercise, on_delete=models.CASCADE)
    sets = models.IntegerField(default=3)
    reps = models.IntegerField(default=12)
    rest_seconds = models.IntegerField(default=60)
    day = models.CharField(max_length=20)
    order = models.IntegerField(default=1)

    def __str__(self):
        return f"{self.exercise.name} for {self.user_plan.user.username}"

class UserDailyTracking(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE)
    exercise = models.ForeignKey(Exercise, on_delete=models.CASCADE)
    date = models.DateField()
    status = models.CharField(max_length=20)  # done / skipped / partial

    def __str__(self):
        return f"{self.user.username} - {self.exercise.name} - {self.status}"