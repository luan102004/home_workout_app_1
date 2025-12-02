import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../../data/datasources/remote/firebase_service.dart';
import '../../data/datasources/remote/google_signin_service.dart';
import '../../data/models/user.dart';

class AuthProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  final GoogleSignInService _googleSignInService = GoogleSignInService();
  firebase_auth.User? _firebaseUser;
  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  firebase_auth.User? get firebaseUser => _firebaseUser;
  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _firebaseUser != null;

  AuthProvider() {
    _firebaseUser = _firebaseService.getCurrentUser();
    if (_firebaseUser != null) {
      _loadUserProfile();
    }
  }

  Future<void> _loadUserProfile() async {
    if (_firebaseUser == null) return;

    try {
      _user = await _firebaseService.getUserProfile(_firebaseUser!.uid);
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  Future<bool> signIn(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _firebaseUser = await _firebaseService.signInWithEmail(email, password);
      await _loadUserProfile();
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

  Future<bool> signUp({
    required String email,
    required String password,
    required String name,
    required int age,
    required double weight,
    required double height,
    required String gender,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _firebaseUser = await _firebaseService.signUpWithEmail(email, password);

      if (_firebaseUser != null) {
        final newUser = User(
          id: _firebaseUser!.uid,
          email: email,
          name: name,
          age: age,
          weight: weight,
          height: height,
          gender: gender,
          fitnessLevel: 'Beginner',
          goals: [],
          createdAt: DateTime.now(),
        );

        await _firebaseService.createUserProfile(newUser);
        _user = newUser;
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

  Future<void> signOut() async {
    await _firebaseService.signOut();
    await _googleSignInService.signOut();
    _firebaseUser = null;
    _user = null;
    notifyListeners();
  }

  Future<void> updateProfile(User updatedUser) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firebaseService.updateUserProfile(updatedUser);
      _user = updatedUser;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Google Sign In
  Future<bool> signInWithGoogle() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final userCredential = await _googleSignInService.signInWithGoogle();

      if (userCredential == null) {
        // User đã cancel việc sign in
        _isLoading = false;
        _errorMessage = 'Đã hủy đăng nhập';
        notifyListeners();
        return false;
      }

      _firebaseUser = userCredential.user;

      if (_firebaseUser != null) {
        // Check if user profile exists
        var existingUser = await _firebaseService.getUserProfile(_firebaseUser!.uid);

        if (existingUser == null) {
          // Create new user profile
          final newUser = User(
            id: _firebaseUser!.uid,
            email: _firebaseUser!.email ?? '',
            name: _firebaseUser!.displayName ?? 'User',
            photoUrl: _firebaseUser!.photoURL,
            age: 25,
            weight: 70.0,
            height: 170.0,
            gender: 'Other',
            fitnessLevel: 'Beginner',
            goals: [],
            createdAt: DateTime.now(),
          );
          await _firebaseService.createUserProfile(newUser);
          _user = newUser;
        } else {
          _user = existingUser;
        }
      }

      _isLoading = false;
      notifyListeners();

      // ✅ Đảm bảo return true khi thành công
      print('✅ Google Sign-In Success: User ${_user?.name}');
      return true;

    } catch (e) {
      _errorMessage = 'Lỗi đăng nhập: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      print('❌ Google Sign-In Error: $e');
      return false;
    }
  }
}