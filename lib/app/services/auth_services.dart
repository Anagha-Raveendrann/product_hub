import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:product_hub/app/services/api_services.dart';
import '../models/user_model.dart';


class AuthService {
  final ApiService _apiService = ApiService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<bool> login(String email, String password) async {
    final response = await _apiService.post('/auth/login', {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['data']['accessToken'];
      await _storage.write(key: 'accessToken', value: token);
      return true;
    }
    return false;
  }

  Future<bool> register(String name, String email, String password, String role) async {
    final response = await _apiService.post('/auth/register', {
      'name': name,
      'email': email,
      'password': password,
      'role': role,
    });

    return response.statusCode == 201;
  }

  Future<User?> getCurrentUser() async {
    final response = await _apiService.get('/auth/me');
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return User.fromJson(data['data']);
    }
    return null;
  }

  Future<void> logout() async {
    await _storage.delete(key: 'accessToken');
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'accessToken');
  }
}