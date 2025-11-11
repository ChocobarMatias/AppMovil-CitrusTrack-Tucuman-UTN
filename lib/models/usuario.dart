/// Modelo de Usuario
class Usuario {
  final String id;
  final String nombre;
  final String email;
  final String rol; // 'recolector', 'supervisor', 'admin'
  final String? token;

  Usuario({
    required this.id,
    required this.nombre,
    required this.email,
    required this.rol,
    this.token,
  });

  // Crear usuario desde JSON
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] ?? json['_id'] ?? '',
      nombre: json['nombre'] ?? '',
      email: json['email'] ?? '',
      rol: json['rol'] ?? 'recolector',
      token: json['token'],
    );
  }

  // Convertir usuario a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'rol': rol,
      'token': token,
    };
  }

  // Copiar usuario con cambios
  Usuario copyWith({
    String? id,
    String? nombre,
    String? email,
    String? rol,
    String? token,
  }) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      rol: rol ?? this.rol,
      token: token ?? this.token,
    );
  }
}
