import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/cooperative_member.dart';

class CooperativeLedgerCard extends StatelessWidget {
  final CooperativeMemberEntity member;

  const CooperativeLedgerCard({super.key, required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.accentBlue, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Member Ledger (${member.position})',
                style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accentBlue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  member.autoDebitEnabled ? 'Auto-Debit Active' : 'Manual Mode',
                  style: const TextStyle(color: AppColors.accentBlue, fontSize: 11, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Your Total Contribution Balance:', style: TextStyle(color: Colors.white54, fontSize: 12)),
          const SizedBox(height: 4),
          Text(
            '₦ ${member.ledgerBalance.toStringAsFixed(2)}',
            style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Approved Loan Limit:', style: TextStyle(color: Colors.white38, fontSize: 11)),
                  Text('₦ ${member.approvedLoanLimit.toStringAsFixed(0)}', style: const TextStyle(color: AppColors.champagneGold, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text('Claimed Dividends:', style: TextStyle(color: Colors.white38, fontSize: 11)),
                  Text('₦ ${member.claimedDividends.toStringAsFixed(0)}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
