import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/thrift_member.dart';

class ThriftPayoutPositionCard extends StatelessWidget {
  final ThriftMemberEntity member;

  const ThriftPayoutPositionCard({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: member.payoutPosition == 1 ? AppColors.accentBlue : Colors.white10,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.accentBlue.withValues(alpha: 0.2),
            child: Text(
              '#${member.payoutPosition}',
              style: const TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  member.name,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 4),
                Text(
                  'Payout ID: ${member.payoutUniqueId}',
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${member.payoutDate.day}/${member.payoutDate.month}/${member.payoutDate.year}',
                style: const TextStyle(color: AppColors.champagneGold, fontWeight: FontWeight.bold, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, color: Colors.amber, size: 14),
                  const SizedBox(width: 2),
                  Text(
                    member.starRating.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
