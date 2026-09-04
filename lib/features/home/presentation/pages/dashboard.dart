import 'dart:io';
import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../account/presentation/bloc/account_bloc.dart';
import '../../../account/presentation/bloc/account_event.dart';
import '../../../account/presentation/pages/total_balance.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../widgets/dashboard_items.dart';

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
    // Trigger account details fetch when dashboard is initialized
    context.read<AccountBloc>().add(const FetchAccountDetailsEvent());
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

      final userId = authState.user.id;
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('profile_images')
          .child('$userId.jpg');

      // Upload file to Firebase Storage
      await storageRef.putFile(File(image.path));
      final downloadUrl = await storageRef.getDownloadURL();

      if (mounted) {
        context.read<AuthBloc>().add(ProfileUpdateRequested(photoUrl: downloadUrl));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to upload image: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 80,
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
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 14,
                  ),
                ),
                Text(
                  firstName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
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
                child: IconButton(
                  padding: EdgeInsets.zero,
                  onPressed: () {
                    context.read<AuthBloc>().add(LogoutRequested());
                  },
                  icon: const Icon(
                    Icons.notifications_none_outlined,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: TotalBalance(),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    DashboardItems(
                      icon: Icons.category_sharp,
                      color: AppColors.accentBlue,
                      text: 'Fund',
                      textColor: AppColors.textPrimary,
                      onTap: () {},
                      iconColor: AppColors.textPrimary,
                    ),
                    DashboardItems(
                      icon: Icons.transfer_within_a_station_outlined,
                      color: AppColors.textMuted,
                      text: 'Transfer',
                      onTap: () {},
                      textColor: Colors.black,
                      iconColor: Colors.black,
                    ),
                    DashboardItems(
                      icon: Icons.credit_card,
                      color: AppColors.accentGreen,
                      text: 'Credit',
                      onTap: () {},
                      textColor: AppColors.textPrimary,
                      iconColor: AppColors.textPrimary,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.champagneGold,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Welcome Citybanker, Click Here to Unlock your account\nexperience countless possibilities',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
