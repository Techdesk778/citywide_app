import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/ajo_group.dart';
import '../../domain/entities/cooperative_member.dart';
import '../bloc/ajo_bloc.dart';
import '../bloc/ajo_event.dart';
import '../bloc/ajo_state.dart';
import '../widgets/cooperative_ledger_card.dart';

class CooperativeDashboardPage extends StatefulWidget {
  const CooperativeDashboardPage({super.key});

  @override
  State<CooperativeDashboardPage> createState() => _CooperativeDashboardPageState();
}

class _CooperativeDashboardPageState extends State<CooperativeDashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<AjoBloc>().add(const FetchGroupMembersEvent(groupId: 'grp_coop_002', type: AjoType.cooperative));
  }

  void _showFundLedgerDialog(String userId) {
    final amountController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Fund Member Ledger', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: amountController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(hintText: 'Enter amount (₦)', hintStyle: TextStyle(color: Colors.white38)),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.accentBlue),
            onPressed: () {
              final amt = double.tryParse(amountController.text) ?? 0.0;
              if (amt > 0) {
                context.read<AjoBloc>().add(FundLedgerEvent(groupId: 'grp_coop_002', userId: userId, amount: amt));
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Credit Ledger', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showWithdrawalDialog(String userId) {
    final amountController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Request Withdrawal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          'Withdrawals require approval from the Admin and 3 designated committee members.',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel', style: TextStyle(color: Colors.white54)),),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.champagneGold),
            onPressed: () {
              final amt = double.tryParse(amountController.text) ?? 50000.0;
              context.read<AjoBloc>().add(RequestWithdrawalEvent(groupId: 'grp_coop_002', userId: userId, amount: amt));
              Navigator.pop(dialogContext);
            },
            child: const Text('Submit Request', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Cooperative Dashboard', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<AjoBloc, AjoState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          }
        },
        builder: (context, state) {
          final authState = context.watch<AuthBloc>().state;
          final userId = authState is Authenticated ? authState.user.userId : 'usr_001';
          final member = state.coopMembers.firstWhere(
            (m) => m.userId == userId,
            orElse: () => state.coopMembers.isNotEmpty
                ? state.coopMembers.first
                : const CooperativeMemberEntity(
                    userId: 'usr_001',
                    name: 'Member',
                    phoneNumber: '',
                    position: 'Member',
                    customContributionAmount: 0,
                    ledgerBalance: 0,
                    approvedLoanLimit: 0,
                    claimedDividends: 0,
                    autoDebitEnabled: false,
                  ),
          );

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CooperativeLedgerCard(member: member),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: CustomPrimaryButton(
                          label: 'Fund Ledger',
                          onTap: () => _showFundLedgerDialog(userId),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.champagneGold,
                            side: const BorderSide(color: AppColors.champagneGold),
                            padding: const EdgeInsets.all(16),
                          ),
                          onPressed: () => _showWithdrawalDialog(userId),
                          child: const Text('Request Withdrawal', style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),

                  const Text('Cooperative Actions', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildActionButton(Icons.account_balance_wallet_outlined, 'Request Loan', () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Loan application submitted to Committee.')));
                      }),
                      _buildActionButton(Icons.monetization_on_outlined, 'Claim Dividend', () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dividends credited to wallet!')));
                      }),
                      _buildActionButton(Icons.receipt_long_outlined, 'Pay Levy/Fine', () {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cooperative levy paid.')));
                      }),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 100,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Icon(icon, color: AppColors.accentBlue, size: 28),
            const SizedBox(height: 8),
            Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
