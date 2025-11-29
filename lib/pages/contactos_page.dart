import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';

class ContactosPage extends StatefulWidget {
  const ContactosPage({super.key});

  @override
  _ContactosPageState createState() => _ContactosPageState();
}

class _ContactosPageState extends State<ContactosPage> {
  List<Contact> _contacts = [];
  List<Contact> _filtered = [];
  bool _loading = false;
  String errorMsg = "";
  final searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (Platform.isWindows) {
      setState(() => errorMsg = "Solo funciona en Android o iOS");
    } else {
      _loadContacts();
    }

    searchCtrl.addListener(_filterSearch);
  }

  void _filterSearch() {
    final text = searchCtrl.text.toLowerCase();
    setState(() {
      _filtered = _contacts.where((c) {
        return c.displayName.toLowerCase().contains(text) ||
            (c.phones.isNotEmpty &&
                c.phones.first.number.toLowerCase().contains(text));
      }).toList();
    });
  }

  Future<void> _loadContacts() async {
    setState(() => _loading = true);

    bool granted = await FlutterContacts.requestPermission();
    if (!granted) {
      setState(() {
        errorMsg = "❌ Permiso de contactos denegado";
        _loading = false;
      });
      return;
    }

    final contacts = await FlutterContacts.getContacts(
      withProperties: true,
      withPhoto: false,
    );

    setState(() {
      _contacts = contacts;
      _filtered = contacts;
      _loading = false;
    });
  }

  Widget _buildContactCard(Contact c) {
    final name = c.displayName;
    final phone = c.phones.isNotEmpty ? c.phones.first.number : "";

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Text(
            name.isNotEmpty ? name[0].toUpperCase() : "?",
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.blue,
            ),
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(phone, style: const TextStyle(fontSize: 14)),
        onTap: () {
          Navigator.pop(context, {'nombre': name, 'telefono': phone});
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contactos"), elevation: 1),
      body: Column(
        children: [
          /// 🔍 BUSCADOR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchCtrl,
              decoration: InputDecoration(
                hintText: "Buscar contacto...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade200,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                /// ❌ ERROR
                : errorMsg.isNotEmpty
                ? Center(
                    child: Text(
                      errorMsg,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                /// 🚫 SIN CONTACTOS
                : _filtered.isEmpty
                ? const Center(
                    child: Text(
                      "No hay contactos disponibles",
                      style: TextStyle(fontSize: 16),
                    ),
                  )
                /// 👍 LISTA DE CONTACTOS
                : ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (_, i) => _buildContactCard(_filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }
}
