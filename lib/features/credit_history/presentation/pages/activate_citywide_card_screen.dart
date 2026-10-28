import 'package:citywide_dev/core/widgets/reusable_card_pin_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ActivateCitywideCardScreen extends StatefulWidget {
  const ActivateCitywideCardScreen({super.key});

  @override
  State<ActivateCitywideCardScreen> createState() =>
      _ActivateCitywideCardScreenState();
}

class _ActivateCitywideCardScreenState
    extends State<ActivateCitywideCardScreen> {
  final TextEditingController _last4Controller =
      TextEditingController(text: '8824');
  final TextEditingController _cvvController =
      TextEditingController(text: '882');

  @override
  void dispose() {
    _last4Controller.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0F19),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        title: const Text('Activate Card PIN', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProgressStepper(),
              const SizedBox(height: 16),
              _buildLogisticsStatusBanner(),
              const SizedBox(height: 16),
              _buildCardCredentialsCard(),
              const SizedBox(height: 16),
              ReusableCardPinWidget(
                title: 'Create 4-Digit Card PIN',
                subtitle: 'Used for POS, ATM, and global taps. Authorized via Tier-1 HSM Vault.',
                onPinCompleted: (pin) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Card PIN created and encrypted!')),
                  );
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Credit Card Activated Successfully!')),
                    );
                    context.push('/credit-utilization-page');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF52F3DB),
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Activate Card & Return to Portfolio',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressStepper() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1F2937)),
      ),
      child: Row(
        children: [
          _buildStepCircle(
            icon: Icons.check,
            label: 'Approved',
            isCompleted: true,
          ),
          _buildStepLine(isCompleted: true),
          _buildStepCircle(
            icon: Icons.check,
            label: 'Address',
            isCompleted: true,
          ),
          _buildStepLine(isCompleted: true),
          _buildStepCircle(
            icon: Icons.electric_bolt,
            label: 'Activate',
            isCompleted: false,
            isCurrent: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStepCircle({
    required IconData icon,
    required String label,
    required bool isCompleted,
    bool isCurrent = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isCompleted || isCurrent
                ? const Color(0xFF52F3DB)
                : const Color(0xFF1F2937),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 18,
            color: isCompleted || isCurrent ? Colors.black : const Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: isCompleted || isCurrent
                ? const Color(0xFF52F3DB)
                : const Color(0xFF6B7280),
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine({required bool isCompleted}) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 18, left: 6, right: 6),
        color: isCompleted ? const Color(0xFF52F3DB) : const Color(0xFF1F2937),
      ),
    );
  }

  Widget _buildLogisticsStatusBanner() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1F2937)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF52F3DB),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'PHYSICAL CARD DELIVERED',
                style: TextStyle(
                  color: Color(0xFF52F3DB),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0F19),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'GIG LOGISTICS',
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardCredentialsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1F2937)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Verify Physical Card Credentials', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: TextField(
                  controller: _last4Controller,
                  style: const TextStyle(color: Color(0xFF52F3DB), fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(
                    labelText: 'Last 4 Digits',
                    labelStyle: TextStyle(color: Colors.white54, fontSize: 12),
                    filled: true,
                    fillColor: Color(0xFF0B0F19),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: TextField(
                  controller: _cvvController,
                  obscureText: true,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  decoration: const InputDecoration(
                    labelText: 'CVV',
                    labelStyle: TextStyle(color: Colors.white54, fontSize: 12),
                    filled: true,
                    fillColor: Color(0xFF0B0F19),
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
