import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/widgets/reusable_card_pin_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CardDeliveryActivationScreen extends StatefulWidget {
  const CardDeliveryActivationScreen({super.key});

  @override
  State<CardDeliveryActivationScreen> createState() =>
      _CardDeliveryActivationScreenState();
}

class _CardDeliveryActivationScreenState
    extends State<CardDeliveryActivationScreen> {
  bool _isCardDeliveredConfirmed = true;

  void _showPinActivationSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.deepMidnight,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(bottomSheetContext).viewInsets.bottom + 20,
          top: 20,
          left: 16,
          right: 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ReusableCardPinWidget(
                title: 'Set 4-Digit Credit Card PIN',
                subtitle: 'Authorized via Citywide HSM 256-Bit Encrypted Security Vault',
                onPinCompleted: (pin) {
                  Navigator.of(bottomSheetContext).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Credit Card Activated & 4-Digit PIN Set Successfully!')),
                  );
                  context.push('/credit-utilization-page');
                },
              ),
            ],
          ),
        ),
      ),
    );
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
        title: const Text('Activate Credit Card', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              _buildProgressStepper(),
              const SizedBox(height: 16),
              _buildLogisticsStatusBanner(),
              const SizedBox(height: 16),
              _buildDeliveryDetailsCard(),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _isCardDeliveredConfirmed ? () => _showPinActivationSheet(context) : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF52F3DB),
                    disabledBackgroundColor: const Color(0xFF1F2937),
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_outline, size: 18),
                      SizedBox(width: 8),
                      Text(
                        'Click Here to Activate Card',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2.0),
                    child: Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF52F3DB),
                      size: 14,
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Instant activation unlocks your ₦1,500,000 revolving credit limit and card hub security controls.',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 11,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Report submitted to GIG Logistics support.')),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.warning_amber_rounded,
                      color: Color(0xFF9CA3AF),
                      size: 14,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Card not delivered or damaged envelope? Report issue',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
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
            icon: Icons.local_shipping,
            label: 'Delivered',
            isCompleted: true,
          ),
          _buildStepLine(isCompleted: false),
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
                'DELIVERED VIA GIG LOGISTI...',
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
              '#KRD-GIG-7729-LG',
              style: TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 10,
                fontFamily: 'Monospace',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF1F2937)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0F19),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF241E11),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFFFACC15),
                        size: 16,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tamper-Proof Seal Intact',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Bureau Verified Packaging',
                          style: TextStyle(
                            color: Color(0xFFFACC15),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(
                  Icons.lock_outline,
                  color: Color(0xFF52F3DB),
                  size: 18,
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0B0F19),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF1E293B)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isCardDeliveredConfirmed = !_isCardDeliveredConfirmed;
                    });
                  },
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: _isCardDeliveredConfirmed
                          ? const Color(0xFF52F3DB)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: _isCardDeliveredConfirmed
                            ? const Color(0xFF52F3DB)
                            : const Color(0xFF4B5563),
                      ),
                    ),
                    child: _isCardDeliveredConfirmed
                        ? const Icon(
                      Icons.check,
                      color: Colors.black,
                      size: 16,
                    )
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Confirm card has been delivered',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'I confirm receipt of the sealed, untampered physical Citywide Sovereign Titanium card at my registered Lekki Phase 1 address.',
                        style: TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          _buildInfoRow('Courier Partner', 'GIG Secure Armored', isTruck: true),
          const SizedBox(height: 8),
          _buildInfoRow('Received By', 'Babajide Adeyemi'),
          const SizedBox(height: 8),
          _buildInfoRow('Handover Time', 'Today, 11:42 AM', isHighlightedTime: true),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      String label,
      String value, {
        bool isTruck = false,
        bool isHighlightedTime = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF9CA3AF),
            fontSize: 11,
          ),
        ),
        Row(
          children: [
            if (isTruck) ...[
              const Icon(
                Icons.local_shipping_outlined,
                color: Color(0xFF52F3DB),
                size: 14,
              ),
              const SizedBox(width: 4),
            ],
            Text(
              value,
              style: TextStyle(
                color: isHighlightedTime ? const Color(0xFF52F3DB) : Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
                fontFamily: isHighlightedTime ? 'Monospace' : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
