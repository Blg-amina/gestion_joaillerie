// lib/models/user.dart
class User {
  final String id;
  final String username;
  final String password; // NOTE: store hashed in production
  final String role; // 'admin' or 'employee'

  User({
    required this.id,
    required this.username,
    required this.password,
    required this.role,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'password': password,
        'role': role,
      };

  factory User.fromMap(Map<String, dynamic> m) => User(
        id: m['id'] as String,
        username: m['username'] as String,
        password: m['password'] as String,
        role: m['role'] as String,
      );
}
