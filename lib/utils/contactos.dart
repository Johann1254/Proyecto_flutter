class Contacto {
  final String nombre;
  final String telefono;

  Contacto({required this.nombre, required this.telefono});
}

class ContactosUtils {
  static List<Contacto> listaDummy = [
    Contacto(nombre: "Juan Pérez", telefono: "555123456"),
    Contacto(nombre: "María Gómez", telefono: "555987654"),
    Contacto(nombre: "Carlos Ruiz", telefono: "555678912"),
  ];
}
