import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Use a relative path for web deployment on the same domain, but keep localhost for local dev
  static String get baseUrl {
    const isWeb = bool.fromEnvironment('dart.library.js_util');
    if (isWeb) {
      // In web, check if we are on localhost
      final uri = Uri.base;
      if (uri.host == 'localhost' || uri.host == '127.0.0.1') {
        return 'http://localhost:8888/api/v1';
      }
      return '/api/v1';
    }
    return 'http://localhost:8888/api/v1';
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('accessToken');
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('accessToken', token);
  }

  Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('accessToken');
  }

  Future<http.Response> get(String endpoint) async {
    final token = await getToken();
    final url = baseUrl;
    return http.get(
      Uri.parse('$url$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
    );
  }

  Future<http.Response> post(String endpoint, Map<String, dynamic> data) async {
    final token = await getToken();
    final url = baseUrl;
    return http.post(
      Uri.parse('$url$endpoint'),
      headers: {
        'Content-Type': 'application/json',
        if (token != null) 'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );
  }
}
