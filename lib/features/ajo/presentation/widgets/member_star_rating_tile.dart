import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/thrift_member.dart';

class MemberStarRatingTile extends StatelessWidget {
  final ThriftMemberEntity member;
  final VoidCallback onReportFraudPressed;

  const MemberStarRatingTile({
    super.key,
    required this.member,
    required this.onReportFraudPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: member.isDefaulter ? Colors.redAccent.withValues(alpha: 0.2) : Colors.green.withValues(alpha: 0.2),
            child: Icon(
              member.isDefaulter ? Icons.warning_amber_rounded : Icons.check_circle_outline_rounded,
              color: member.isDefaulter ? Colors.redAccent : Colors.green,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                Text(
                  member.isDefaulter ? 'Defaulter (${member.missedPaymentsCount} missed)' : 'Good Standing',
                  style: TextStyle(color: member.isDefaulter ? Colors.redAccent : Colors.white54, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shield_outlined, color: Colors.amber, size: 20),
            onPressed: onReportFraudPressed,
            tooltip: 'Report Fraud',
          ),
        ],
      ),
    );
  }
}
