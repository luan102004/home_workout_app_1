import 'package:flutter/material.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/register_screen.dart';
import '../presentation/screens/home/home_screen.dart';
import '../presentation/screens/workout/workout_list_screen.dart';
import '../presentation/screens/workout/workout_detail_screen.dart';
import '../presentation/screens/workout/workout_session_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/map/gym_map_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String workoutList = '/workout-list';
  static const String workoutDetail = '/workout-detail';
  static const String workoutSession = '/workout-session';
  static const String profile = '/profile';
  static const String gymMap = '/gym-map';

  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    login: (context) => const LoginScreen(),
    register: (context) => const RegisterScreen(),
    home: (context) => const HomeScreen(),
    workoutList: (context) => const WorkoutListScreen(),
    workoutDetail: (context) => const WorkoutDetailScreen(),
    workoutSession: (context) => const WorkoutSessionScreen(),
    profile: (context) => const ProfileScreen(),
    gymMap: (context) => const GymMapScreen(),
  };
}
