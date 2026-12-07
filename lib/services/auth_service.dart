class AuthService {
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Akun dummy khusus pembelajaran (bukan kredensial asli)
    const String dummyEmail = 'user@example.com';
    const String dummyPassword = 'password123';

    return email.trim() == dummyEmail && password == dummyPassword;
  }
}