import 'package:flutter/material.dart';
import 'package:quikbuy/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _accessToken;

  bool _isInitialized = false;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isSignedUp = false;

  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _accessToken != null;
  String? get errorMessage => _errorMessage;
  bool get isSignedUp => _isSignedUp;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _authService.login(email, password);
      if (token == null) return false;

      _accessToken = token;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("accessToken", _accessToken!);

      _isInitialized = true;
      return true;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

 Future<bool> signup({
  required String email,
  required String password,
  required String phone,
  required String fullname,
}) async {
  _isLoading = true;
  _errorMessage = null;
  notifyListeners();

  final success = await _authService.signup(
    email: email,
    password: password,
    phone: phone,
    fullname: fullname,
  );

  _isLoading = false;

  if (success) {
    _isSignedUp = true;
  } else {
    _errorMessage = "Signup failed. Please try again";
  }

  notifyListeners();
  return success; 
}


  Future<void> loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _accessToken = prefs.getString("accessToken");
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    _accessToken = null;
    notifyListeners();
  }
}
