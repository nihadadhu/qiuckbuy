import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';

import 'package:http/http.dart' as http;

class AuthService {
  
  static const baseUri = "https://flutterapi-ai91.onrender.com/api/v1";
  Future<String?> login(String email, String password) async {
    try {
      final uri = Uri.parse("$baseUri/auth/login");
      final response = await http.post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["accessToken"] as String?;
      } else {
        debugPrint("Login Failed: " + response.body);
        return null;
      }
    } catch (e) {
      log("Login error: $e");
      debugPrint("Login error: $e");
      return null;
    }
  }

  Future<bool> logout(String token) async {
    try {
      final uri = Uri.parse("$baseUri/auth/logout");
      final response = await http.post(
        uri,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
      );
      return response.statusCode == 200;
    } catch (e) {
      if (kDebugMode) {
        print("Logout Error: $e");
      }
      return false;
    }
  }
Future<Map<String, String>?> signup({
  required String email,
  required String password,
  required String phone,
  required String fullname,
}) async {
  try {
    final uri = Uri.parse("$baseUri/auth/signup");

    final response = await http.post(
      uri,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        'email': email,
        'password': password,
        'phone': phone,
        'fullname': fullname,
      }),
    );

    log("signup status : ${response.statusCode}");
    log("signup response : ${response.body}");

    if (response.statusCode >= 200 && response.statusCode < 300) {
      final decoded = jsonDecode(response.body);

      final data = decoded['data'];

      return {
        "accessToken": data['accessToken'],
        "refreshToken": data['refreshToken'],
      };
    }

    return null;
  } catch (e) {
    log("Signup error: $e");
    return null;
  }
}

 
}
