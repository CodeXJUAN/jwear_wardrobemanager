/// Modelo para representar un usuario de la aplicación.
class User {
  final String id;
  final String email;
  final String password; // NOTA: En una app real, esto debería ser un hash.

 /// Constructor para crear una nueva instancia de [User].
  User({required this.id, required this.email, required this.password});

 /// Convierte la instancia de [User] a un mapa de tipo [String, dynamic].
  /// Util para serializar el objeto a JSON.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
    };
  }

 /// Crea una instancia de [User] a partir de un mapa.
  /// Util para deserializar el objeto desde JSON.
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      password: map['password'] ?? '',
    );
  }
}