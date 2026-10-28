import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_text_button.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:citywide_dev/features/credit_history/presentation/widgets/logistic_and_confirm.dart';
import 'package:citywide_dev/features/credit_history/presentation/widgets/user_details_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../widgets/verified_address.dart';

class ConfirmDeliveryAddressPage extends StatefulWidget {
  const ConfirmDeliveryAddressPage({super.key});

  @override
  State<ConfirmDeliveryAddressPage> createState() => _ConfirmDeliveryAddressPageState();
}

class _ConfirmDeliveryAddressPageState extends State<ConfirmDeliveryAddressPage> {
  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    String fullName = 'Babajide Adeyemi';
    if (authState is Authenticated) {
      fullName = '${authState.user.firstName} ${authState.user.surname}'.trim();
      if (fullName.isEmpty) fullName = 'Babajide Adeyemi';
    }

    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.deepMidnight,
        elevation: 0,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          'Confirm Delivery Address',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your CityWide Credit Card with Limit of ₦1,500,000 will be dispatched to your verified address.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 16),
              UserDetailsCard(
                tittle: 'Citywide Credit Card',
                fullName: fullName,
                creditLimit: 1500000,
              ),
              const SizedBox(height: 16),
              const VerifiedAddressWidget(),
              const SizedBox(height: 16),
              const LogisticsAndConfirmWidget(),
              const SizedBox(height: 24),
              Container(
                height: 60,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.accentBlue,
                ),
                child: Center(
                  child: CustomTextButton(
                    text: 'Confirm Delivery Address',
                    onTap: () => context.push('/credit-utilization-page'),
                    textColor: AppColors.textPrimary,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
