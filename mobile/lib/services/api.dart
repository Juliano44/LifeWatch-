// Camada de comunicação com o backend (Node + Express).
// Todas as chamadas à API passam por aqui — as telas nunca usam http direto.

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:saude_mobile/config.dart';
import 'package:saude_mobile/services/mock_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _tokenKey = 'saude.token';

class ApiError implements Exception {
  ApiError(this.message, this.status);

  final String message;
  final int status;

  @override
  String toString() => message;
}

class Api {
  Api._();

  // ---------- Token (armazenamento local) ----------
  static Future<String?> getStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> storeToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  // ---------- Requisição base ----------
  static Future<Map<String, dynamic>> _request(
    String path, {
    String method = 'GET',
    Map<String, dynamic>? body,
    String? token,
  }) async {
    final authToken = token ?? await getStoredToken();
    final headers = <String, String>{
      'Content-Type': 'application/json',
      if (authToken != null && authToken.isNotEmpty)
        'Authorization': 'Bearer $authToken',
    };
    final uri = Uri.parse('$kApiUrl$path');

    http.Response response;
    try {
      if (method == 'POST') {
        response = await http
            .post(uri, headers: headers, body: jsonEncode(body ?? {}))
            .timeout(const Duration(seconds: 15));
      } else {
        response = await http
            .get(uri, headers: headers)
            .timeout(const Duration(seconds: 15));
      }
    } catch (_) {
      throw ApiError(
        'Não foi possível conectar ao servidor. Verifique se o backend está rodando e se o endereço da API está certo.',
        0,
      );
    }

    dynamic data;
    try {
      data = jsonDecode(utf8.decode(response.bodyBytes));
    } catch (_) {
      // resposta sem corpo JSON
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      String? firstValidationError;
      if (data is Map &&
          data['errors'] is List &&
          (data['errors'] as List).isNotEmpty) {
        final first = (data['errors'] as List).first;
        if (first is Map && first['msg'] != null)
          firstValidationError = first['msg'].toString();
      }
      final message =
          firstValidationError ??
          (data is Map && data['message'] != null
              ? data['message'].toString()
              : null) ??
          'Erro inesperado ao falar com o servidor.';
      throw ApiError(message, response.statusCode);
    }

    return data is Map ? Map<String, dynamic>.from(data) : <String, dynamic>{};
  }

  // ---------- Autenticação ----------
  // Com MOCK_API=true as respostas vêm de mock_data.dart (sem backend).
  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    if (kMockApi) return mockAuthResponse(email: email);
    return _request(
      '/auth/login',
      method: 'POST',
      body: {'email': email, 'password': password},
    );
  }

  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    if (kMockApi) return mockAuthResponse(name: name, email: email);
    return _request(
      '/auth/register',
      method: 'POST',
      body: {'name': name, 'email': email, 'password': password},
    );
  }

  static Future<Map<String, dynamic>> fetchMe(String token) async {
    if (kMockApi) return {'user': mockUser()};
    return _request('/auth/me', token: token);
  }

  // ---------- Dados de saúde ----------
  static Future<Map<String, dynamic>> fetchSummary() async {
    if (kMockApi) return mockSummary();
    return _request('/health/summary');
  }

  static Future<Map<String, dynamic>> fetchTrends([int days = 7]) async {
    if (kMockApi) return mockTrends();
    return _request('/health/trends?days=$days');
  }
}
