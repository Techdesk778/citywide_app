import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class SecuritySettingsPage extends StatelessWidget {
  const SecuritySettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Security', style: TextStyle(color: Colors.white)),
      ),
      body: const Center(
        child: Text('Security Toggles Placeholder', style: TextStyle(color: Colors.white54)),
      ),
    );
  }
}
