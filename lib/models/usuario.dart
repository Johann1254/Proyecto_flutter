// models/usuario.dart
class Usuario {
  final String username;
  final String? email;

  Usuario({required this.username, this.email});

  factory Usuario.fromJson(Map<String, dynamic> json) =>
      Usuario(username: json['username'], email: json['email']);

  Map<String, dynamic> toJson() => {'username': username, 'email': email};
}
