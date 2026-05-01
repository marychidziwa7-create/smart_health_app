import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/claim.dart';
import '../services/api_service.dart';

class ClaimsProvider with ChangeNotifier {
  List<Claim> _claims = [];
  bool _isLoading = false;
  String? _error;
  final ApiService _apiService = ApiService();

  List<Claim> get claims => _claims;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchClaims() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.get('/claims');
      final data = jsonDecode(response.body);

      if (data['success']) {
        _claims = (data['data'] as List)
            .map((claimJson) => Claim.fromJson(claimJson))
            .toList();
      } else {
        _error = data['message'] ?? 'Failed to fetch claims';
      }
    } catch (e) {
      _error = 'An error occurred while fetching claims: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> submitClaim(Map<String, dynamic> claimData) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.post('/claims', claimData);
      final data = jsonDecode(response.body);

      if (data['success']) {
        final newClaim = Claim.fromJson(data['data']);
        _claims.insert(0, newClaim);
      } else {
        _error = data['message'] ?? 'Failed to submit claim';
      }
    } catch (e) {
      _error = 'An error occurred while submitting claim: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
