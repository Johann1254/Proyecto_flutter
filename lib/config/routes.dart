import 'package:flutter/material.dart';
import '../pages/login_page.dart';
import '../pages/menu_page.dart';
import '../pages/agregar_proveedor_page.dart';
import '../pages/contactos_page.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => LoginPage(),
    '/menu': (context) => MenuPage(),
    '/agregarProveedor': (context) => const AgregarProveedorPage(),
    '/contactos': (context) => ContactosPage(),
  };
}
