import 'package:google_sign_in/google_sign_in.dart';

class User {
  final String id;
  final String name;
  final String email;
  final String token;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.token,
  });
}

class ApiService {
  static const String baseUrl = 'https://your-api.com/api';
  
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  static Future<User?> login(String email, String password) async {
    try {
      // Untuk demo, gunakan data dummy
      await Future.delayed(const Duration(seconds: 1));
      
      // Validasi sederhana untuk demo
      if (email.isNotEmpty && password.length >= 6) {
        return User(
          id: '1',
          name: email.split('@')[0],
          email: email,
          token: 'dummy_token_123',
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  
  static Future<User?> register(String name, String email, String password) async {
    try {
      // Untuk demo, gunakan data dummy
      await Future.delayed(const Duration(seconds: 1));
      
      if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
        return User(
          id: '1',
          name: name,
          email: email,
          token: 'dummy_token_123',
        );
      }
      return null;
    } catch (e) {
      return null;
    }
  }
  
  static Future<User?> loginWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) return null;
      
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      
      return User(
        id: '1',
        name: googleUser.displayName ?? googleUser.email,
        email: googleUser.email,
        token: googleAuth.accessToken ?? '',
      );
    } catch (e) {
      return null;
    }
  }
  
  static Future<void> logout() async {
    await _googleSignIn.signOut();
  }
}