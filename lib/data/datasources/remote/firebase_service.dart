import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

import '../../models/user.dart' as app_user;
import '../../models/workout.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Authentication
  Future<firebase_auth.User?> signInWithEmail(
      String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<firebase_auth.User?> signUpWithEmail(
      String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } catch (e) {
      throw Exception('Sign up failed: $e');
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  firebase_auth.User? getCurrentUser() {
    return _auth.currentUser;
  }

  // User Operations
  Future<void> createUserProfile(app_user.User user) async {
    try {
      await _firestore.collection('users').doc(user.id).set(user.toMap());
    } catch (e) {
      throw Exception('Failed to create user profile: $e');
    }
  }

  Future<app_user.User?> getUserProfile(String userId) async {
    try {
      final doc = await _firestore.collection('users').doc(userId).get();
      if (doc.exists) {
        return app_user.User.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get user profile: $e');
    }
  }

  Future<void> updateUserProfile(app_user.User user) async {
    try {
      await _firestore.collection('users').doc(user.id).update(user.toMap());
    } catch (e) {
      throw Exception('Failed to update user profile: $e');
    }
  }

  // Workout Operations (Cloud Firestore)
  Future<void> createWorkout(Workout workout) async {
    try {
      await _firestore
          .collection('workouts')
          .doc(workout.id)
          .set(workout.toMap());
    } catch (e) {
      throw Exception('Failed to create workout: $e');
    }
  }

  Future<List<Workout>> getAllWorkouts() async {
    try {
      final snapshot = await _firestore
          .collection('workouts')
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((doc) => Workout.fromMap(doc.data())).toList();
    } catch (e) {
      throw Exception('Failed to get workouts: $e');
    }
  }

  Future<Workout?> getWorkout(String workoutId) async {
    try {
      final doc = await _firestore.collection('workouts').doc(workoutId).get();
      if (doc.exists) {
        return Workout.fromMap(doc.data()!);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get workout: $e');
    }
  }

  Future<void> updateWorkout(Workout workout) async {
    try {
      await _firestore
          .collection('workouts')
          .doc(workout.id)
          .update(workout.toMap());
    } catch (e) {
      throw Exception('Failed to update workout: $e');
    }
  }

  Future<void> deleteWorkout(String workoutId) async {
    try {
      await _firestore.collection('workouts').doc(workoutId).delete();
    } catch (e) {
      throw Exception('Failed to delete workout: $e');
    }
  }

  // Storage Operations
  Future<String> uploadImage(File imageFile, String path) async {
    try {
      final ref = _storage.ref().child(path);
      final uploadTask = await ref.putFile(imageFile);
      return await uploadTask.ref.getDownloadURL();
    } catch (e) {
      throw Exception('Failed to upload image: $e');
    }
  }

  Future<void> deleteImage(String imageUrl) async {
    try {
      final ref = _storage.refFromURL(imageUrl);
      await ref.delete();
    } catch (e) {
      throw Exception('Failed to delete image: $e');
    }
  }

  // Workout History
  Future<void> saveWorkoutHistory({
    required String workoutId,
    required String userId,
    required int duration,
    required int caloriesBurned,
  }) async {
    try {
      await _firestore.collection('workout_history').add({
        'workoutId': workoutId,
        'userId': userId,
        'completedAt': DateTime.now().toIso8601String(),
        'duration': duration,
        'caloriesBurned': caloriesBurned,
      });
    } catch (e) {
      throw Exception('Failed to save workout history: $e');
    }
  }

  Stream<List<Map<String, dynamic>>> getWorkoutHistory(String userId) {
    return _firestore
        .collection('workout_history')
        .where('userId', isEqualTo: userId)
        .orderBy('completedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => doc.data()).toList());
  }
}
