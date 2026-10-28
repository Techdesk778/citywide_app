import 'package:citywide_dev/core/widgets/user_account_number.dart';
import 'package:citywide_dev/features/account/presentation/bloc/account_bloc.dart';
import 'package:citywide_dev/features/account/presentation/bloc/account_state.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:citywide_dev/features/credit_history/presentation/widgets/battery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';

class DashboardCreditAnalysis extends StatefulWidget {
  const DashboardCreditAnalysis({super.key});

  @override
  State<DashboardCreditAnalysis> createState() => _DashboardCreditAnalysisState();
}

class _DashboardCreditAnalysisState extends State<DashboardCreditAnalysis> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        return BlocBuilder<AccountBloc, AccountState>(
          builder: (context, accountState) {
            String fullName = 'User Name';
            String accountNumber = '08101165193';

            if (authState is Authenticated) {
              fullName = '${authState.user.firstName} ${authState.user.surname}'.trim();
              if (authState.user.phoneNumber != null && authState.user.phoneNumber!.isNotEmpty) {
                final digits = authState.user.phoneNumber!.replaceAll(RegExp(r'\D'), '');
                accountNumber = digits.length >= 10 ? digits.substring(digits.length - 10) : digits;
              }
            }

            if (accountState is AccountLoadedState) {
              accountNumber = accountState.account.accountNumber;
            }

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: AppColors.surfaceLight,
                border: Border.all(color: AppColors.accentBlue.withValues(alpha: 0.3)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.deepMidnight,
                        ),
                        child: const Text(
                          "Credit",
                          style: TextStyle(
                            color: AppColors.accentBlue,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const Spacer(),
                      RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Available limit ',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                              ),
                            ),
                            TextSpan(
                              text: '₦ 500,000',
                              style: TextStyle(
                                color: AppColors.accentBlue,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  UserAccountNumber(
                    tittle: "Account Number: ",
                    accountNumber: accountNumber,
                    useFullName: fullName,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: const [
                      Text('₦ 20,000 Utilized', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      Spacer(),
                      BatteryWidget(percentage: 80),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
