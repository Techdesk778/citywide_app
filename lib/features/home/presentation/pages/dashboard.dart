import 'dart:io';
import 'dart:ui';
import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:citywide_dev/core/widgets/custom_bottom_nav.dart';
import 'package:citywide_dev/core/widgets/custom_text_button.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../account/presentation/bloc/account_event.dart';
import '../../../account/presentation/pages/total_balance.dart';
import '../../../account/presentation/widgets/fund_account_sheet.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../../kyc_verification/domain/entities/kyc_status.dart';
import '../../../kyc_verification/presentation/bloc/kyc_bloc.dart';
import '../../../kyc_verification/presentation/bloc/kyc_event.dart';
import '../../../kyc_verification/presentation/bloc/kyc_state.dart';
import '../../../notification/presentation/widgets/notification_badge_icon.dart';
import '../../../credit_history/presentation/pages/dasboard_credit_analysis.dart';
import '../widgets/dashboard_items.dart';
import '../widgets/quick_links.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    context.read<AccountBloc>().add(const FetchAccountDetailsEvent());
    context.read<KYCBloc>().add(FetchKYCStatusEvent());
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  Future<void> _pickAndUploadImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 50,
      );

      if (image == null) return;

      final authState = context.read<AuthBloc>().state;
      if (authState is! Authenticated) return;

      final userId = authState.user.userId;
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('profile_images')
          .child('$userId.jpg');

      await storageRef.putFile(File(image.path));
      final downloadUrl = await storageRef.getDownloadURL();

      if (!mounted) return;
      context.read<AuthBloc>().add(ProfileUpdateRequested(photoUrl: downloadUrl));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to upload image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive.of(context);
    
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: res.setHeight(10),
        leading: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            String? imageUrl;
            if (state is Authenticated) {
              imageUrl = state.user.profileImage;
            }
            return Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 12, bottom: 12),
              child: GestureDetector(
                onTap: _pickAndUploadImage,
                child: CircleAvatar(
                  backgroundColor: AppColors.surfaceLight,
                  radius: res.isMobile ? 20 : 30,
                  backgroundImage: imageUrl != null && imageUrl.startsWith('http')
                      ? NetworkImage(imageUrl)
                      : null,
                  child: imageUrl == null || !imageUrl.startsWith('http')
                      ? const Icon(Icons.person, color: Colors.white54)
                      : null,
                ),
              ),
            );
          },
        ),
        title: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            String firstName = 'User';
            if (state is Authenticated) {
              firstName = state.user.firstName.isNotEmpty
                  ? state.user.firstName
                  : 'User';
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _getGreeting(),
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: res.setFontSize(14),
                  ),
                ),
                Text(
                  firstName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: res.setFontSize(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            );
          },
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Center(
              child: Container(
                width: 45,
                height: 45,
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: NotificationBadgeIcon(
                  onTap: () {
                    context.push('/notifications');
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomNav(
        initialIndex: 0,
        onItemSelected: (index) {
          if (index == 0) context.go('/home');
          if (index == 1) context.push('/cards');
          if (index == 2) context.push('/transfers');
          if (index == 3) context.push('/notifications');
          if (index == 4) context.push('/profile');
        },
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: res.maxContentWidth),
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(res.setSpacing(16)),
                child: Column(
                  children: [
                    const TotalBalance(),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        DashboardItems(
                          icon: Icons.category_sharp,
                          color: AppColors.accentBlue,
                          text: 'Fund',
                          textColor: AppColors.textPrimary,
                          onTap: () {
                            showFundAccountSheet(context);
                          },
                          iconColor: AppColors.textPrimary,
                        ),
                        DashboardItems(
                          icon: Icons.transfer_within_a_station_outlined,
                          color: Colors.grey.shade300,
                          text: 'Transfer',
                          onTap: () {
                            context.push('/transfers');
                          },
                          textColor: Colors.black,
                          iconColor: Colors.black,
                        ),
                        DashboardItems(
                          icon: Icons.credit_card,
                          color: AppColors.accentGreen,
                          text: 'Credit',
                          onTap: () {
                            context.push('/cards');
                          },
                          textColor: AppColors.textPrimary,
                          iconColor: AppColors.textPrimary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    BlocBuilder<KYCBloc, KYCState>(
                      builder: (context, kycState) {
                        final bool isVerified = (kycState.kycStatus?.isBvnVerified ?? false) ||
                            (kycState.kycStatus?.tier != null && kycState.kycStatus!.tier != KYCTier.unverified);

                        final String bannerText = isVerified
                            ? 'Welcome Citywide Banker, have a great experience'
                            : 'Welcome Citybanker, Click Here to verify account';

                        return InkWell(
                          onTap: () {
                            context.push('/kyc');
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              color: isVerified ? AppColors.accentBlue : AppColors.champagneGold,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Center(
                              child: Text(
                                bannerText,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: res.setFontSize(14),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                    InkWell(
                      onTap: () => context.push('/credit-analytic-page'),
                      borderRadius: BorderRadius.circular(16),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            ImageFiltered(
                              imageFilter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
                              child: const DashboardCreditAnalysis(),
                            ),
                            Positioned.fill(
                              child: Container(
                                color: Colors.black.withValues(alpha: 0.45),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.accentBlue,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.accentBlue.withValues(alpha: 0.4),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.credit_card, color: AppColors.textPrimary, size: 20),
                                  SizedBox(width: 8),
                                  Text(
                                    'Click Here to Claim Credit Card',
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  SizedBox(width: 6),
                                  Icon(Icons.arrow_forward_rounded, color: AppColors.textPrimary, size: 16),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceCard,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.deepMidnight,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'Quick Links',
                                  style: TextStyle(color: AppColors.accentBlue, fontWeight: FontWeight.bold),
                                ),
                              ),
                              const Spacer(),
                              CustomTextButton(
                                text: 'More Links',
                                onTap: () => context.push('/more'),
                                textColor: AppColors.accentBlue,
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              QuickLinks(
                                title: 'Airtime',
                                icon: Icons.phone_android,
                                onTap: () {},
                              ),
                              QuickLinks(
                                title: 'Data',
                                icon: Icons.wifi_password_sharp,
                                onTap: () {},
                              ),
                              QuickLinks(
                                title: 'Bills',
                                icon: Icons.receipt_long,
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              QuickLinks(
                                title: 'Ajo Pool',
                                icon: Icons.groups_rounded,
                                onTap: () => context.push('/ajo'),
                              ),
                              QuickLinks(
                                title: 'Escrow',
                                icon: Icons.security_rounded,
                                onTap: () => context.push('/escrow'),
                              ),
                              QuickLinks(
                                title: 'Virtual Cards',
                                icon: Icons.credit_card_outlined,
                                onTap: () => context.push('/cards'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Ads',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontSize: res.setFontSize(24),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 150,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceCard,
                            borderRadius: BorderRadius.circular(12),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
