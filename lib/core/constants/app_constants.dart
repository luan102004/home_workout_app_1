class AppConstants {
  // App Info
  static const String appName = 'Home Workout';
  static const String appVersion = '1.0.0';

  // API Keys (Replace with your actual keys)
  static const String googleMapsApiKey =
      'AIzaSyCUwKbM8-ttmDyv4nn_2aG3dZSYZR0xvSY';
  static const String tmdbApiKey = '4b647572610a76ae7e0d5e0d571f3fb0';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String workoutsCollection = 'workouts';
  static const String exercisesCollection = 'exercises';
  static const String workoutHistoryCollection = 'workout_history';

  // Workout Categories
  static const List<String> workoutCategories = [
    'Strength',
    'Cardio',
    'Yoga',
    'HIIT',
    'Stretching',
    'Pilates',
    'CrossFit',
  ];

  // Difficulty Levels
  static const List<String> difficultyLevels = [
    'Beginner',
    'Intermediate',
    'Advanced',
    'Expert',
  ];

  // Fitness Goals
  static const List<String> fitnessGoals = [
    'Giảm cân',
    'Tăng cơ',
    'Tăng sức bền',
    'Linh hoạt',
    'Sức khỏe tổng quát',
  ];

  // Notification Channels
  static const String workoutReminderChannelId = 'workout_reminders';
  static const String workoutReminderChannelName = 'Workout Reminders';
  static const String workoutReminderChannelDescription =
      'Notifications for workout reminders';

  // Shared Preferences Keys
  static const String isFirstTimeKey = 'is_first_time';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme';
  static const String languageKey = 'language';

  // Default Values
  static const int defaultWorkoutDuration = 30; // minutes
  static const int defaultRestTime = 30; // seconds
  static const int defaultSets = 3;
  static const int defaultReps = 10;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 20;
  static const int minAge = 10;
  static const int maxAge = 100;
  static const double minWeight = 30.0; // kg
  static const double maxWeight = 300.0; // kg
  static const double minHeight = 100.0; // cm
  static const double maxHeight = 250.0; // cm

  // Error Messages
  static const String networkError = 'Lỗi kết nối mạng';
  static const String unknownError = 'Đã xảy ra lỗi không xác định';
  static const String authError = 'Lỗi xác thực';
  static const String validationError = 'Dữ liệu không hợp lệ';
}
