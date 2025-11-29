class Proveedor {
  final String nombre;
  final String telefono;
  final String nit;
  final String? direccion;

  Proveedor({
    required this.nombre,
    required this.telefono,
    required this.nit,
    this.direccion,
  });

  factory Proveedor.fromJson(Map<String, dynamic> json) => Proveedor(
    nombre: json['nombre'],
    telefono: json['telefono'],
    nit: json['nit'],
    direccion: json['direccion'],
  );

  Map<String, dynamic> toJson() => {
    'nombre': nombre,
    'telefono': telefono,
    'nit': nit,
    'direccion': direccion,
  };
}
