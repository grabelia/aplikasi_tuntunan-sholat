import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../services/auth_services.dart';

class LoginForm extends StatelessWidget {
  final bool isFacebookReady;
  const LoginForm({Key? key, required this.isFacebookReady}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final size = MediaQuery.of(context).size;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // ===== FIELD EMAIL =====
        TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.person, color: Colors.deepPurple),
            hintText: "Your email",
            filled: true,
            fillColor: Colors.deepPurple.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 15),

        // ===== FIELD PASSWORD =====
        TextField(
          obscureText: true,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.lock, color: Colors.deepPurple),
            hintText: "Your password",
            filled: true,
            fillColor: Colors.deepPurple.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 25),

        // ===== BUTTON LOGIN =====
        SizedBox(
          width: size.width,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            onPressed: () {
              // TODO: Tambahkan logika login manual jika diperlukan
            },
            child: const Text("LOGIN", style: TextStyle(fontSize: 16)),
          ),
        ),

        const SizedBox(height: 25),
        const Divider(thickness: 1),
        const SizedBox(height: 10),

        const Text("Or login with", style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 15),

        // ===== ICON LOGIN SOSIAL =====
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // GOOGLE
            IconButton(
              icon: const Icon(FontAwesomeIcons.google, color: Colors.red),
              onPressed: () => authService.signInWithGoogle(context),
            ),
            const SizedBox(width: 20),

            // FACEBOOK
            IconButton(
              icon: const Icon(FontAwesomeIcons.facebook, color: Colors.blue),
              onPressed: isFacebookReady
                  ? () => authService.signInWithFacebook(context)
                  : null,
            ),
            const SizedBox(width: 20),

            // APPLE
            IconButton(
              icon: const Icon(FontAwesomeIcons.apple, color: Colors.black),
              onPressed: () => authService.signInWithApple(context),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // ===== SIGNUP LINK =====
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Don’t have an Account ? "),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/signup'),
              child: const Text(
                "Sign Up",
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
