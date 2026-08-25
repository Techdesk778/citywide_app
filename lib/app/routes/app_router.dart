
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/presentation/pages/auth_page.dart';
import '../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_screen_central.dart';
import '../../features/home/presentation/pages/dashboard.dart';

GoRouter createRouter(SharedPreferences prefs) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const AuthPage(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const Dashboard(),
      ),
    ],
    redirect: (context, state) {
      final bool onboardingDone = prefs.getBool('onboarding_complete') ?? false;
      final bool isGoingToOnboarding = state.matchedLocation == '/onboarding';

      if (!onboardingDone) {
        return isGoingToOnboarding ? null : '/onboarding';
      }

      if (onboardingDone && isGoingToOnboarding) {
        return '/';
      }

      return null;
    },
  );
}