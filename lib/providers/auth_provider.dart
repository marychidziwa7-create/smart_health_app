import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;
  final ApiService _apiService = ApiService();

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.post('/auth/login', {
        'email': email,
        'password': password,
      });

      final data = jsonDecode(response.body);

      if (data['success']) {
        final userData = data['data']['user'];
        final token = data['data']['accessToken'];

        _user = User.fromJson(userData);
        await _apiService.saveToken(token);
      } else {
        _error = data['message'] ?? 'Login failed';
      }
    } catch (e) {
      _error = 'An error occurred during login: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(
    String fullName,
    String email,
    String password, {
    String? phone,
    String? idNumber,
    String? medicalAidNumber,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.post('/auth/register', {
        'fullName': fullName,
        'email': email,
        'password': password,
        'phone': phone,
        'idNumber': idNumber,
        'medicalAidNumber': medicalAidNumber,
      });

      final data = jsonDecode(response.body);

      if (data['success']) {
        final userData = data['data']['user'];
        final token = data['data']['accessToken'];

        _user = User.fromJson(userData);
        await _apiService.saveToken(token);
      } else {
        _error = data['message'] ?? 'Registration failed';
      }
    } catch (e) {
      _error = 'An error occurred during registration: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUser() async {
    final token = await _apiService.getToken();
    if (token == null) return;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await _apiService.get('/auth/me');
      final data = jsonDecode(response.body);

      if (data['success']) {
        _user = User.fromJson(data['data']);
      } else {
        await logout();
      }
    } catch (e) {
      _error = 'Failed to load user: $e';
      await logout();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    await _apiService.clearToken();
    notifyListeners();
  }
}
