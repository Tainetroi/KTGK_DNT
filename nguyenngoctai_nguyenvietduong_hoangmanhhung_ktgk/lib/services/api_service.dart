import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';
import '../models/models.dart';

class ApiService {
  static Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<Map<String, String>> _authHeaders() async {
    final token = await _getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, dynamic>> register(
    String fullName,
    String email,
    String password,
  ) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'fullName': fullName,
        'email': email,
        'password': password,
      }),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/forgot-password'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> resetPassword(
    String token,
    String newPassword,
  ) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/reset-password'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'token': token, 'newPassword': newPassword}),
    );
    return jsonDecode(res.body);
  }

  static Future<List<CuisineModel>> getCuisines() async {
    final res = await http.get(Uri.parse('$baseUrl/cuisines'));
    final List data = jsonDecode(res.body);
    return data.map((e) => CuisineModel.fromJson(e)).toList();
  }

  static Future<List<FoodModel>> getFoodsByCuisine(String cuisineId) async {
    final res = await http.get(Uri.parse('$baseUrl/foods/cuisine/$cuisineId'));
    final List data = jsonDecode(res.body);
    return data.map((e) => FoodModel.fromJson(e)).toList();
  }

  static Future<Map<String, dynamic>> checkout(List<CartItem> items) async {
    final headers = await _authHeaders();
    final body = items
        .map((e) => {'foodId': e.food.id, 'quantity': e.quantity})
        .toList();
    final res = await http.post(
      Uri.parse('$baseUrl/orders/checkout'),
      headers: headers,
      body: jsonEncode({'items': body}),
    );
    return jsonDecode(res.body);
  }
}
