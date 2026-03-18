from django.db import models
from django.contrib.auth.models import AbstractBaseUser, BaseUserManager
from django.utils import timezone
from django.contrib.auth.models import AbstractUser


# -----------------------------
# Custom User Manager
# -----------------------------
class UserManager(BaseUserManager):
    def create_user(self, email, password=None, **extra_fields):
        if not email:
            raise ValueError("Email is required")

        email = self.normalize_email(email)
        user = self.model(UserEmail=email, **extra_fields)

        if password:
            user.set_password(password)

        user.save(using=self._db)
        return user

    def create_superuser(self, email, password=None, **extra_fields):
        extra_fields.setdefault("is_staff", True)
        extra_fields.setdefault("is_superuser", True)

        return self.create_user(email, password, **extra_fields)


# -----------------------------
# Custom User Model
# -----------------------------
class User(AbstractBaseUser):
    # Basic Information
    UserFirstName = models.CharField(max_length=50)
    UserLastName = models.CharField(max_length=50)
    UserEmail = models.EmailField(unique=True)
    UserGender = models.CharField(max_length=10, choices=[
        ("Male", "Male"),
        ("Female", "Female"),
        ("Other", "Other")
    ])

    UserWeight = models.FloatField()        # in kg
    UserHeight = models.FloatField()        # in cm
    DateOfBirth = models.DateField()

    # Activity Level
    ActivityLevel = models.CharField(max_length=50, choices=[
        ("Sedentary", "Sedentary"),
        ("Lightly Active", "Lightly Active"),
        ("Moderately Active", "Moderately Active"),
        ("Very Active", "Very Active")
    ])

    # Fitness Goal
    FitnessGoal = models.CharField(max_length=50, choices=[
        ("Weight Loss", "Weight Loss"),
        ("Muscle Gain", "Muscle Gain"),
        ("General Fitness", "General Fitness"),
        ("Endurance", "Endurance")
    ])

    # Experience
    ExperienceLevel = models.CharField(max_length=50, choices=[
        ("Beginner", "Beginner"),
        ("Intermediate", "Intermediate"),
        ("Advanced", "Advanced")
    ])

    # Weekly Frequency
    WeeklyWorkoutFrequency = models.IntegerField(default=3)

    # Injuries
    InjuriesOrLimitations = models.TextField(blank=True, null=True)

    # Preferences
    PreferredIntensity = models.CharField(max_length=50, choices=[
        ("Low", "Low"),
        ("Medium", "Medium"),
        ("High", "High")
    ])

    PreferredWorkoutTime = models.CharField(max_length=50, choices=[
        ("Morning", "Morning"),
        ("Afternoon", "Afternoon"),
        ("Evening", "Evening"),
        ("Night", "Night")
    ])

    # NEW — Required for future AI personalization
    RecoveryRate = models.FloatField(default=1.0)  # 1.0 = normal, <1 slow recovery
    FatigueSensitivity = models.FloatField(default=1.0)  # how quickly user gets tired

    # System fields
    last_login = models.DateTimeField(default=timezone.now)
    created_at = models.DateTimeField(auto_now_add=True)

    # Required Django fields
    is_active = models.BooleanField(default=True)
    is_staff = models.BooleanField(default=False)
    is_superuser = models.BooleanField(default=False)

    USERNAME_FIELD = "UserEmail"
    REQUIRED_FIELDS = ["UserFirstName", "UserLastName"]

    objects = UserManager()

    def __str__(self):
        return f"{self.UserFirstName} {self.UserLastName}"