import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/login_response.dart';

class AuthService {
  final String baseUrl = AppConfig.baseUrl;

  Future<LoginResponse?> login(String username, String password) async {
    final url = Uri.parse("$baseUrl/auth/login");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return LoginResponse.fromJson(data);
    } else {
      print("Error login: ${res.statusCode} - ${res.body}");
    }

    return null;
  }
}
