import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static const String apiUrl =
      'https://api.calorieninjas.com/v1/nutrition?query=';

  // Base URL for emulator or default
  static const String baseUrl = 'http://192.168.100.2:8000';

  // Base URL for real device (from .env)
  static final String baseUrlDevice =
      dotenv.env['DEVICE_IP'] ?? 'http://192.168.100.2:8000';

  static final String apiKey = dotenv.env['API_KEY'] ?? '';

  // ---------------- USER MODULE ----------------
  static String get createUser => "$baseUrlDevice/user/create/";
  static String get loginUser => "$baseUrlDevice/user/login/";
  static String get updateUser => "$baseUrlDevice/user/update/";
  static String get deleteUser => "$baseUrlDevice/user/delete/";
  static String get getUserDetails => "$baseUrlDevice/user/details/";

  // ---------------- SLEEP TRACKER MODULE ----------------
  static String get logSleep => '$baseUrlDevice/sleep/sleepadd/';
  static String getSleepLogsUserChart(int id) =>
      '$baseUrlDevice/sleep/sleepLineChart/$id';
  static String getSleepLogsUser(int id) =>
      '$baseUrlDevice/sleep/sleepGetByUser/$id';

  // ---------------- DISEASE MODULE ----------------
  static String get predictDiseaseDiabetes =>
      '$baseUrlDevice/disease/predict/diabetes/';
  static String get predictDiseaseHypertension =>
      '$baseUrlDevice/disease/predict/hypertension/';
  static String get diseaseHistory =>
      '$baseUrlDevice/disease/history/';

      // ---------------- WORKOUT MODULE ----------------

// Get all workout categories
static String get workoutCategories =>
    "$baseUrlDevice/workout/categories/";

// Get workouts of a category
static String getWorkouts(int categoryId) =>
    "$baseUrlDevice/workout/workouts/$categoryId/";

// Get exercises of a workout
static String getExercises(int workoutId) =>
    "$baseUrlDevice/workout/exercises/$workoutId/";

// Add workout schedule
static String get addSchedule =>
    "$baseUrlDevice/workout/schedule/add/";

// List workout schedules
static String get listSchedules =>
    "$baseUrlDevice/workout/schedule/list/";

// Delete schedule
static String deleteSchedule(int id) =>
    "$baseUrlDevice/workout/schedule/delete/$id/";

// Add workout session (completed workout)
static String get addSession =>
    "$baseUrlDevice/workout/session/add/";

// List workout session history
static String get listSessions =>
    "$baseUrlDevice/workout/session/list/";

// AI recommendation
static String get workoutRecommendation =>
    "$baseUrlDevice/workout/recommend/";

  // ---------------- NUTRITION MODULE ----------------
  static String get logMealsCalories => '$baseUrlDevice/meals/logCalories/';
  static String get logMeals => '$baseUrlDevice/meals/log/';
  static String get mealsData => '$baseUrlDevice/meals/getData/';

  static String mealsDataByDate(int userId, String date) =>
      '$baseUrlDevice/meals/getData/date/?date=$date&user_id=$userId';
}





// import 'package:flutter_dotenv/flutter_dotenv.dart';

// class ApiConstants {

//   // ---------------- EXTERNAL API ----------------
//   static const String apiUrl =
//       'https://api.calorieninjas.com/v1/nutrition?query=';

//   // ---------------- BASE URLs ----------------
//   // Emulator (make sure to include http://)
//   static const String baseUrl = 'http://192.168.100.2:8000';

//   // Real device (loaded from .env)
//   static final String baseUrlDevice =
//       dotenv.env['DEVICE_IP'] ?? 'http://192.168.100.2:8000';

//   // API Key
//   static final String apiKey =
//       dotenv.env['API_KEY'] ?? '';

//   // ================= USER MODULE =================
//   static const String createUser = '$baseUrl/user/create/';
//   static const String loginUser = '$baseUrl/user/login/';
//   static const String updateUser = '$baseUrl/user/update/';
//   static const String deleteUser = '$baseUrl/user/delete/';
//   static const String getUserDetails = '$baseUrl/user/details/';

//   static final String createUser2 = '$baseUrlDevice/user/create/';
//   static final String loginUser2 = '$baseUrlDevice/user/login/';
//   static final String updateUser2 = '$baseUrlDevice/user/update/';
//   static final String deleteUser2 = '$baseUrlDevice/user/delete/';
//   static final String getUserDetails2 = '$baseUrlDevice/user/details/';

//   // ================= SLEEP TRACKER MODULE =================
//   static const String logSleep = '$baseUrl/sleep/sleepadd/';

//   static String getSleepLogsUserChart(int userIDForSleepChart) =>
//       '$baseUrl/sleep/sleepLineChart/$userIDForSleepChart';

//   static String getSleepLogsUser(int userIDForSleepLogs) =>
//       '$baseUrl/sleep/sleepGetByUser/$userIDForSleepLogs';

//   static final String logSleep2 = '$baseUrlDevice/sleep/log/';
//   static final String getSleepLogs2 = '$baseUrlDevice/sleep/all/';
//   static final String getSleepStats2 = '$baseUrlDevice/sleep/stats/';

//   // ================= DISEASE MODULE =================
//   static const String predictDiseaseDiabetes =
//       '$baseUrl/disease/predict/diabetes/';

//   static const String predictDiseaseHypertension =
//       '$baseUrl/disease/predict/hypertension/';

//   static const String diseaseHistory =
//       '$baseUrl/disease/history/';

//   static final String predictDisease2 =
//       '$baseUrlDevice/disease/predict/';

//   static final String diseaseHistory2 =
//       '$baseUrlDevice/disease/history/';

//   // ================= NUTRITION TRACKER MODULE =================
//   static const String logMealsCalories =
//       '$baseUrl/meals/logCalories/';

//   static const String logMeals =
//       '$baseUrl/meals/log/';

//   static const String mealsData =
//       '$baseUrl/meals/getData/';

//   static String mealsDataByDate(int userId, String formattedDate) =>
//       '$baseUrl/meals/getData/date/?date=$formattedDate&user_id=$userId';

//   static final String logMeals2 =
//       '$baseUrlDevice/meals/log/';

//   static final String mealsData2 =
//       '$baseUrlDevice/meals/getData/';

//   static String mealsDataByDate2(int userId, String formattedDate) =>
//       '$baseUrlDevice/meals/getData/date/?date=$formattedDate&user_id=$userId';
// }
