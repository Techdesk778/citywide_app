import 'package:flutter/material.dart';

class SpendingArchitectureWidget extends StatefulWidget {
  const SpendingArchitectureWidget({Key? key}) : super(key: key);

  @override
  State<SpendingArchitectureWidget> createState() => _SpendingArchitectureWidgetState();
}

class _SpendingArchitectureWidgetState extends State<SpendingArchitectureWidget> {
  // State variables for interactive controls
  double _spendingGuard = 500000.0;
  bool _onlineWebTransactions = true;
  bool _atmCashAdvance = true;
  bool _internationalSpends = false;
  bool _freezePhysicalCard = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0B0F19), // Dark background container
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF1F2937)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Title & Settings Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Spending Architecture',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Customize limits and security barriers',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF132A33),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFF00E5FF).withOpacity(0.3),
                    ),
                  ),
                  child: const Icon(
                    Icons.tune,
                    color: Color(0xFF00E5FF),
                    size: 18,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Monthly Spending Guard Slider Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0B0F19),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Slider Header: Title & Dynamic Amount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Monthly Spending Guard',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₦${_spendingGuard.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}',
                        style: const TextStyle(
                          color: Color(0xFF00E5FF),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Monospace',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Custom Slider Widget
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: const Color(0xFF00E5FF),
                      inactiveTrackColor: const Color(0xFF1F2937),
                      thumbColor: const Color(0xFF00E5FF),
                      overlayColor: const Color(0xFF00E5FF).withOpacity(0.2),
                      trackHeight: 6,
                      thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                    ),
                    child: Slider(
                      value: _spendingGuard,
                      min: 100000.0,
                      max: 1500000.0,
                      onChanged: (value) {
                        setState(() {
                          _spendingGuard = value;
                        });
                      },
                    ),
                  ),

                  // Min and Max Limits Footer Row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Min: ₦100k',
                          style: TextStyle(
                            color: Color(0xFF9CA3AF),
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          'Facility Max: ₦1.5M',
                          style: TextStyle(
                            color: Color(0xFF9CA3AF),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Toggle Item 1: Online Web Transactions
            _buildSecurityToggleTile(
              icon: Icons.language,
              title: 'Online Web Transactions',
              subtitle: 'Secured by 3D OTP',
              value: _onlineWebTransactions,
              onChanged: (val) => setState(() => _onlineWebTransactions = val),
            ),

            const SizedBox(height: 10),

            // Toggle Item 2: ATM Cash Advance
            _buildSecurityToggleTile(
              icon: Icons.local_atm,
              title: 'ATM Cash Advance',
              subtitle: 'Capped at ₦100,000 / day',
              value: _atmCashAdvance,
              onChanged: (val) => setState(() => _atmCashAdvance = val),
            ),

            const SizedBox(height: 10),

            // Toggle Item 3: International Spends (FX)
            _buildSecurityToggleTile(
              icon: Icons.public_off,
              title: 'International Spends (FX)',
              subtitle: 'Off (Protects from DCC conversions)',
              value: _internationalSpends,
              onChanged: (val) => setState(() => _internationalSpends = val),
            ),

            const SizedBox(height: 10),

            // Toggle Item 4: Freeze Physical Card (Custom warning color theme)
            _buildSecurityToggleTile(
              icon: Icons.ac_unit,
              title: 'Freeze Physical Card',
              subtitle: 'Instant one-tap security lock',
              value: _freezePhysicalCard,
              onChanged: (val) => setState(() => _freezePhysicalCard = val),
              isDestructive: true,
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Switch Tile Builder
  Widget _buildSecurityToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool isDestructive = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDestructive ? const Color(0xFF241619) : const Color(0xFF0B0F19),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDestructive ? const Color(0xFF582329) : const Color(0xFF1E293B),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDestructive ? const Color(0xFF3B1E22) : const Color(0xFF132A33),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: isDestructive ? const Color(0xFFF87171) : const Color(0xFF00E5FF),
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF9CA3AF),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.black,
            activeTrackColor: const Color(0xFF00E5FF),
            inactiveThumbColor: const Color(0xFF9CA3AF),
            inactiveTrackColor: const Color(0xFF1F2937),
          ),
        ],
      ),
    );
  }
}