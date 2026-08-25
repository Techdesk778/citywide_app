import 'package:flutter/material.dart';

class DotLine extends StatelessWidget {
  final int itemCount;
  final int currentIndex;
  final Color activeColor;
  final Color inactiveColor;

  const DotLine({
    super.key,
    required this.itemCount,
    required this.currentIndex,
    this.activeColor = Colors.blue,
    this.inactiveColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
            (index) {
          final isSelected = index == currentIndex;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4.0),
            height: 8.0,
            width: isSelected ? 24.0 : 8.0,
            decoration: BoxDecoration(
              color: isSelected ? activeColor : inactiveColor.withOpacity(0.4),
              borderRadius: BorderRadius.circular(4.0),
            ),
          );
        },
      ),
    );
  }
}