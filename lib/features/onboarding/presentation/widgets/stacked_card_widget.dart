import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../data/onboarding_model.dart';

class StackedCardsWidget extends StatelessWidget {
  final OnboardingItem item;
  final bool isPageTwo;

  /// Control the rotation of the top card on Page 2 in degrees (e.g., -5.0, 10.0, 0.0)
  final double pageTwoRotationDegrees;

  /// Control the rotation of the bottom card on Page 2 in degrees
  final double pageTwoBottomCardRotationDegrees;

  const StackedCardsWidget({
    super.key,
    required this.item,
    this.isPageTwo = false,
    this.pageTwoRotationDegrees = 12,
    this.pageTwoBottomCardRotationDegrees = -16,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      height: 380, // Height expanded so top edges stay fully visible
      width: double.infinity,
      child: OverflowBox(
        minWidth: screenWidth,
        maxWidth: screenWidth,
        alignment: Alignment.center,
        child: Stack(
          alignment: Alignment.center,
          children: isPageTwo
              ? _buildPageTwoLayout(screenWidth)
              : _buildPageOneLayout(screenWidth),
        ),
      ),
    );
  }

  // Page 1 Layout: Straight, edge-to-edge stacked cards
  List<Widget> _buildPageOneLayout(double screenWidth) {
    return [
      // Background Card (Top)
      Transform.translate(
        offset: const Offset(0, -15),
        child: SizedBox(
          width: screenWidth,
          child: Image.asset(
            item.secondaryImage,
            width: screenWidth,
            fit: BoxFit.cover,
          ),
        ),
      ),

      // Foreground Card (Bottom)
      Transform.translate(
        offset: const Offset(0, 45),
        child: SizedBox(
          width: screenWidth,
          child: Image.asset(
            item.primaryImage,
            width: screenWidth,
            fit: BoxFit.cover,
          ),
        ),
      ),
    ];
  }

  // Page 2 Layout: Customizable rotation angles & edge-to-edge full width
  List<Widget> _buildPageTwoLayout(double screenWidth) {
    final topAngleRadians = pageTwoRotationDegrees * (math.pi / 180);
    final bottomAngleRadians = pageTwoBottomCardRotationDegrees * (math.pi / 180);

    return [
      // Top / Background Card (Primary Image)
      Transform.translate(
        offset: const Offset(0, -15),
        child: Transform.rotate(
          angle: topAngleRadians,
          child: SizedBox(
            width: screenWidth,
            child: Image.asset(
              item.primaryImage,
              width: screenWidth,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),

      // Bottom / Foreground Card (Secondary Image)
      Transform.translate(
        offset: const Offset(0, 45),
        child: Transform.rotate(
          angle: bottomAngleRadians,
          child: SizedBox(
            width: screenWidth,
            child: Image.asset(
              item.secondaryImage,
              width: screenWidth,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    ];
  }
}