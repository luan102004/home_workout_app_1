import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      // Common
      'app_name': 'Home Workout',
      'ok': 'OK',
      'cancel': 'Cancel',
      'save': 'Save',
      'delete': 'Delete',
      'edit': 'Edit',
      'add': 'Add',
      'share': 'Share',
      'loading': 'Loading...',

      // Auth
      'login': 'Login',
      'register': 'Register',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm Password',
      'forgot_password': 'Forgot Password?',
      'sign_in_google': 'Sign in with Google',
      'no_account': 'Don\'t have an account?',
      'have_account': 'Already have an account?',
      'sign_out': 'Sign Out',

      // Home
      'home': 'Home',
      'workouts': 'Workouts',
      'gyms': 'Gyms',
      'profile': 'Profile',
      'progress': 'Progress',
      'meals': 'Meals',

      // Workout
      'workout_name': 'Workout Name',
      'duration': 'Duration',
      'calories': 'Calories',
      'difficulty': 'Difficulty',
      'category': 'Category',
      'exercises': 'Exercises',
      'start_workout': 'Start Workout',
      'complete_workout': 'Complete Workout',

      // Profile
      'personal_info': 'Personal Information',
      'name': 'Name',
      'age': 'Age',
      'weight': 'Weight',
      'height': 'Height',
      'bmi': 'BMI',
      'settings': 'Settings',

      // Progress
      'total_workouts': 'Total Workouts',
      'total_calories': 'Total Calories',
      'total_time': 'Total Time',
      'achievements': 'Achievements',

      // Meals
      'breakfast': 'Breakfast',
      'lunch': 'Lunch',
      'dinner': 'Dinner',
      'snack': 'Snack',
      'add_meal': 'Add Meal',
      'meal_plan': 'Meal Plan',

      // Settings
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'notifications': 'Notifications',
      'about': 'About',
    },
    'vi': {
      // Common
      'app_name': 'Luyện Tập Tại Nhà',
      'ok': 'OK',
      'cancel': 'Hủy',
      'save': 'Lưu',
      'delete': 'Xóa',
      'edit': 'Sửa',
      'add': 'Thêm',
      'share': 'Chia sẻ',
      'loading': 'Đang tải...',

      // Auth
      'login': 'Đăng Nhập',
      'register': 'Đăng Ký',
      'email': 'Email',
      'password': 'Mật khẩu',
      'confirm_password': 'Xác nhận mật khẩu',
      'forgot_password': 'Quên mật khẩu?',
      'sign_in_google': 'Đăng nhập với Google',
      'no_account': 'Chưa có tài khoản?',
      'have_account': 'Đã có tài khoản?',
      'sign_out': 'Đăng Xuất',

      // Home
      'home': 'Trang Chủ',
      'workouts': 'Bài Tập',
      'gyms': 'Phòng Gym',
      'profile': 'Cá Nhân',
      'progress': 'Tiến Độ',
      'meals': 'Bữa Ăn',

      // Workout
      'workout_name': 'Tên Bài Tập',
      'duration': 'Thời Lượng',
      'calories': 'Calories',
      'difficulty': 'Độ Khó',
      'category': 'Danh Mục',
      'exercises': 'Bài Tập',
      'start_workout': 'Bắt Đầu Luyện Tập',
      'complete_workout': 'Hoàn Thành',

      // Profile
      'personal_info': 'Thông Tin Cá Nhân',
      'name': 'Họ Tên',
      'age': 'Tuổi',
      'weight': 'Cân Nặng',
      'height': 'Chiều Cao',
      'bmi': 'BMI',
      'settings': 'Cài Đặt',

      // Progress
      'total_workouts': 'Tổng Số Buổi Tập',
      'total_calories': 'Tổng Calories',
      'total_time': 'Tổng Thời Gian',
      'achievements': 'Thành Tích',

      // Meals
      'breakfast': 'Sáng',
      'lunch': 'Trưa',
      'dinner': 'Tối',
      'snack': 'Snack',
      'add_meal': 'Thêm Món',
      'meal_plan': 'Kế Hoạch Ăn',

      // Settings
      'dark_mode': 'Chế Độ Tối',
      'language': 'Ngôn Ngữ',
      'notifications': 'Thông Báo',
      'about': 'Về Chúng Tôi',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Helper getters
  String get appName => translate('app_name');
  String get login => translate('login');
  String get register => translate('register');
  String get email => translate('email');
  String get password => translate('password');
  String get home => translate('home');
  String get workouts => translate('workouts');
  String get profile => translate('profile');
  String get settings => translate('settings');
  String get darkMode => translate('dark_mode');
  String get language => translate('language');
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'vi'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
