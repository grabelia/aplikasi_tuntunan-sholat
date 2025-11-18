import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ======================================================
  /// 🔹 LOGIN DENGAN FACEBOOK
  /// ======================================================
  Future<User?> signInWithFacebook(BuildContext context) async {
    try {
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      if (result.status == LoginStatus.success) {
        final accessToken = result.accessToken;
        if (accessToken == null) throw Exception("Access token null");

        final credential = FacebookAuthProvider.credential(
          accessToken.tokenString,
        );
        final userCredential = await _auth.signInWithCredential(credential);
        final user = userCredential.user;

        if (!context.mounted) return user;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '✅ Login Facebook berhasil: ${user?.displayName ?? ''}',
            ),
          ),
        );

        // ⏩ Arahkan ke halaman Home
        Navigator.pushReplacementNamed(context, '/main');
        return user;
      } else if (result.status == LoginStatus.cancelled) {
        if (!context.mounted) return null;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('🚫 Login Facebook dibatalkan')),
        );
        return null;
      } else {
        if (!context.mounted) return null;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Gagal login: ${result.message}')),
        );
        return null;
      }
    } catch (e) {
      if (!context.mounted) return null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('🔥 Error login Facebook: $e')));
      return null;
    }
  }

  /// ======================================================
  /// 🔹 LOGIN DENGAN GOOGLE
  /// ======================================================
  Future<User?> signInWithGoogle(BuildContext context) async {
    try {
      final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) {
        if (!context.mounted) return null;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('🚫 Login Google dibatalkan')),
        );
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      final user = userCredential.user;

      if (!context.mounted) return user;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ Login Google berhasil: ${user?.displayName ?? ''}'),
        ),
      );

      // ⏩ Arahkan ke halaman Home
      Navigator.pushReplacementNamed(context, '/main');
      return user;
    } catch (e) {
      if (!context.mounted) return null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('🔥 Error login Google: $e')));
      return null;
    }
  }

  /// ======================================================
  /// 🔹 LOGIN DENGAN APPLE
  /// ======================================================
  Future<User?> signInWithApple(BuildContext context) async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );

      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: credential.identityToken,
        accessToken: credential.authorizationCode,
      );

      final userCredential = await _auth.signInWithCredential(oauthCredential);
      final user = userCredential.user;

      if (!context.mounted) return user;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('✅ Login Apple berhasil')));

      // ⏩ Arahkan ke halaman Home
      Navigator.pushReplacementNamed(context, '/main');
      return user;
    } catch (e) {
      if (!context.mounted) return null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('🔥 Error login Apple: $e')));
      return null;
    }
  }

  /// ======================================================
  /// 🔹 LOGOUT
  /// ======================================================
  Future<void> signOut(BuildContext context) async {
    try {
      await _auth.signOut();
      await FacebookAuth.instance.logOut();
      await GoogleSignIn().signOut();

      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('👋 Logout berhasil')));

      // ⏩ Arahkan ke halaman Welcome
      Navigator.pushReplacementNamed(context, '/welcome');
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('❌ Gagal logout: $e')));
    }
  }

  static bool isFacebookReady() => true;
}
