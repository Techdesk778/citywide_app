import 'package:flutter/material.dart';

class ScreenShieldGuard extends StatelessWidget {
  final Widget child;

  const ScreenShieldGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return child;
  }
}
