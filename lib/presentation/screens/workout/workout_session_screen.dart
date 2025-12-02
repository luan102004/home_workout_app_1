import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../../providers/workout_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../data/datasources/remote/firebase_service.dart';

class WorkoutSessionScreen extends StatefulWidget {
  const WorkoutSessionScreen({super.key});

  @override
  State<WorkoutSessionScreen> createState() => _WorkoutSessionScreenState();
}

class _WorkoutSessionScreenState extends State<WorkoutSessionScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  Timer? _timer;
  int _currentExerciseIndex = 0;
  int _currentSet = 1;
  int _remainingTime = 0;
  bool _isResting = false;
  bool _isPaused = false;
  int _totalElapsedSeconds = 0;

  @override
  void initState() {
    super.initState();
    _initTts();
    _startExercise();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _flutterTts.stop();
    super.dispose();
  }

  Future<void> _initTts() async {
    await _flutterTts.setLanguage('vi-VN');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
  }

  Future<void> _speak(String text) async {
    await _flutterTts.speak(text);
  }

  void _startExercise() {
    final workout =
        Provider.of<WorkoutProvider>(context, listen: false).selectedWorkout;
    if (workout == null || workout.exercises.isEmpty) return;

    final exercise = workout.exercises[_currentExerciseIndex];
    _speak(
        'Bắt đầu ${exercise.name}. ${exercise.reps} lần, ${exercise.sets} sets');

    // Start exercise timer (assuming 30 seconds per set)
    _remainingTime = 30;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!_isPaused) {
        setState(() {
          _totalElapsedSeconds++;
          if (_remainingTime > 0) {
            _remainingTime--;

            // Voice feedback at intervals
            if (_remainingTime == 10) {
              _speak('Còn 10 giây');
            } else if (_remainingTime == 3) {
              _speak('3, 2, 1');
            }
          } else {
            _handleTimerComplete();
          }
        });
      }
    });
  }

  void _handleTimerComplete() {
    final workout =
        Provider.of<WorkoutProvider>(context, listen: false).selectedWorkout;
    if (workout == null) return;

    final exercise = workout.exercises[_currentExerciseIndex];

    if (_isResting) {
      // Rest complete, move to next set or exercise
      setState(() {
        _isResting = false;
        if (_currentSet < exercise.sets) {
          _currentSet++;
          _remainingTime = 30;
          _speak('Set $_currentSet');
        } else {
          _moveToNextExercise();
        }
      });
    } else {
      // Exercise set complete, start rest
      if (_currentSet < exercise.sets) {
        setState(() {
          _isResting = true;
          _remainingTime = exercise.restTime;
          _speak('Nghỉ ${exercise.restTime} giây');
        });
      } else {
        _moveToNextExercise();
      }
    }
  }

  void _moveToNextExercise() {
    final workout =
        Provider.of<WorkoutProvider>(context, listen: false).selectedWorkout;
    if (workout == null) return;

    if (_currentExerciseIndex < workout.exercises.length - 1) {
      setState(() {
        _currentExerciseIndex++;
        _currentSet = 1;
        _isResting = false;
      });
      _startExercise();
    } else {
      _completeWorkout();
    }
  }

  Future<void> _completeWorkout() async {
    _timer?.cancel();
    await _speak('Hoàn thành buổi tập. Tuyệt vời!');

    final workout =
        Provider.of<WorkoutProvider>(context, listen: false).selectedWorkout;
    final user = Provider.of<AuthProvider>(context, listen: false).user;

    if (workout != null && user != null) {
      // Save workout history
      final firebaseService = FirebaseService();
      await firebaseService.saveWorkoutHistory(
        workoutId: workout.id,
        userId: user.id,
        duration: _totalElapsedSeconds ~/ 60,
        caloriesBurned: workout.calories,
      );
    }

    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('🎉 Hoàn Thành!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Bạn đã hoàn thành buổi tập!',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 16),
              _buildResultRow(
                  'Thời gian', '${_totalElapsedSeconds ~/ 60} phút'),
              _buildResultRow('Calories', '${workout?.calories ?? 0} cal'),
              _buildResultRow('Bài tập', '${workout?.exercises.length ?? 0}'),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Go back to detail
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Hoàn Tất'),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildResultRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WorkoutProvider>(
      builder: (context, provider, child) {
        final workout = provider.selectedWorkout;

        if (workout == null || workout.exercises.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('Luyện Tập')),
            body: const Center(child: Text('Không có bài tập')),
          );
        }

        final exercise = workout.exercises[_currentExerciseIndex];
        final progress = (_currentExerciseIndex + 1) / workout.exercises.length;

        return Scaffold(
          appBar: AppBar(
            title: const Text('Đang Luyện Tập'),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Thoát buổi tập?'),
                    content: const Text('Bạn có chắc muốn kết thúc buổi tập?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Tiếp tục'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: const Text('Thoát'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Progress Bar
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.grey.shade300,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
                ),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Exercise Counter
                        Text(
                          'Bài tập ${_currentExerciseIndex + 1}/${workout.exercises.length}',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Exercise Name
                        Text(
                          exercise.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Set Counter
                        Text(
                          'Set $_currentSet/${exercise.sets}',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.grey.shade700,
                          ),
                        ),
                        const SizedBox(height: 48),

                        // Timer Circle
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 250,
                              height: 250,
                              child: CircularProgressIndicator(
                                value: _isResting
                                    ? _remainingTime / exercise.restTime
                                    : _remainingTime / 30,
                                strokeWidth: 12,
                                backgroundColor: Colors.grey.shade300,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  _isResting ? Colors.orange : Colors.blue,
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _isResting ? 'NGHỈ' : 'TẬP',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: _isResting
                                        ? Colors.orange
                                        : Colors.blue,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$_remainingTime',
                                  style: const TextStyle(
                                    fontSize: 72,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'giây',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 48),

                        // Exercise Info
                        if (!_isResting)
                          Text(
                            '${exercise.reps} lần',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        const Spacer(),

                        // Control Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Skip Button
                            ElevatedButton(
                              onPressed: _moveToNextExercise,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(20),
                                shape: const CircleBorder(),
                                backgroundColor: Colors.grey.shade300,
                              ),
                              child: const Icon(
                                Icons.skip_next,
                                size: 32,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(width: 32),

                            // Pause/Play Button
                            ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  _isPaused = !_isPaused;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(24),
                                shape: const CircleBorder(),
                                backgroundColor: Colors.blue,
                              ),
                              child: Icon(
                                _isPaused ? Icons.play_arrow : Icons.pause,
                                size: 40,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 32),

                            // Done Button
                            ElevatedButton(
                              onPressed: _handleTimerComplete,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.all(20),
                                shape: const CircleBorder(),
                                backgroundColor: Colors.green,
                              ),
                              child: const Icon(
                                Icons.check,
                                size: 32,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
