import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/escrow_bloc.dart';
import '../bloc/escrow_event.dart';
import '../bloc/escrow_state.dart';

class EscrowDetailsPage extends StatelessWidget {
  const EscrowDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceCard,
        title: const Text('Escrow Contract Details', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
      ),
      body: BlocConsumer<EscrowBloc, EscrowState>(
        listener: (context, state) {
          if (state.successMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.successMessage!)));
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.accentBlue, width: 1.5),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Escrow Contract Status', style: TextStyle(color: Colors.white54, fontSize: 13)),
                        SizedBox(height: 4),
                        Text('ACTIVE / ACCEPTED', style: TextStyle(color: Colors.green, fontSize: 22, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Text('Item: Shoe Product Delivery', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text('Recipient: Peter Okon (GTBank • 0123456789)', style: TextStyle(color: Colors.white70, fontSize: 13)),
                        SizedBox(height: 4),
                        Text('Amount Locked: ₦10,000.00 (Fee: ₦100)', style: TextStyle(color: AppColors.champagneGold, fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                  const Spacer(),

                  CustomPrimaryButton(
                    label: 'Confirm Delivery & Release Receipt',
                    onTap: () {
                      context.read<EscrowBloc>().add(const ConfirmDeliveryEvent('esc_loc_001'));
                    },
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent),
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      context.read<EscrowBloc>().add(const FileDisputeEvent(escrowId: 'esc_loc_001', reason: 'Non-delivery of goods'));
                    },
                    child: const Text('File Default Dispute', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
