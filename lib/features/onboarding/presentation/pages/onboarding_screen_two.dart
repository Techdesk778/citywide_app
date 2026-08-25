import 'package:citywide_dev/features/onboarding/data/onboarding_model.dart';
import 'package:citywide_dev/features/onboarding/presentation/widgets/dot_line.dart';
import 'package:citywide_dev/features/onboarding/presentation/widgets/stacked_card_widget.dart';
import 'package:flutter/material.dart';
import '../widgets/onboarding_text.dart';

class OnboardingPageTwo extends StatelessWidget {
  final OnboardingItem item;
  final int itemCount;
  final int currentIndex;

  const OnboardingPageTwo({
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
          const Spacer(),
          StackedCardsWidget(
            item: item,
            isPageTwo: true,
          ),
          const SizedBox(height: 16),
          DotLine(
            itemCount: itemCount,
            currentIndex: currentIndex,
          ),
          const Spacer(),
          OnboardingText(
            title: item.title,
            description: item.description,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}