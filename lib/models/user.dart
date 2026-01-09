/// Model untuk User/Account
class User {
  final String id;
  final String username;
  final String email;
  final String? password; // nullable karena untuk display tidak perlu password
  
  User({
    required this.id,
    required this.username,
    required this.email,
    this.password,
  });
  
  // Factory untuk membuat User dari JSON (jika ada API)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      password: json['password'],
    );
  }
  
  // Convert User ke JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'email': email,
      'password': password,
    };
  }
}
