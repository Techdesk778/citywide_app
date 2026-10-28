import 'package:flutter/material.dart';

class BatteryWidget extends StatelessWidget {
  final int percentage;
  final EdgeInsetsGeometry padding;

  const BatteryWidget({
    super.key,
    required this.percentage,
    this.padding = const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
  });

  @override
  Widget build(BuildContext context) {
    final color = _getBatteryColor(percentage);

    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: const Color(0xFF1B2234),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$percentage%',
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 3,
                decoration: BoxDecoration(
                  border: Border.all(color: color, width: 1.5),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(height: 2),
              Container(
                width: 18,
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  border: Border.all(color: color, width: 1.5),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Column(
                  children: List.generate(4, (index) {
                    int segmentThreshold = (4 - index) * 25;
                    bool isActive = percentage >= segmentThreshold;

                    return Container(
                      height: 4,
                      margin: const EdgeInsets.symmetric(vertical: 1),
                      decoration: BoxDecoration(
                        color: isActive ? _getSegmentColor(index) : Colors.transparent,
                        borderRadius: BorderRadius.circular(1),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getBatteryColor(int level) {
    if (level > 60) return const Color(0xFF2ECC71);
    if (level > 30) return const Color(0xFFF1C40F);
    return const Color(0xFFE74C3C);
  }

  Color _getSegmentColor(int index) {
    switch (index) {
      case 0:
        return const Color(0xFF2ECC71);
      case 1:
      case 2:
        return const Color(0xFFF1C40F);
      case 3:
      default:
        return const Color(0xFFE74C3C);
    }
  }
}
