import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/models.dart';
import '../services/api_service.dart';

class AppState extends ChangeNotifier {
  UserModel? _userLogin;
  UserModel? get userLogin => _userLogin;
  bool get isLoggedIn => _userLogin != null;

  List<CuisineModel> _cuisines = [];
  List<CuisineModel> get cuisines => _cuisines;

  List<FoodModel> _foods = [];
  List<FoodModel> get foods => _foods;

  final List<CartItem> _cart = [];
  List<CartItem> get cart => _cart;

  int get cartCount => _cart.fold(0, (sum, e) => sum + e.quantity);
  double get itemsTotal => _cart.fold(0, (sum, e) => sum + e.subtotal);
  double get discount => double.parse((itemsTotal * 0.017).toStringAsFixed(2));
  double get tax => double.parse((itemsTotal * 0.08).toStringAsFixed(2));
  double get deliveryCharges => 30;
  double get totalPay => double.parse(
    (itemsTotal - discount + tax + deliveryCharges).toStringAsFixed(2),
  );

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      _userLogin = UserModel.fromJson(jsonDecode(userJson));
      notifyListeners();
    }
    await loadCuisines();
  }

  Future<String?> login(String email, String password) async {
    final res = await ApiService.login(email, password);
    if (res['token'] != null) {
      _userLogin = UserModel.fromJson(res['user']);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', res['token']);
      await prefs.setString('user', jsonEncode(res['user']));
      notifyListeners();
      return null;
    }
    return res['message'] ?? 'Login failed';
  }

  Future<String?> register(
    String fullName,
    String email,
    String password,
  ) async {
    final res = await ApiService.register(fullName, email, password);
    if (res['token'] != null) {
      _userLogin = UserModel.fromJson(res['user']);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', res['token']);
      await prefs.setString('user', jsonEncode(res['user']));
      notifyListeners();
      return null;
    }
    return res['message'] ?? 'Registration failed';
  }

  Future<void> logout() async {
    _userLogin = null;
    _cart.clear();
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('user');
    notifyListeners();
  }

  Future<void> loadCuisines() async {
    try {
      _cuisines = await ApiService.getCuisines();
      notifyListeners();
    } catch (_) {}
  }

  Future<void> loadFoodsByCuisine(String cuisineId) async {
    try {
      _foods = await ApiService.getFoodsByCuisine(cuisineId);
      notifyListeners();
    } catch (_) {}
  }

  void addToCart(FoodModel food) {
    final idx = _cart.indexWhere((e) => e.food.id == food.id);
    if (idx >= 0) {
      _cart[idx].quantity++;
    } else {
      _cart.add(CartItem(food: food));
    }
    notifyListeners();
  }

  void increaseQty(String foodId) {
    final idx = _cart.indexWhere((e) => e.food.id == foodId);
    if (idx >= 0) {
      _cart[idx].quantity++;
      notifyListeners();
    }
  }

  void decreaseQty(String foodId) {
    final idx = _cart.indexWhere((e) => e.food.id == foodId);
    if (idx >= 0) {
      if (_cart[idx].quantity > 1) {
        _cart[idx].quantity--;
      } else {
        _cart.removeAt(idx);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  Future<Map<String, dynamic>> checkout() async {
    return await ApiService.checkout(_cart);
  }
}
