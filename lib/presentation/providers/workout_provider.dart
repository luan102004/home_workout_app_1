import 'package:flutter/foundation.dart';
import '../../data/models/workout.dart';
import '../../data/datasources/local/database_helper.dart';
import '../../data/datasources/remote/firebase_service.dart';

class WorkoutProvider with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;
  final FirebaseService _firebaseService = FirebaseService();

  List<Workout> _workouts = [];
  List<Workout> _filteredWorkouts = [];
  Workout? _selectedWorkout;
  bool _isLoading = false;
  String? _errorMessage;

  List<Workout> get workouts =>
      _filteredWorkouts.isNotEmpty ? _filteredWorkouts : _workouts;
  Workout? get selectedWorkout => _selectedWorkout;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Load workouts from both local and cloud
  Future<void> loadWorkouts() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load from local database first
      _workouts = await _databaseHelper.readAllWorkouts();

      // Then sync with cloud
      try {
        final cloudWorkouts = await _firebaseService.getAllWorkouts();

        // Merge and update local database
        for (var cloudWorkout in cloudWorkouts) {
          final localWorkout = _workouts.firstWhere(
            (w) => w.id == cloudWorkout.id,
            orElse: () => cloudWorkout,
          );

          if (localWorkout.id != cloudWorkout.id) {
            await _databaseHelper.createWorkout(cloudWorkout);
            _workouts.add(cloudWorkout);
          }
        }
      } catch (e) {
        // If cloud sync fails, continue with local data
        print('Cloud sync failed: $e');
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Create new workout
  Future<bool> createWorkout(Workout workout) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Save to local database
      await _databaseHelper.createWorkout(workout);

      // Save exercises
      for (var exercise in workout.exercises) {
        await _databaseHelper.createExercise(exercise, workout.id);
      }

      // Sync to cloud
      try {
        await _firebaseService.createWorkout(workout);
      } catch (e) {
        print('Cloud sync failed: $e');
      }

      _workouts.add(workout);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Update workout
  Future<bool> updateWorkout(Workout workout) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _databaseHelper.updateWorkout(workout);

      // Delete and recreate exercises
      await _databaseHelper.deleteExercisesByWorkoutId(workout.id);
      for (var exercise in workout.exercises) {
        await _databaseHelper.createExercise(exercise, workout.id);
      }

      // Sync to cloud
      try {
        await _firebaseService.updateWorkout(workout);
      } catch (e) {
        print('Cloud sync failed: $e');
      }

      final index = _workouts.indexWhere((w) => w.id == workout.id);
      if (index != -1) {
        _workouts[index] = workout;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Delete workout
  Future<bool> deleteWorkout(String workoutId) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _databaseHelper.deleteWorkout(workoutId);

      // Sync to cloud
      try {
        await _firebaseService.deleteWorkout(workoutId);
      } catch (e) {
        print('Cloud sync failed: $e');
      }

      _workouts.removeWhere((w) => w.id == workoutId);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Select workout
  void selectWorkout(Workout workout) {
    _selectedWorkout = workout;
    notifyListeners();
  }

  // Filter workouts
  void filterWorkouts(String query) {
    if (query.isEmpty) {
      _filteredWorkouts = [];
    } else {
      _filteredWorkouts = _workouts.where((workout) {
        return workout.name.toLowerCase().contains(query.toLowerCase()) ||
            workout.category.toLowerCase().contains(query.toLowerCase()) ||
            workout.difficulty.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
