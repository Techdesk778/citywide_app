import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:citywide_dev/features/auth/presentation/bloc/auth_state.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_bloc.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_event.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_state.dart';
import 'package:citywide_dev/features/credit_history/presentation/widgets/preapproved_eligibility.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../widgets/credit_score.dart';

class CreditAnalyticPage extends StatefulWidget {
  const CreditAnalyticPage({super.key});

  @override
  State<CreditAnalyticPage> createState() => _CreditAnalyticPageState();
}

class _CreditAnalyticPageState extends State<CreditAnalyticPage> {
  @override
  void initState() {
    super.initState();
    final authState = context.read<AuthBloc>().state;
    final userId = authState is Authenticated ? authState.user.userId : 'usr_123';
    context.read<CreditHistoryBloc>().add(FetchCreditScoreEvent(userId));
  }

  @override
  Widget build(BuildContext context) {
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
          'Credit Analytics',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<CreditHistoryBloc, CreditHistoryState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!), backgroundColor: Colors.red),
            );
          } else if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.successMessage!)),
            );
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (state.status == CreditHistoryStatus.loading)
                    const LinearProgressIndicator(color: AppColors.accentBlue, backgroundColor: Colors.transparent),
                  const CreditScoreWidget(),
                  const SizedBox(height: 16),
                  const PreApprovedEligibilityWidget(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
