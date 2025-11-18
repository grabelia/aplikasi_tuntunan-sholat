import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  Future<UserCredential?> signInWithGoogle(BuildContext context) async {
    debugPrint('Stub: Google Sign-In tidak tersedia');
    return null;
  }

  Future<UserCredential?> signInWithFacebook(BuildContext context) async {
    debugPrint('Stub: Facebook Sign-In tidak tersedia');
    return null;
  }

  Future<UserCredential?> signInWithApple(BuildContext context) async {
    debugPrint('Stub: Apple Sign-In tidak tersedia');
    return null;
  }

  Future<void> signOut(BuildContext context) async {
    debugPrint('Stub: Sign-Out dipanggil (tidak ada aksi)');
  }

  User? get currentUser => null;
}
