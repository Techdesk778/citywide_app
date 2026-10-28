import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/custom_bottom_nav.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_bloc.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_event.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_state.dart';
import 'package:citywide_dev/features/cards/presentation/widgets/credit_card_widget.dart';
import 'package:citywide_dev/features/cards/presentation/widgets/virtual_card_widget.dart';
import 'package:citywide_dev/features/cards/domain/entities/credit_card.dart';
import 'package:citywide_dev/features/cards/domain/entities/virtual_card.dart';
import 'package:citywide_dev/features/cards/presentation/widgets/create_virtual_card_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../kyc_verification/presentation/bloc/kyc_bloc.dart';
import '../../../kyc_verification/presentation/bloc/kyc_event.dart';

class CardsPage extends StatefulWidget {
  const CardsPage({super.key});

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  @override
  void initState() {
    super.initState();
    context.read<CardsListBloc>().add(FetchCardsEvent());
    context.read<KYCBloc>().add(FetchKYCStatusEvent());
  }

  void _showCreateCardSheet(BuildContext context) {
    final kycState = context.read<KYCBloc>().state;
    final bool isBvnVerified = kycState.kycStatus?.isBvnVerified ?? false;

    if (!isBvnVerified) {
      showDialog(
        context: context,
        builder: (dialogContext) => AlertDialog(
          backgroundColor: AppColors.surfaceCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Row(
            children: [
              Icon(Icons.lock_outline_rounded, color: Colors.amber),
              SizedBox(width: 8),
              Expanded(
                child: Text('Verification Required', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              ),
            ],
          ),
          content: const Text(
            'Only users with verified BVN/NIN (Tier 1+) qualify for credit or virtual cards. Please complete BVN verification first.',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentBlue,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                context.push('/kyc/bvn');
              },
              child: const Text('Verify BVN Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.deepMidnight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => CreateVirtualCardSheet(
        onSubmit: (limit, currency) {
          // Future implementation: Add event to issue virtual card
        },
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'My Cards',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<CardsListBloc, CardsListState>(
        builder: (context, state) {
          if (state.status == CardsListStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CardsListStatus.failure) {
            return Center(
              child: Text(
                state.errorMessage ?? 'An error occurred',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state.cards.isEmpty) {
            return const Center(
              child: Text(
                'No cards found',
                style: TextStyle(color: Colors.white54),
              ),
            );
          }

          return ListView.builder(
            itemCount: state.cards.length,
            padding: const EdgeInsets.only(bottom: 80),
            itemBuilder: (context, index) {
              final card = state.cards[index];
              if (card is VirtualCard) {
                return VirtualCardWidget(card: card);
              } else if (card is CreditCard) {
                return CreditCardWidget(card: card);
              }
              return const SizedBox.shrink();
            },
          );
        },
      ),
      bottomNavigationBar: CustomBottomNav(
        initialIndex: 1,
        onItemSelected: (index) {
          if (index == 0) context.go('/home');
          if (index == 2) context.push('/transfers');
          if (index == 3) context.push('/notifications');
          if (index == 4) context.push('/profile');
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateCardSheet(context),
        backgroundColor: AppColors.accentBlue,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Virtual Card', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
