import '../models/user.dart';

/// Authentication Service - handle login, signup, logout
/// Menggunakan dummy data karena tidak ada backend nyata
class AuthService {
  // Dummy user database
  final List<User> _users = [
    User(
      id: '1',
      username: 'testuser',
      email: 'test@example.com',
      password: 'password123',
    ),
  ];
  
  User? _currentUser;
  
  User? get currentUser => _currentUser;
  
  /// Login method
  Future<User?> login(String username, String password) async {
    // Simulasi network delay
    await Future.delayed(const Duration(seconds: 1));
    
    try {
      final user = _users.firstWhere(
        (u) => u.username == username && u.password == password,
      );
      _currentUser = user;
      return user;
    } catch (e) {
      return null; // User not found atau password salah
    }
  }
  
  /// Sign up method
  Future<User?> signUp(String email, String username, String password) async {
    // Simulasi network delay
    await Future.delayed(const Duration(seconds: 1));
    
    // Check apakah username sudah ada
    final exists = _users.any((u) => u.username == username || u.email == email);
    
    if (exists) {
      return null; // User sudah ada
    }
    
    // Buat user baru
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      username: username,
      email: email,
      password: password,
    );
    
    _users.add(newUser);
    _currentUser = newUser;
    return newUser;
  }
  
  /// Logout method
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _currentUser = null;
  }
  
  /// Check if user is logged in
  bool isLoggedIn() {
    return _currentUser != null;
  }
}
