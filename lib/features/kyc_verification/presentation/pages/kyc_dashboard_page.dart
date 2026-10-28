import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/kyc_status.dart';
import '../bloc/kyc_bloc.dart';
import '../bloc/kyc_event.dart';
import '../bloc/kyc_state.dart';
import '../widgets/kyc_tier_badge.dart';

class KYCDashboardPage extends StatefulWidget {
  const KYCDashboardPage({super.key});

  @override
  State<KYCDashboardPage> createState() => _KYCDashboardPageState();
}

class _KYCDashboardPageState extends State<KYCDashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<KYCBloc>().add(FetchKYCStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Identity & KYC Verification', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocBuilder<KYCBloc, KYCState>(
        builder: (context, state) {
          final tier = state.kycStatus?.tier ?? KYCTier.unverified;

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
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      children: [
                        KYCTierBadge(tier: tier),
                        const SizedBox(height: 16),
                        const Text(
                          'Current Verification Status',
                          style: TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Daily Limit: ₦${state.kycStatus?.dailyLimit.toStringAsFixed(2) ?? '50,000.00'}',
                          style: const TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text('Verification Levels', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildLevelTile(
                    title: 'Tier 1: BVN / NIN Verification',
                    subtitle: 'Link BVN or NIN to upgrade limit to ₦300,000',
                    isCompleted: state.kycStatus?.isBvnVerified ?? false,
                    onTap: () => context.push('/kyc/bvn'),
                  ),
                  const SizedBox(height: 12),
                  _buildLevelTile(
                    title: 'Tier 2: Facial Liveness Check',
                    subtitle: 'Take a quick selfie to verify identity',
                    isCompleted: state.kycStatus?.isLivenessVerified ?? false,
                    onTap: () => context.push('/kyc/liveness'),
                  ),
                  const SizedBox(height: 12),
                  _buildLevelTile(
                    title: 'Tier 3: Government ID Upload',
                    subtitle: 'Upload Passport, Drivers License or Voters Card',
                    isCompleted: state.kycStatus?.isIdVerified ?? false,
                    onTap: () => context.push('/kyc/documents'),
                  ),
                  const SizedBox(height: 12),
                  _buildLevelTile(
                    title: 'Address Verification',
                    subtitle: 'Upload utility bill to unlock unlimited transactions',
                    isCompleted: state.kycStatus?.isAddressVerified ?? false,
                    onTap: () => context.push('/kyc/address'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLevelTile({
    required String title,
    required String subtitle,
    required bool isCompleted,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        trailing: Icon(
          isCompleted ? Icons.check_circle_rounded : Icons.arrow_forward_ios_rounded,
          color: isCompleted ? Colors.green : Colors.white38,
          size: 20,
        ),
      ),
    );
  }
}
