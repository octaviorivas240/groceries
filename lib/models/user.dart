/// Modelo de datos para el usuario
/// Se usa para login, registro y perfil
class User {
  // ID único del usuario (puede ser UUID o email)
  final String id;

  // Correo electrónico
  final String email;

  // Nombre del usuario
  final String name;

  // Apellido del usuario
  final String lastname;

  // URL de la foto de perfil (opcional)
  final String? photoUrl;

  // Constructor principal
  User({
    required this.id,
    required this.email,
    required this.name,
    required this.lastname,
    this.photoUrl,
  });

  // Constructor desde un Map (útil para SharedPreferences o Firebase)
  factory User.fromMap(Map<String, dynamic> map, String id) {
    return User(
      id: id,
      email: map['email'] as String? ?? '',
      name: map['name'] as String? ?? '',
      lastname: map['lastname'] as String? ?? '',
      photoUrl: map['photoUrl'] as String?,
    );
  }

  // Convertir el objeto a Map (para guardar en SharedPreferences o base de datos)
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'lastname': lastname,
      'photoUrl': photoUrl,
    };
  }

  // Copiar el usuario con nuevos valores (útil para actualizar datos)
  User copyWith({
    String? id,
    String? email,
    String? name,
    String? lastname,
    String? photoUrl,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      lastname: lastname ?? this.lastname,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  // Para imprimir en consola (debug)
  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name, lastname: $lastname, photoUrl: $photoUrl)';
  }

  // Comparar usuarios
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.email == email &&
        other.name == name &&
        other.lastname == lastname &&
        other.photoUrl == photoUrl;
  }

  @override
  int get hashCode {
    return Object.hash(id, email, name, lastname, photoUrl);
  }
}
