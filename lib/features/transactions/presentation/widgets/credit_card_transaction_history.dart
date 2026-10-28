import 'package:flutter/material.dart';

class CreditCardTransactionHistory extends StatelessWidget {
  const CreditCardTransactionHistory({Key? key}) : super(key: key);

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
            // Header Row: Title & Early Clearing Badge
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Transaction History',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Lastest spending history',
                      style: TextStyle(
                        color: Color(0xFF9CA3AF),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF132A33),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF00E5FF).withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    children: const [
                      Icon(
                        Icons.trending_up,
                        color: Color(0xFF00E5FF),
                        size: 14,
                      ),
                      SizedBox(width: 4),

                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Transaction Item 1: Shoprite Lekki
            _buildTransactionTile(
              icon: Icons.shopping_cart_outlined,
              iconColor: const Color(0xFF00E5FF),
              iconBgColor: const Color(0xFF132A33),
              title: 'Shoprite Lekki',
              subtitle: 'Groceries • Card POS',
              amount: '-₦35,400.00',
              util: 'Util: +2.3%',
            ),

            const SizedBox(height: 12),

            // Transaction Item 2: Netflix Premium
            _buildTransactionTile(
              icon: Icons.tv_outlined,
              iconColor: const Color(0xFFA855F7),
              iconBgColor: const Color(0xFF231934),
              title: 'Netflix Premium',
              subtitle: 'Digital Recurring • Online Web',
              amount: '-₦4,500.00',
              util: 'Util: +0.3%',
            ),

            const SizedBox(height: 12),

            // Transaction Item 3: TotalEnergies Marina
            _buildTransactionTile(
              icon: Icons.local_gas_station_outlined,
              iconColor: const Color(0xFFFACC15),
              iconBgColor: const Color(0xFF262111),
              title: 'TotalEnergies Marina',
              subtitle: 'Automotive Fuel • Contactless',
              amount: '-₦25,000.00',
              util: 'Util: +1.6%',
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Transaction Row Builder
  Widget _buildTransactionTile({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String title,
    required String subtitle,
    required String amount,
    required String util,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0B0F19),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF1E293B)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left: Icon + Title & Subtitle
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 20,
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
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 11,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // Right: Amount & Bureau Utilisation telemetry impact
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Monospace',
                ),
              ),
              const SizedBox(height: 3),
              Text(
                util,
                style: const TextStyle(
                  color: Color(0xFF00E5FF),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Monospace',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}