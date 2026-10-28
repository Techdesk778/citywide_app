import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/theme/app_typography.dart';
import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_bloc.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/account_bloc.dart';
import '../bloc/account_event.dart';
import '../bloc/account_state.dart';

class TotalBalance extends StatefulWidget {
  const TotalBalance({super.key});

  @override
  State<TotalBalance> createState() => _TotalBalanceState();
}

class _TotalBalanceState extends State<TotalBalance> {
  @override
  Widget build(BuildContext context) {
    final res = Responsive.of(context);

    return BlocBuilder<AccountBloc, AccountState>(
      builder: (context, state) {
        if (state is AccountLoadingState) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(
              child: CircularProgressIndicator(color: AppColors.accentBlue),
            ),
          );
        }

        if (state is AccountErrorState) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              state.message,
              style: const TextStyle(color: AppColors.errorRed),
            ),
          );
        }

        if (state is AccountLoadedState) {
          final account = state.account;
          final balance = state.isBalanceVisible
              ? '₦ ${account.balanceInNaira.toStringAsFixed(2)}'
              : '₦ ****';

          return BlocBuilder<KYCBloc, KYCState>(
            builder: (context, kycState) {
              return BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  final bool isBvnVerified = kycState.kycStatus?.isBvnVerified ?? false;
                  String walletDisplay;

                  if (isBvnVerified) {
                    walletDisplay = 'Account ${account.accountNumber}';
                  } else {
                    String phoneWallet = '8101165193';
                    if (authState is Authenticated) {
                      phoneWallet = authState.user.walletId;
                    }
                    walletDisplay = 'Phone Wallet ID: $phoneWallet (Tier 0 - ₦50k Limit)';
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        walletDisplay,
                        style: TextStyle(
                          color: isBvnVerified ? Colors.blue : AppColors.champagneGold,
                          fontWeight: FontWeight.w600,
                          fontSize: res.setFontSize(14),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            balance,
                            style: AppTypography.headingLarge.copyWith(
                              fontSize: res.setFontSize(32),
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(width: res.setSpacing(10)),
                          IconButton(
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            icon: Icon(
                              state.isBalanceVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: AppColors.textSecondary,
                              size: res.setFontSize(24),
                            ),
                            onPressed: () {
                              context
                                  .read<AccountBloc>()
                                  .add(ToggleBalanceVisibilityEvent());
                            },
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              TextButton(
                                onPressed: () => context.push('/transactions'),
                                child: Text(
                                  'History',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: res.setFontSize(14),
                                  ),
                                ),
                              ),
                              SizedBox(width: res.setSpacing(6)),
                              Icon(
                                Icons.history_toggle_off,
                                color: AppColors.textPrimary,
                                size: res.setFontSize(20),
                              )
                            ],
                          )
                        ],
                      ),
                    ],
                  );
                },
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
