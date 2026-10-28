import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_bottom_nav.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_event.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:citywide_dev/features/kyc_verification/domain/entities/kyc_status.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_bloc.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_event.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_state.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/widgets/kyc_tier_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<KYCBloc>().add(FetchKYCStatusEvent());
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Log Out', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: const Text(
          'Are you sure you want to log out of your City Wide account?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop();
              context.read<AuthBloc>().add(LogoutRequested());
            },
            child: const Text('Log Out', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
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
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'My Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      bottomNavigationBar: CustomBottomNav(
        initialIndex: 4,
        onItemSelected: (index) {
          if (index == 0) context.go('/home');
          if (index == 1) context.push('/cards');
          if (index == 2) context.push('/transfers');
          if (index == 3) context.push('/notifications');
        },
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  String name = 'Citywide Banker';
                  String email = 'user@citywide.com';
                  String? imageUrl;

                  if (authState is Authenticated) {
                    name = '${authState.user.firstName} ${authState.user.surname}'.trim();
                    if (name.isEmpty) name = authState.user.email.split('@').first;
                    email = authState.user.email;
                    imageUrl = authState.user.profileImage;
                  }

                  return Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 32,
                          backgroundColor: AppColors.surfaceLight,
                          backgroundImage: imageUrl != null && imageUrl.startsWith('http')
                              ? NetworkImage(imageUrl)
                              : null,
                          child: imageUrl == null || !imageUrl.startsWith('http')
                              ? const Icon(Icons.person, size: 36, color: Colors.white70)
                              : null,
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                email,
                                style: const TextStyle(
                                  color: Colors.white54,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 10),
                              BlocBuilder<KYCBloc, KYCState>(
                                builder: (context, kycState) {
                                  final tier = kycState.kycStatus?.tier ?? KYCTier.unverified;
                                  return KYCTierBadge(tier: tier);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),

              const Text(
                'Account Settings',
                style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              _buildSettingsTile(
                icon: Icons.verified_user_outlined,
                title: 'Identity & KYC Verification',
                subtitle: 'Manage BVN, NIN, and ID documents',
                onTap: () => context.push('/kyc'),
              ),
              const SizedBox(height: 10),

              _buildSettingsTile(
                icon: Icons.receipt_long_outlined,
                title: 'Transaction History',
                subtitle: 'View detailed account statements',
                onTap: () => context.push('/transactions'),
              ),
              const SizedBox(height: 10),

              _buildSettingsTile(
                icon: Icons.notifications_none_rounded,
                title: 'Notifications',
                subtitle: 'Alerts and transaction updates',
                onTap: () => context.push('/notifications'),
              ),
              const SizedBox(height: 10),

              _buildSettingsTile(
                icon: Icons.security_rounded,
                title: 'Security & Biometrics',
                subtitle: 'Manage biometrics and security settings',
                onTap: () {},
              ),

              const SizedBox(height: 36),

              // Logout Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent.withValues(alpha: 0.15),
                    foregroundColor: Colors.redAccent,
                    elevation: 0,
                    side: const BorderSide(color: Colors.redAccent, width: 1.2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => _showLogoutDialog(context),
                  icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
                  label: const Text(
                    'Log Out',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.accentBlue.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.accentBlue, size: 22),
        ),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white38, size: 16),
      ),
    );
  }
}
