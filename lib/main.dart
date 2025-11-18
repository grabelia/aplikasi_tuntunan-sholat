import 'package:bacaan_sholat_apps/page/main_page.dart';
import 'package:bacaan_sholat_apps/screens/Signup/signup_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:bacaan_sholat_apps/constants.dart';
import 'package:bacaan_sholat_apps/screens/Welcome/welcome_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 🔹 Inisialisasi Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // 🔹 Inisialisasi Facebook SDK khusus untuk Web/Desktop
  if (kIsWeb) {
    await FacebookAuth.instance.webAndDesktopInitialize(
      appId: "791700413711239", // Ganti dengan App ID milikmu
      cookie: true,
      xfbml: true,
      version: "v17.0",
    );
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bacaan Sholat Apps',
      theme: ThemeData(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            foregroundColor: Colors.white,
            backgroundColor: kPrimaryColor,
            shape: const StadiumBorder(),
            maximumSize: const Size(double.infinity, 56),
            minimumSize: const Size(double.infinity, 56),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: kPrimaryLightColor,
          iconColor: kPrimaryColor,
          prefixIconColor: kPrimaryColor,
          contentPadding: EdgeInsets.symmetric(
            horizontal: defaultPadding,
            vertical: defaultPadding,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(30)),
            borderSide: BorderSide.none,
          ),
        ),
      ),

      // 🔹 Routing otomatis berdasarkan status login Firebase
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          // Jika user sudah login → langsung ke HomeScreen
          if (snapshot.hasData) {
            return const MainPage();
          }

          // Jika belum login → tampilkan WelcomeScreen
          return const WelcomeScreen();
        },
      ),

      // 🔹 Definisi route agar Navigator.pushReplacementNamed('/home') bisa digunakan
      routes: {
        '/main': (context) => const MainPage(),
        '/welcome': (context) => const WelcomeScreen(),
        '/signup': (context) => const SignUpScreen(),
      },
    );
  }
}
