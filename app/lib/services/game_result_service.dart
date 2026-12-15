import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../core/config/api_config.dart';
import 'auth_service.dart';

class GameResultService {
  static Map<String, String> get headers => {
        ...auth.headers(authenticated: true),
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

  static dynamic decodeResponse(
    http.Response response,
  ) {
    debugPrint('API STATUS: ${response.statusCode}');

    if (response.statusCode == 401) {
      throw Exception(
        'Sesi login berakhir. Silakan login kembali.',
      );
    }

    if (response.statusCode != 200 &&
        response.statusCode != 201) {
      throw Exception(
        'API Error: ${response.statusCode}',
      );
    }

    final decoded = jsonDecode(response.body);

    if (decoded is Map && decoded.containsKey('data')) {
      return decoded['data'];
    }

    return decoded;
  }

  // Menyimpan hasil investigasi
  static Future<Map<String, dynamic>> saveResult(
    Map<String, dynamic> payload,
  ) async {
    final response = await http
        .post(
          Uri.parse(ApiConfig.gameResults),
          headers: headers,
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 15));

    final data = decodeResponse(response);

    if (data is! Map) {
      throw Exception(
        'Respons penyimpanan hasil tidak valid.',
      );
    }

    return Map<String, dynamic>.from(data);
  }

  // Mengambil riwayat investigasi
  static Future<List<Map<String, dynamic>>>
      getHistory() async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.gameResults),
          headers: headers,
        )
        .timeout(const Duration(seconds: 15));

    final data = decodeResponse(response);

    if (data is! List) {
      throw Exception(
        'Format riwayat investigasi tidak valid.',
      );
    }

    return data
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
  }

  // Mengambil statistik investigasi
  static Future<Map<String, dynamic>>
      getStatistics() async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.statistics),
          headers: headers,
        )
        .timeout(const Duration(seconds: 15));

    final data = decodeResponse(response);

    if (data is! Map) {
      throw Exception(
        'Format statistik investigasi tidak valid.',
      );
    }

    return Map<String, dynamic>.from(data);
  }

  // Mengambil detail investigasi
  static Future<Map<String, dynamic>>
      getResultDetail(int id) async {
    final response = await http
        .get(
          Uri.parse(ApiConfig.gameResultDetail(id)),
          headers: headers,
        )
        .timeout(const Duration(seconds: 15));

    final data = decodeResponse(response);

    if (data is! Map) {
      throw Exception(
        'Format detail investigasi tidak valid.',
      );
    }

    return Map<String, dynamic>.from(data);
  }
}