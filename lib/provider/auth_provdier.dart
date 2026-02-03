import 'package:flutter/material.dart';
import 'package:quikbuy/models/category_model.dart';
import 'package:quikbuy/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  String? _accessToken;

  bool _isInitialized = false;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isSignedUp = false;
  List<CategoryModel> _categories = [];

  bool get isInitialized => _isInitialized;
  bool get isLoading => _isLoading;
  bool get isLoggedIn => _accessToken != null;
  String? get errorMessage => _errorMessage;
  bool get isSignedUp => _isSignedUp;
  List<CategoryModel> get categories => _categories;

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
  notifyListeners();

  final result = await _authService.signup(
    email: email,
    password: password,
    phone: phone,
    fullname: fullname,
  );

  if (result != null) {
    final prefs = await SharedPreferences.getInstance();

    _accessToken = result['accessToken'];

    await prefs.setString("accessToken", result['accessToken']!);
    await prefs.setString("refreshToken", result['refreshToken']!);

    _isSignedUp = true;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  _isLoading = false;
  notifyListeners();
  return false;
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
