import 'package:chati/utils/build_context_ext.dart';
import 'package:flutter/material.dart';

class AuthField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final IconData icon;
  final bool isObscured;
  final String? Function(String?)? validator;

  const AuthField({
    super.key,
    this.controller,
    required this.hint,
    required this.icon,
    this.isObscured = false,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(25),
        ),
        filled: true,
        fillColor: context.colorScheme.surfaceContainer,
      ),
      validator: validator,
      obscureText: isObscured,
    );
  }
}
