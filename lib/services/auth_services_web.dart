import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // 🔹 LOGIN DENGAN GOOGLE (WEB)
  Future<void> signInWithGoogle(BuildContext context) async {
    try {
      final googleProvider = GoogleAuthProvider();
      final userCredential = await _auth.signInWithPopup(googleProvider);
      final user = userCredential.user;

      if (!context.mounted || user == null) return;

      // 🔸 Navigasi ke halaman home
      Navigator.pushReplacementNamed(context, '/home');

      // 🔸 Notifikasi sukses
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✅ Login Google berhasil: ${user.displayName ?? "User"}',
          ),
        ),
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('🔥 Error login Google (Web): $e')),
        );
      }
    }
  }

  // 🔹 LOGIN DENGAN FACEBOOK (WEB)
  Future<void> signInWithFacebook(BuildContext context) async {
    try {
      final facebookProvider = FacebookAuthProvider();
      final userCredential = await _auth.signInWithPopup(facebookProvider);
      final user = userCredential.user;

      if (!context.mounted || user == null) return;

      Navigator.pushReplacementNamed(context, '/home');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✅ Login Facebook berhasil: ${user.displayName ?? "User"}',
          ),
        ),
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('🔥 Error login Facebook (Web): $e')),
        );
      }
    }
  }

  // 🔹 LOGOUT (WEB)
  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
      if (!context.mounted) return;

      Navigator.pushReplacementNamed(context, '/welcome');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('👋 Logout berhasil (Web)')));
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('❌ Gagal logout (Web): $e')));
      }
    }
  }

  static bool isFacebookReady() => true;
}
