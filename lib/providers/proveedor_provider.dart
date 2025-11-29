import 'package:flutter/material.dart';
import '../services/proveedor_service.dart';
import '../models/proveedor.dart';

class ProveedorProvider extends ChangeNotifier {
  final ProveedorService _proveedorService = ProveedorService();

  bool _isSaving = false;
  bool get isSaving => _isSaving;

  String? _mensaje;
  String? get mensaje => _mensaje;

  Future<bool> agregarProveedor(Proveedor proveedor) async {
    _isSaving = true;
    _mensaje = null;
    notifyListeners();

    try {
      final ok = await _proveedorService.agregarProveedor(proveedor);

      if (ok) {
        _mensaje = "Proveedor registrado correctamente";
      } else {
        _mensaje = "No se pudo registrar el proveedor";
      }

      _isSaving = false;
      notifyListeners();

      return ok;
    } catch (e) {
      _isSaving = false;
      _mensaje = "Error al conectar con el servidor";
      notifyListeners();
      return false;
    }
  }
}
