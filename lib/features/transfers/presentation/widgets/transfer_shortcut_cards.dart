import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TransferShortcutCards extends StatelessWidget {
  const TransferShortcutCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 100,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: AppColors.surfaceCard,
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _ShortcutItem(
                icon: Icons.calendar_month,
                label: 'Schedule\nTransfer',
              ),
              SizedBox(width: 40),
              _ShortcutItem(
                icon: Icons.credit_card_outlined,
                label: 'Fund\nCredit',
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        Container(
          height: 400,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: AppColors.surfaceCard,
          ),
        ),
      ],
    );
  }
}

class _ShortcutItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ShortcutItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: AppColors.textPrimary),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textPrimary),
        ),
      ],
    );
  }
}
