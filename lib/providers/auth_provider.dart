import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<bool> login(String user, String pass) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _authService
          .login(user, pass)
          .timeout(Duration(seconds: 10)); // 🔥 evita bloqueo infinito

      _isLoading = false;
      notifyListeners();

      if (response == null) return false;

      return response.status.toLowerCase() == "success" ||
          response.status.toLowerCase() == "ok";
    } catch (e) {
      print("Error en login: $e");

      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
