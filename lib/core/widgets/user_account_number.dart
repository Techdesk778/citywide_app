import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class UserAccountNumber extends StatelessWidget {
  final String tittle;
  final String accountNumber;
  final String useFullName;

  const UserAccountNumber({
    super.key,
    required this.tittle,
    required this.accountNumber,
    required this.useFullName,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: tittle,
                style: const TextStyle(
                  color: AppColors.accentBlue,
                  fontSize: 12,
                ),
              ),
              TextSpan(
                text: accountNumber,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Flexible(
          child: Text(
            useFullName,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
