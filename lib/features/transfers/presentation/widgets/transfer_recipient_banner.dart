import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TransferRecipientBanner extends StatelessWidget {
  final String? name;
  final String? errorMessage;

  const TransferRecipientBanner({
    super.key,
    this.name,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (name == null && errorMessage == null) return const SizedBox.shrink();

    final bool isError = errorMessage != null;
    
    return Column(
      children: [
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(12),
          width: double.infinity,
          decoration: BoxDecoration(
            color: isError 
                ? Colors.red.withValues(alpha: 0.1) 
                : AppColors.accentBlue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            name ?? errorMessage!,
            style: TextStyle(
              color: isError ? Colors.red : AppColors.accentBlue,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}
