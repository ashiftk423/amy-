import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Simple user model to replace Firebase User
class SimpleUser {
  final String uid;
  final String email;
  final String displayName;
  final bool emailVerified;

  SimpleUser({
    required this.uid,
    required this.email,
    required this.displayName,
    this.emailVerified = false,
  });

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'displayName': displayName,
    'emailVerified': emailVerified,
  };

  factory SimpleUser.fromJson(Map<String, dynamic> json) => SimpleUser(
    uid: json['uid'] ?? '',
    email: json['email'] ?? '',
    displayName: json['displayName'] ?? '',
    emailVerified: json['emailVerified'] ?? false,
  );
}

class AuthProvider extends ChangeNotifier {
  SimpleUser? _user;
  bool _isLoading = false;
  String? _error;

  SimpleUser? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _loadUserFromPrefs();
  }

  // Load user from SharedPreferences on app start
  Future<void> _loadUserFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userEmail = prefs.getString('user_email');
      final userName = prefs.getString('user_name');
      final userUid = prefs.getString('user_uid');
      
      if (userEmail != null && userUid != null) {
        _user = SimpleUser(
          uid: userUid,
          email: userEmail,
          displayName: userName ?? '',
          emailVerified: true,
        );
        debugPrint('User loaded from preferences: ${_user!.email}');
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading user from preferences: $e');
    }
  }

  // Simple email/password registration (stores locally)
  Future<void> registerWithEmail(String email, String password, String name) async {
    debugPrint('Starting local registration for: $email');
    
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      // Basic email validation
      if (!_isValidEmail(email)) {
        throw Exception('Invalid email format');
      }
      
      if (password.length < 6) {
        throw Exception('Password must be at least 6 characters');
      }
      
      // Check if user already exists
      final prefs = await SharedPreferences.getInstance();
      final existingEmail = prefs.getString('user_email');
      if (existingEmail == email) {
        throw Exception('User already exists with this email');
      }
      
      // Create new user
      final uid = DateTime.now().millisecondsSinceEpoch.toString();
      _user = SimpleUser(
        uid: uid,
        email: email,
        displayName: name,
        emailVerified: true,
      );
      
      // Save to SharedPreferences
      await prefs.setString('user_email', email);
      await prefs.setString('user_name', name);
      await prefs.setString('user_uid', uid);
      await prefs.setString('user_password', password); // In real app, hash this!
      
      debugPrint('Registration completed successfully');
      
    } catch (e) {
      debugPrint('Registration error: $e');
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Simple email/password sign in
  Future<void> signInWithEmail(String email, String password) async {
    debugPrint('Starting local sign-in for: $email');
    
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      final prefs = await SharedPreferences.getInstance();
      final storedEmail = prefs.getString('user_email');
      final storedPassword = prefs.getString('user_password');
      final storedName = prefs.getString('user_name');
      final storedUid = prefs.getString('user_uid');
      
      if (storedEmail != email) {
        throw Exception('No user found with this email');
      }
      
      if (storedPassword != password) {
        throw Exception('Incorrect password');
      }
      
      _user = SimpleUser(
        uid: storedUid ?? DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        displayName: storedName ?? '',
        emailVerified: true,
      );
      
      debugPrint('Sign-in completed successfully');
      
    } catch (e) {
      debugPrint('Sign-in error: $e');
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Password reset (mock implementation)
  Future<void> resetPassword(String email) async {
    debugPrint('Password reset requested for: $email');
    
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      final prefs = await SharedPreferences.getInstance();
      final storedEmail = prefs.getString('user_email');
      
      if (storedEmail != email) {
        throw Exception('No user found with this email');
      }
      
      // In a real app, you would send an email or implement actual reset logic
      debugPrint('Password reset email would be sent to: $email');
      
    } catch (e) {
      debugPrint('Password reset error: $e');
      _error = e.toString().replaceAll('Exception: ', '');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Google Sign In (mock implementation - just creates a demo user)
  Future<void> signInWithGoogle() async {
    debugPrint('Starting mock Google sign-in');
    
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      // Simulate Google sign-in delay
      await Future.delayed(const Duration(seconds: 1));
      
      // Create a demo Google user
      final uid = 'google_${DateTime.now().millisecondsSinceEpoch}';
      _user = SimpleUser(
        uid: uid,
        email: 'demo@google.com',
        displayName: 'Demo Google User',
        emailVerified: true,
      );
      
      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_email', _user!.email);
      await prefs.setString('user_name', _user!.displayName);
      await prefs.setString('user_uid', _user!.uid);
      
      debugPrint('Mock Google sign-in completed successfully');
      
    } catch (e) {
      debugPrint('Google sign-in error: $e');
      _error = 'Google sign-in failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Sign Out
  Future<void> signOut() async {
    debugPrint('Starting sign-out');
    
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();
      
      _user = null;
      
      // Clear user data from SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_email');
      await prefs.remove('user_name');
      await prefs.remove('user_uid');
      await prefs.remove('user_password');
      
      debugPrint('Sign-out completed successfully');
      
    } catch (e) {
      debugPrint('Sign-out error: $e');
      _error = 'Sign-out failed. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Helper method for email validation
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
} 