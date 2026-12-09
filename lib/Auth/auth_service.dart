import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../Models/auth_user.dart';

class AuthException implements Exception {
  final String message;

  AuthException(this.message);
}

class AuthService {
  final storage = const FlutterSecureStorage();

  // Replace with your deployed Vercel URL.
  static const String baseUrl =
      'https://YOUR-PROJECT.vercel.app/api/workerseekers';

  Future<AuthUser> login({
    required String phone,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'phone': phone,
          'password': password,
        }),
      )
          .timeout(const Duration(seconds: 20));

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final token = data['token'];

        if (token is! String || token.isEmpty) {
          throw AuthException('Login response is missing a token');
        }

        final user = AuthUser.fromJson(data['user']);

        await storage.write(
          key: 'auth_token',
          value: token,
        );

        await storage.write(
          key: 'auth_user',
          value: jsonEncode(data['user']),
        );

        return user;
      }

      if (response.statusCode == 401) {
        throw AuthException('Invalid phone number or password');
      }

      if (response.statusCode == 400) {
        throw AuthException(
          data['message'] ?? 'Please check your input',
        );
      }

      throw AuthException('Server error. Please try again.');
    } on AuthException {
      rethrow;
    } on SocketException {
      throw AuthException('No internet connection');
    } on FormatException {
      throw AuthException('Invalid server response');
    } catch (e) {
      throw AuthException('Unable to log in. Please try again.');
    }
  }

  Future<String?> getToken() async {
    return storage.read(key: 'auth_token');
  }

  Future<AuthUser?> getSavedUser() async {
    final savedUser = await storage.read(key: 'auth_user');

    if (savedUser == null) return null;

    return AuthUser.fromJson(jsonDecode(savedUser));
  }

  Future<void> logout() async {
    await storage.delete(key: 'auth_token');
    await storage.delete(key: 'auth_user');
  }
}