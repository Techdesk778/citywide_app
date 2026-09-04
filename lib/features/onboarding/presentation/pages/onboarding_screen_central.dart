import 'package:citywide_dev/core/theme/app_colors.dart';
import 'package:citywide_dev/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../bloc/onboarding_bloc.dart';
import '../../bloc/onboarding_event.dart';
import '../../bloc/onboarding_state.dart';
import '../../data/onboarding_model.dart';
import '../widgets/next.dart';
import 'onboarding_screen_one.dart';
import 'onboarding_screen_three.dart';
import 'onboarding_screen_two.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final res = Responsive.of(context);

    return Scaffold(
      backgroundColor: AppColors.deepMidnight,
      body: BlocConsumer<OnboardingBloc, OnboardingState>(
        listener: (context, state) {
          if (_pageController.hasClients &&
              _pageController.page?.round() != state.currentIndex) {
            _pageController.animateToPage(
              state.currentIndex,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          }
        },
        builder: (context, state) {
          final items = OnboardingItem.items;

          final List<Widget> pages = [
            OnboardingPageOne(
              item: items[0],
              itemCount: items.length,
              currentIndex: state.currentIndex,
            ),
            OnboardingPageTwo(
              item: items[1],
              itemCount: items.length,
              currentIndex: state.currentIndex,
            ),
            OnboardingPageThree(
              item: items[2],
              itemCount: items.length,
              currentIndex: state.currentIndex,
            ),
          ];

          return SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: res.maxContentWidth),
                child: Column(
                  children: [
                    Expanded(
                      child: PageView(
                        controller: _pageController,
                        onPageChanged: (index) {
                          context.read<OnboardingBloc>().add(PageChanged(index));
                        },
                        children: pages,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(res.setSpacing(24.0)),
                      child: Next(
                        text: state.isLastPage ? 'Get Started' : 'Next',
                        onTap: () async {
                          if (state.isLastPage) {
                            // Persist onboarding status
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.setBool('onboarding_complete', true);

                            if (context.mounted) {
                              context.go('/');
                            }
                          } else {
                            context.read<OnboardingBloc>().add(NextStepRequested());
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}