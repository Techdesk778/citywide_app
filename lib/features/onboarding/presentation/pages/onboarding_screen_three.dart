import 'package:citywide_dev/features/onboarding/data/onboarding_model.dart';
import 'package:citywide_dev/features/onboarding/presentation/widgets/dot_line.dart';
import 'package:citywide_dev/features/onboarding/presentation/widgets/stacked_card_widget.dart';
import 'package:flutter/material.dart';
import '../widgets/onboarding_text.dart';

class OnboardingPageThree extends StatelessWidget {
  final OnboardingItem item;
  final int itemCount;
  final int currentIndex;

  const OnboardingPageThree({
    super.key,
    required this.item,
    required this.itemCount,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 12,),
          Container(
            height: 400,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black,
                  Colors.white30,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          const Spacer(),
          DotLine(
            itemCount: itemCount,
            currentIndex: currentIndex,
          ),
          const Spacer(),
          OnboardingText(
            title: item.title,
            description: item.description,
            showHeartIcon: true, // Keeping your heart icon feature
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}