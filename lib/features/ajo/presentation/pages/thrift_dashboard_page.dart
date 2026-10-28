import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/ajo_group.dart';
import '../bloc/ajo_bloc.dart';
import '../bloc/ajo_event.dart';
import '../bloc/ajo_state.dart';
import '../widgets/member_star_rating_tile.dart';
import '../widgets/thrift_payout_position_card.dart';

class ThriftDashboardPage extends StatefulWidget {
  const ThriftDashboardPage({super.key});

  @override
  State<ThriftDashboardPage> createState() => _ThriftDashboardPageState();
}

class _ThriftDashboardPageState extends State<ThriftDashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<AjoBloc>().add(const FetchGroupMembersEvent(groupId: 'grp_thrift_001', type: AjoType.thrift));
  }

  void _showReportFraudDialog(String suspectName, String suspectId) {
    final reasonController = TextEditingController();
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Report Fraud against $suspectName', style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: reasonController,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: 'Reason for fraud alert',
            hintStyle: TextStyle(color: Colors.white38),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              final authState = context.read<AuthBloc>().state;
              final reporterId = authState is Authenticated ? authState.user.userId : 'usr_001';
              context.read<AjoBloc>().add(ReportFraudEvent(
                    groupId: 'grp_thrift_001',
                    reporterUserId: reporterId,
                    suspectUserId: suspectId,
                    reason: reasonController.text,
                  ));
              Navigator.pop(dialogContext);
            },
            child: const Text('File Fraud Alert', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
        title: const Text('Thrift Dashboard', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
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
          final nextCollector = state.thriftMembers.firstWhere(
            (m) => !m.hasCollectedPayout,
            orElse: () => state.thriftMembers.first,
          );

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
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
                        const Text('Total Group Pool Balance:', style: TextStyle(color: Colors.white54, fontSize: 13)),
                        const SizedBox(height: 4),
                        const Text('₦ 50,000.00', style: TextStyle(color: AppColors.champagneGold, fontSize: 30, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.payments_rounded, color: Colors.green, size: 20),
                            const SizedBox(width: 8),
                            Text(
                              'Next Collector: ${nextCollector.name} (#${nextCollector.payoutPosition})',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  const Text('Payout Rollout Schedule', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.thriftMembers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final member = state.thriftMembers[index];
                      return ThriftPayoutPositionCard(member: member);
                    },
                  ),
                  const SizedBox(height: 28),

                  const Text('Member Rating & Fraud Reports', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.thriftMembers.length,
                    itemBuilder: (context, index) {
                      final member = state.thriftMembers[index];
                      return MemberStarRatingTile(
                        member: member,
                        onReportFraudPressed: () => _showReportFraudDialog(member.name, member.userId),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
