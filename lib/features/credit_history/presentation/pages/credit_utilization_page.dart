import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/features/cards/domain/entities/card_entity.dart';
import 'package:citywide_dev/features/cards/domain/entities/credit_card.dart';
import 'package:citywide_dev/features/cards/presentation/widgets/credit_card_widget.dart';
import 'package:citywide_dev/features/credit_history/presentation/widgets/credit_repayment_card.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../transactions/presentation/widgets/credit_card_transaction_history.dart';
import '../widgets/credit_facility_tracker.dart';
import '../widgets/spending_architecture_widget.dart';

class CreditUtilizationPage extends StatefulWidget {
  const CreditUtilizationPage({super.key});

  @override
  State<CreditUtilizationPage> createState() => _CreditUtilizationPageState();
}

class _CreditUtilizationPageState extends State<CreditUtilizationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      appBar: AppBar(
        backgroundColor: AppColors.deepMidnight,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
        title: const Text(
          'Credit utilization',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CreditCardWidget(
                card: CreditCard(
                  cardId: 'card_active_001',
                  cardholderName: 'PETER OKON',
                  maskedPan: '**** **** **** 4950',
                  expiryDate: '12/28',
                  brand: CardBrand.mastercard,
                  isFrozen: false,
                  status: CardStatus.active,
                  creditLimit: 500000.0,
                  currentBalance: 20000.0,
                  interestRate: 1.5,
                  dueDate: DateTime.now().add(const Duration(days: 20)),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                height: 60,
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.surfaceCard,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.directions_car_filled,
                      color: AppColors.champagneGold,
                    ),
                    const SizedBox(width: 8),
                    const Text('To Activate card go to', style: TextStyle(color: Colors.white70)),
                    const Spacer(),
                    TextButton(
                      onPressed: () => context.push('/card-delivery-activation-screen'),
                      child: const Text(
                        'Setting',
                        style: TextStyle(
                          color: AppColors.accentGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const CreditFacilityTrackerWidget(),
              const SizedBox(height: 20),
              const CreditRepaymentCard(),
              const SizedBox(height: 20),
              const SpendingArchitectureWidget(),
              const SizedBox(height: 20),
              const CreditCardTransactionHistory(),
            ],
          ),
        ),
      ),
    );
  }
}
