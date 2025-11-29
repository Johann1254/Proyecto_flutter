import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/app_config.dart';
import '../models/proveedor.dart';

class ProveedorService {
  final String baseUrl = AppConfig.baseUrl;

  Future<bool> agregarProveedor(Proveedor proveedor) async {
    final url = Uri.parse("$baseUrl/proveedores");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(proveedor.toJson()),
    );

    return res.statusCode == 201;
  }
}
