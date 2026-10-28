import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/ajo_group.dart';
import '../bloc/ajo_bloc.dart';
import '../bloc/ajo_event.dart';
import '../bloc/ajo_state.dart';

class AjoHomePage extends StatefulWidget {
  const AjoHomePage({super.key});

  @override
  State<AjoHomePage> createState() => _AjoHomePageState();
}

class _AjoHomePageState extends State<AjoHomePage> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    final userId = authState is Authenticated ? authState.user.userId : 'usr_123';
    context.read<AjoBloc>().add(FetchUserAjoGroupsEvent(userId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Ajo Contribution Pool', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<AjoBloc, AjoState>(
        builder: (context, state) {
          final double totalBalance = state.userGroups.fold(0.0, (sum, g) => sum + g.totalPoolBalance);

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
                        const Text('Your Total Ajo Contribution Balance', style: TextStyle(color: Colors.white54, fontSize: 13)),
                        const SizedBox(height: 6),
                        Text('₦ ${totalBalance.toStringAsFixed(2)}', style: const TextStyle(color: AppColors.champagneGold, fontSize: 30, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 16),
                        CustomPrimaryButton(
                          label: 'Create New Ajo Group',
                          onTap: () => context.push('/ajo/select-type'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  const Text('Group Requests & Invites', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.mark_email_unread_rounded, color: AppColors.accentBlue),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Ayokunmi requested you join "safeNigeria" Thrift Pool.',
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ),
                        TextButton(
                          onPressed: () => context.push('/ajo/thrift-dashboard'),
                          child: const Text('View Request', style: TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),
                  const Text('Existing Groups', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),

                  if (state.status == AjoStatus.loading)
                    const Center(child: CircularProgressIndicator(color: AppColors.accentBlue))
                  else if (state.userGroups.isEmpty)
                    const Center(child: Text('No active groups found.', style: TextStyle(color: Colors.white38)))
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.userGroups.length,
                      itemBuilder: (context, index) {
                        final group = state.userGroups[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(color: AppColors.surfaceCard, borderRadius: BorderRadius.circular(12)),
                          child: ListTile(
                            onTap: () {
                              if (group.type == AjoType.thrift) {
                                context.push('/ajo/thrift-dashboard');
                              } else {
                                context.push('/ajo/coop-dashboard');
                              }
                            },
                            leading: CircleAvatar(
                              backgroundColor: group.type == AjoType.thrift ? AppColors.accentBlue.withValues(alpha: 0.2) : Colors.green.withValues(alpha: 0.2),
                              child: Icon(
                                group.type == AjoType.thrift ? Icons.savings_rounded : Icons.groups_rounded,
                                color: group.type == AjoType.thrift ? AppColors.accentBlue : Colors.green,
                              ),
                            ),
                            title: Text(group.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                            subtitle: Text(
                              '${group.type == AjoType.thrift ? 'Thrift' : 'Cooperative'} • ${group.totalMembersCount} Members',
                              style: const TextStyle(color: Colors.white54, fontSize: 12),
                            ),
                            trailing: Text('₦ ${group.totalPoolBalance.toStringAsFixed(0)}', style: const TextStyle(color: AppColors.champagneGold, fontWeight: FontWeight.bold)),
                          ),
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
