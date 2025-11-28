import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  FirebaseAuth get _auth => FirebaseAuth.instance;

  Future<User?> loginWithEmail(String email) async {
    try {
      // For now: Just create an anonymous login mapped to email manually
      UserCredential cred = await _auth.signInAnonymously();
      return cred.user;
    } catch (e) {
      print("Login failed: $e");
      return null;
    }
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
