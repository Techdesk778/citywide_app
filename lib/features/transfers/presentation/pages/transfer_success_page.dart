import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:citywide_dev/core/widgets/custom_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../bloc/transfer_flow/transfer_flow_bloc.dart';
import '../bloc/transfer_flow/transfer_flow_event.dart';
import '../bloc/transfer_flow/transfer_flow_state.dart';

class TransferSuccessPage extends StatelessWidget {
  const TransferSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransferFlowBloc, TransferFlowState>(
      builder: (context, state) {
        final result = state.transferResult;

        return Scaffold(
          backgroundColor: AppColors.deepMidnight,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.accentGreen,
                    size: 100,
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Transfer Successful!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    '₦ ${state.amount?.toStringAsFixed(2)} sent to ${state.recipientName}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  if (result != null) ...[
                    const SizedBox(height: 20),
                    Text(
                      'Ref: ${result.reference}',
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const Spacer(),
                  CustomPrimaryButton(
                    label: 'Go to Dashboard',
                    onTap: () {
                      context.read<TransferFlowBloc>().add(ResetTransferFlowEvent());
                      context.go('/home');
                    },
                  ),
                  const SizedBox(height: 15),
                  OutlinedButton(
                    onPressed: () {
                      context.read<TransferFlowBloc>().add(ResetTransferFlowEvent());
                      context.pushReplacement('/transfers');
                    },
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 60),
                      side: const BorderSide(color: AppColors.accentBlue),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
                    ),
                    child: const Text(
                      'New Transfer',
                      style: TextStyle(color: AppColors.accentBlue, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomTextButton(
                    text: 'Share transaction receipt',
                    textColor: AppColors.accentBlue,
                    onTap: () {
                      if (result != null) {
                        Share.share(
                          'CityWide Transaction Receipt\n'
                          'Recipient: ${state.recipientName}\n'
                          'Amount: ₦ ${state.amount?.toStringAsFixed(2)}\n'
                          'Reference: ${result.reference}\n'
                          'Status: Successful',
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
