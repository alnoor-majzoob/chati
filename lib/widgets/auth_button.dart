import 'package:chati/utils/build_context_ext.dart';
import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final bool isLoading;
  final VoidCallback onClick;

  const AuthButton({
    super.key,
    required this.text,
    required this.isLoading,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onClick,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
        ),
        backgroundColor: context.colorScheme.primaryContainer,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
          ),
          if (isLoading)
            Row(
              children: [
                const SizedBox(
                  width: 15,
                ),
                CircularProgressIndicator.adaptive(
                  strokeWidth: 15,
                  backgroundColor: context.colorScheme.onPrimaryContainer,
                ),
              ],
            )
        ],
      ),
    );
  }
}
