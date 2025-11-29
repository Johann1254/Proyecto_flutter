import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/proveedor_provider.dart';
import '../models/proveedor.dart';
import '../pages/contactos_page.dart';
import '../services/notification_service.dart';

class AgregarProveedorPage extends StatefulWidget {
  const AgregarProveedorPage({super.key});

  @override
  _AgregarProveedorPageState createState() => _AgregarProveedorPageState();
}

class _AgregarProveedorPageState extends State<AgregarProveedorPage> {
  final nombreCtrl = TextEditingController();
  final telefonoCtrl = TextEditingController();
  final direccionCtrl = TextEditingController();
  final nitCtrl = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade100,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final proveedorProvider = Provider.of<ProveedorProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Agregar Proveedor"), elevation: 1),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// TÍTULO
                  const Text(
                    "Datos del Proveedor",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 20),

                  /// NOMBRE
                  TextFormField(
                    controller: nombreCtrl,
                    decoration: _input("Nombre", Icons.person),
                    validator: (v) =>
                        v == null || v.isEmpty ? "Campo requerido" : null,
                  ),
                  const SizedBox(height: 16),

                  /// TELÉFONO
                  TextFormField(
                    controller: telefonoCtrl,
                    decoration: _input("Teléfono", Icons.phone),
                    keyboardType: TextInputType.phone,
                    validator: (v) =>
                        v == null || v.length < 7 ? "Teléfono inválido" : null,
                  ),
                  const SizedBox(height: 16),

                  /// NIT
                  TextFormField(
                    controller: nitCtrl,
                    decoration: _input("NIT", Icons.badge),
                    validator: (v) =>
                        v == null || v.isEmpty ? "NIT requerido" : null,
                  ),
                  const SizedBox(height: 16),

                  /// DIRECCIÓN
                  TextFormField(
                    controller: direccionCtrl,
                    decoration: _input("Dirección", Icons.location_on),
                  ),
                  const SizedBox(height: 25),

                  /// BOTÓN DE IMPORTAR CONTACTOS
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.contacts),
                      label: const Text("Importar desde contactos"),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () async {
                        final data = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ContactosPage()),
                        );

                        if (data != null) {
                          setState(() {
                            nombreCtrl.text = data['nombre'] ?? '';
                            telefonoCtrl.text = data['telefono'] ?? '';
                          });
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// BOTÓN GUARDAR
                  proveedorProvider.isSaving
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.save),
                            label: const Text("Guardar Proveedor"),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () async {
                              if (!_formKey.currentState!.validate()) return;

                              final proveedor = Proveedor(
                                nombre: nombreCtrl.text,
                                telefono: telefonoCtrl.text,
                                nit: nitCtrl.text,
                                direccion: direccionCtrl.text,
                              );

                              final ok = await proveedorProvider
                                  .agregarProveedor(proveedor);

                              if (ok) {
                                await NotificationService.showProveedorNotification(
                                  nombreCtrl.text,
                                );

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Proveedor guardado exitosamente",
                                    ),
                                  ),
                                );

                                Navigator.pop(context);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Error al guardar proveedor"),
                                  ),
                                );
                              }
                            },
                          ),
                        ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
