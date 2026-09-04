import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/theme/app_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Account ${account.accountNumber}',
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    balance,
                    style: AppTypography.headingLarge.copyWith(
                      fontSize: 32,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(width: 10,),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      state.isBalanceVisible
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: AppColors.textSecondary,
                      size: 24,
                    ),
                    onPressed: () {
                      context
                          .read<AccountBloc>()
                          .add(ToggleBalanceVisibilityEvent());
                    },
                  ),
                  Spacer(),
                  Row(
                    children: [
                      TextButton(
                          onPressed: () {},
                          child: Text('History', style: TextStyle(color: AppColors.textPrimary),)
                      ),
                      SizedBox(width: 6,),
                      Icon(
                        Icons.history_toggle_off,
                        color: AppColors.textPrimary,
                      )
                    ],
                  )
                ],
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
