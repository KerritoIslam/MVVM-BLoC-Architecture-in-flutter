import 'package:flutter/material.dart';
import '../models/user.dart';

class LoginViewModel extends ChangeNotifier {
  String email = '';
  String password = '';
  bool isLoading = false;
  String? error;
  User? loggedInUser;

  void setEmail(String value) {
    email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    password = value;
    notifyListeners();
  }

  String? validate() {
    if (email.isEmpty) return 'Email is required';
    if (!email.contains('@')) return 'Enter a valid email';
    if (password.isEmpty) return 'Password is required';
    if (password.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<void> login() async {
    final validationError = validate();
    if (validationError != null) {
      error = validationError;
      notifyListeners();
      return;
    }

    isLoading = true;
    error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    loggedInUser = User(email: email, name: 'John Doe');
    isLoading = false;
    notifyListeners();
  }
}
