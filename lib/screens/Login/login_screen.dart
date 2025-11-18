import 'package:flutter/material.dart';
import 'package:bacaan_sholat_apps/responsive.dart';
import '../../components/background.dart';
import 'components/login_form.dart';
import 'components/login_screen_top_image.dart';
import '../../../services/auth_services.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isFacebookReady = false;

  @override
  void initState() {
    super.initState();
    _checkFacebookSDKReady();
  }

  void _checkFacebookSDKReady() async {
    // Cek kesiapan Facebook SDK (simulasi 2 detik delay)
    await Future.delayed(const Duration(seconds: 2));
    final ready = AuthService.isFacebookReady();
    setState(() => _isFacebookReady = ready);

    debugPrint(
      ready
          ? "✅ Facebook SDK sudah siap digunakan"
          : "⏳ Facebook SDK belum siap atau tidak tersedia di platform ini",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Background(
      child: SingleChildScrollView(
        child: Responsive(
          mobile: MobileLoginScreen(isFacebookReady: _isFacebookReady),
          desktop: Row(
            children: [
              const Expanded(child: LoginScreenTopImage()),
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: 450,
                    child: LoginForm(isFacebookReady: _isFacebookReady),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MobileLoginScreen extends StatelessWidget {
  final bool isFacebookReady;
  const MobileLoginScreen({Key? key, required this.isFacebookReady})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const LoginScreenTopImage(),
        Row(
          children: [
            const Spacer(),
            Expanded(
              flex: 8,
              child: LoginForm(isFacebookReady: isFacebookReady),
            ),
            const Spacer(),
          ],
        ),
      ],
    );
  }
}
