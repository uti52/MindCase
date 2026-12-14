import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:app/core/config/api_config.dart';

final auth = AuthService();

class AuthService extends ChangeNotifier {
  final storage = const FlutterSecureStorage();

  String? token;
  String? current;
  String? userName;
  String? rememberedEmail;

  bool get loggedIn => token != null && current != null;

  String get displayName => userName ?? 'Detektif';

  static bool validEmail(String value) {
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value.trim());
  }

  Map<String, String> headers({bool authenticated = false}) {
    return {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      if (authenticated && token != null) 'Authorization': 'Bearer $token',
    };
  }

  Map<String, String> parseErrors(Map<String, dynamic> data) {
    final result = <String, String>{};

    if (data['errors'] is Map) {
      final errors = data['errors'] as Map;

      errors.forEach((key, value) {
        final field = key == 'password_confirmation'
            ? 'confirm'
            : key.toString();

        result[field] = value is List && value.isNotEmpty
            ? value.first.toString()
            : value.toString();
      });
    }

    if (result.isEmpty) {
      result['general'] = data['message']?.toString() ?? 'Terjadi kesalahan.';
    }

    return result;
  }

  Future<void> saveSession(Map<String, dynamic> data) async {
    final newToken = data['token'] as String;
    final user = data['user'] as Map<String, dynamic>;

    await storage.write(key: 'token', value: newToken);

    token = newToken;
    current = user['email'] as String?;
    userName = user['name'] as String?;

    notifyListeners();
  }

  // REGISTER
  Future<Map<String, String>> register(
    String name,
    String email,
    String password,
    String confirm,
  ) async {
    final errors = <String, String>{};

    if (name.trim().isEmpty) {
      errors['name'] = 'Nama wajib diisi.';
    }

    if (!validEmail(email)) {
      errors['email'] = 'Email tidak valid.';
    }

    if (password.length < 8) {
      errors['password'] = 'Minimal 8 karakter.';
    }

    if (password != confirm) {
      errors['confirm'] = 'Konfirmasi kata sandi tidak sama.';
    }

    if (errors.isNotEmpty) return errors;

    try {
      final response = await http
          .post(
            Uri.parse(ApiConfig.register),
            headers: headers(),
            body: jsonEncode({
              'name': name.trim(),
              'email': email.trim(),
              'password': password,
              'password_confirmation': confirm,
            }),
          )
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 201) {
        await saveSession(data);
        return {};
      }

      return parseErrors(data);
    } catch (_) {
      return {'general': 'Registrasi gagal. Periksa koneksi server.'};
    }
  }

  // LOGIN
  Future<Map<String, String>> login(
    String email,
    String password, {
    bool remember = false,
  }) async {
    if (!validEmail(email)) {
      return {'email': 'Email tidak valid.'};
    }

    if (password.isEmpty) {
      return {'password': 'Kata sandi wajib diisi.'};
    }

    try {
      final response = await http
          .post(
            Uri.parse(ApiConfig.login),
            headers: headers(),
            body: jsonEncode({'email': email.trim(), 'password': password}),
          )
          .timeout(const Duration(seconds: 15));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        await saveSession(data);
        rememberedEmail = remember ? email.trim() : null;
        return {};
      }

      return parseErrors(data);
    } catch (_) {
      return {'general': 'Tidak dapat terhubung ke server.'};
    }
  }

  // RESTORE SESSION
  Future<void> restoreSession() async {
    try {
      token = await storage.read(key: 'token');

      if (token == null) return;

      final response = await http
          .get(
            Uri.parse(ApiConfig.profile),
            headers: headers(authenticated: true),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        current = data['user']['email'];
        userName = data['user']['name'];
      } else if (response.statusCode == 401) {
        await clearSession();
      }
    } catch (_) {
      current = null;
      userName = null;
    }

    notifyListeners();
  }

  // CLEAR SESSION
  Future<void> clearSession() async {
    token = null;
    current = null;
    userName = null;

    await storage.delete(key: 'token');

    notifyListeners();
  }

  // LOGOUT
  Future<void> logout() async {
    try {
      if (token != null) {
        await http
            .post(
              Uri.parse(ApiConfig.logout),
              headers: headers(authenticated: true),
            )
            .timeout(const Duration(seconds: 10));
      }
    } finally {
      await clearSession();
    }
  }
}
