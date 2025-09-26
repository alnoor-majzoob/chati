import 'package:chati/pages/conversations_page.dart';
import 'package:chati/utils/build_context_ext.dart';
import 'package:chati/utils/email_validator.dart';
import 'package:chati/widgets/auth_button.dart';
import 'package:chati/widgets/auth_field.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onGoToSignupPage;

  const LoginPage({
    super.key,
    required this.onGoToSignupPage,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome back you have been missed',
              style: context.textTheme.displayMedium?.copyWith(
                letterSpacing: 0.25,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(
              height: 35,
            ),
            AuthField(
              controller: emailController,
              hint: 'Email',
              icon: Icons.email_rounded,
              validator: (v) {
                if (v == null) {
                  return 'This field is required';
                }

                if (v.isEmpty) {
                  return 'This fild is empty';
                }

                if (!isValidEmail(v)) {
                  return 'This is not valid email address';
                }

                return null;
              },
            ),
            const SizedBox(
              height: 15,
            ),
            AuthField(
              controller: passwordController,
              hint: 'Password',
              icon: Icons.password,
              validator: (v) {
                if (v == null) {
                  return 'This field is required';
                }

                if (v.isEmpty) {
                  return 'This fild is empty';
                }

                if (v.length < 6) {
                  return 'The password length must be at least 6 lenght';
                }

                return null;
              },
            ),
            const SizedBox(
              height: 35,
            ),
            AuthButton(
              text: 'Login',
              isLoading: false,
              onClick: () => context.goTo(const ConversationsPage()),
            ),
            const SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Have\'t an account yet?',
                ),
                TextButton(
                  onPressed: widget.onGoToSignupPage,
                  child: const Text(
                    'Signup',
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
