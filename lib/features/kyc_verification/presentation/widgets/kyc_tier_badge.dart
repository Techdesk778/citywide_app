import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/kyc_status.dart';

class KYCTierBadge extends StatelessWidget {
  final KYCTier tier;

  const KYCTierBadge({super.key, required this.tier});

  @override
  Widget build(BuildContext context) {
    Color badgeColor;
    String badgeText;

    switch (tier) {
      case KYCTier.tier1:
        badgeColor = AppColors.champagneGold;
        badgeText = 'TIER 1';
        break;
      case KYCTier.tier2:
        badgeColor = AppColors.accentBlue;
        badgeText = 'TIER 2';
        break;
      case KYCTier.tier3:
        badgeColor = Colors.green;
        badgeText = 'TIER 3 (FULL)';
        break;
      default:
        badgeColor = Colors.grey;
        badgeText = 'UNVERIFIED';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_user_rounded, color: badgeColor, size: 16),
          const SizedBox(width: 6),
          Text(
            badgeText,
            style: TextStyle(
              color: badgeColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
