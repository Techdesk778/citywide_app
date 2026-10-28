import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TransferBeneficiaryPage extends StatelessWidget {
  const TransferBeneficiaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Select Beneficiary', style: TextStyle(color: Colors.white)),
      ),
      body: const Center(
        child: Text('Beneficiary List Placeholder', style: TextStyle(color: Colors.white54)),
      ),
    );
  }
}
