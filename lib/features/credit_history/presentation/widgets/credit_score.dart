import 'dart:math' as math;
import 'package:flutter/material.dart';

class CreditScoreWidget extends StatelessWidget {
  const CreditScoreWidget({Key? key}) : super(key: key);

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
          children: [
            // Header Row: Sovereign Tier & Points Gained
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: const [
                    Icon(
                      Icons.military_tech_outlined,
                      color: Color(0xFFFACC15), // Gold badge color
                      size: 18,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'SOVEREIGN TIER',
                      style: TextStyle(
                        color: Color(0xFFFACC15),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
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
                        Icons.arrow_upward,
                        color: Color(0xFF00E5FF),
                        size: 12,
                      ),
                      SizedBox(width: 4),
                      Text(
                        '+24 pts this cycle',
                        style: TextStyle(
                          color: Color(0xFF00E5FF),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Semi-Circular Gauge & Score Display
            SizedBox(
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Custom Paint for the Gradient Arc Gauge
                  CustomPaint(
                    size: const Size(260, 160),
                    painter: CreditArcPainter(),
                  ),
                  // Score Content Positioned in the Center
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 35),
                      const Text(
                        '748',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 52,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'CRC  •  VERY GOOD  /  PRIME',
                        style: TextStyle(
                          color: const Color(0xFF00E5FF),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Score Ranges Segmented Bars Indicator
            Row(
              children: const [
                Expanded(child: _RangeSegment(label: '300-499', subLabel: 'Poor', isActive: false, color: Color(0xFF3B82F6))),
                SizedBox(width: 6),
                Expanded(child: _RangeSegment(label: '500-649', subLabel: 'Fair', isActive: false, color: Color(0xFF6366F1))),
                SizedBox(width: 6),
                Expanded(child: _RangeSegment(label: '650-749', subLabel: 'Good', isActive: true, color: Color(0xFF00E5FF))),
                SizedBox(width: 6),
                Expanded(child: _RangeSegment(label: '750-850', subLabel: 'Excellent', isActive: false, color: Color(0xFFFACC15))),
              ],
            ),

            const SizedBox(height: 20),

            // CRC Credit Bureau ID Footer Box
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFF0B0F19),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFF1E293B)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'CRC Credit Bureau ID',
                    style: TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    'NG-CRC-9844-A2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontFamily: 'Monospace',
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for the Gradient Arc and Marker
class CreditArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = math.min(size.width / 2, size.height) - 10;

    // Background track arc
    final backgroundPaint = Paint()
      ..color = const Color(0xFF1F2937)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      math.pi,
      math.pi,
      false,
      backgroundPaint,
    );

    // Gradient Arc representing score fill (~80% progress for 748)
    final rect = Rect.fromCircle(center: center, radius: radius);
    final gradient = const SweepGradient(
      startAngle: math.pi,
      endAngle: math.pi * 2,
      colors: [
        Color(0xFFA855F7), // Purple
        Color(0xFF3B82F6), // Blue
        Color(0xFF00E5FF), // Cyan
        Color(0xFFFACC15), // Yellow/Gold
      ],
      stops: [0.0, 0.33, 0.66, 1.0],
    );

    final foregroundPaint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round;

    // Draw active score arc (approx 83% filled to match visual position)
    const sweepAngle = math.pi * 0.83;
    canvas.drawArc(rect, math.pi, sweepAngle, false, foregroundPaint);

    // Draw Indicator Selector Knob on the arc tip
    final angle = math.pi + sweepAngle;
    final knobOffset = Offset(
      center.dx + radius * math.cos(angle),
      center.dy + radius * math.sin(angle),
    );

    // Outer white/cyan glow ring
    final knobPaint = Paint()
      ..color = const Color(0xFF00E5FF)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(knobOffset, 7, knobPaint);

    // Inner dark circle hole for the knob ring effect
    final innerKnobPaint = Paint()
      ..color = const Color(0xFF111827)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(knobOffset, 3.5, innerKnobPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Range Segment Sub-widget
class _RangeSegment extends StatelessWidget {
  final String label;
  final String subLabel;
  final bool isActive;
  final Color color;

  const _RangeSegment({
    required this.label,
    required this.subLabel,
    required this.isActive,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Segment Bar Line
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: isActive ? color : const Color(0xFF1F2937),
            borderRadius: BorderRadius.circular(2),
            boxShadow: isActive
                ? [BoxShadow(color: color.withOpacity(0.4), blurRadius: 6, spreadRadius: 1)]
                : [],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : const Color(0xFF6B7280),
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          subLabel,
          style: TextStyle(
            color: isActive ? color : const Color(0xFF6B7280),
            fontSize: 11,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}