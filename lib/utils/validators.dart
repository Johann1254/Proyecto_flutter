class Validators {
  static String? requerido(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Este campo es obligatorio';
    }
    return null;
  }

  static String? telefono(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese un teléfono';
    }

    final regExp = RegExp(r'^\+?[0-9 ]{7,15}$');
    if (!regExp.hasMatch(value)) {
      return 'Teléfono inválido';
    }

    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingrese un email';
    }

    final regExp = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
    if (!regExp.hasMatch(value)) {
      return 'Email inválido';
    }

    return null;
  }
}
