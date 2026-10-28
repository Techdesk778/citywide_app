import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class KYCVerificationPage extends StatelessWidget {
  const KYCVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Identity Verification', style: TextStyle(color: Colors.white)),
      ),
      body: const Center(
        child: Text('KYC Flow Placeholder', style: TextStyle(color: Colors.white54)),
      ),
    );
  }
}
