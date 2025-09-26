import 'package:chati/pages/auth/login_page.dart';
import 'package:chati/pages/auth/signup_page.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool showingLogin = true;

  void togglePages() {
    setState(() {
      showingLogin = !showingLogin;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            AnimatedPositioned(
              top: showingLogin ? 0 : -size.height,
              duration: const Duration(
                milliseconds: 400,
              ),
              child: AnimatedOpacity(
                opacity: showingLogin ? 1 : 0,
                duration: const Duration(milliseconds: 100),
                child: SizedBox(
                  width: size.width,
                  height: size.height,
                  child: LoginPage(
                    onGoToSignupPage: togglePages,
                  ),
                ),
              ),
            ),
            AnimatedPositioned(
              left: showingLogin ? -size.width : 0,
              duration: const Duration(
                milliseconds: 400,
              ),
              child: AnimatedOpacity(
                opacity: showingLogin ? 0 : 1,
                duration: const Duration(milliseconds: 100),
                child: SizedBox(
                  width: size.width,
                  height: size.height,
                  child: SignupPage(
                    onGoToSignupPage: togglePages,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
