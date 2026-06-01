import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _name = 'Waqas Ahmed';
  String _email = 'waqas@example.com';

  bool get isLoggedIn => _isLoggedIn;
  String get name => _name;
  String get email => _email;

  void login(String email, String password) {
    if (email.isNotEmpty && password.length >= 6) {
      _email = email;
      _isLoggedIn = true;
      notifyListeners();
    }
  }

  void register(String name, String email, String password) {
    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      _name = name;
      _email = email;
      _isLoggedIn = true;
      notifyListeners();
    }
  }

  void updateProfile(String name, String email) {
    _name = name;
    _email = email;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
