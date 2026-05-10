class AuthService {
  static const String validEmail = 'user@example.com';
  static const String validPassword = 'password123';

  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Simple validation
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password are required');
    }

    if (!email.contains('@') || !email.contains('.')) {
      throw Exception('Please enter a valid email');
    }

    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    if (email == validEmail && password == validPassword) {
      return true;
    } else {
      throw Exception('Invalid email or password');
    }
  }

  void logout() {
    // Clear any session data if needed
  }
}
