
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../../features/auth/presentation/bloc/auth_state.dart';
import '../../../features/auth/presentation/pages/auth_page.dart';
import '../../../features/auth/presentation/pages/forgot_password_page.dart';
import '../../../features/onboarding/presentation/pages/onboarding_screen_central.dart';
import '../../../features/home/presentation/pages/dashboard.dart';

GoRouter createRouter(SharedPreferences prefs, AuthBloc authBloc) {
  return GoRouter(
    initialLocation: '/',
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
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
      final bool isAuthenticated = authBloc.state is Authenticated;
      final bool isAuthPage = state.matchedLocation == '/';
      final bool isForgotPasswordPage = state.matchedLocation == '/forgot-password';

      // 1. Force Onboarding if not done
      if (!onboardingDone) {
        return isGoingToOnboarding ? null : '/onboarding';
      }

      // 2. Prevent Onboarding if already done
      if (onboardingDone && isGoingToOnboarding) {
        return '/';
      }

      // 3. Auth Guard: If NOT authenticated, only allow Auth and Forgot Password pages
      if (!isAuthenticated && !isAuthPage && !isForgotPasswordPage) {
        return '/';
      }

      // 4. Redirect to Home if already authenticated and trying to access Auth page
      if (isAuthenticated && isAuthPage) {
        return '/home';
      }

      return null;
    },
  );
}

// Utility to convert Bloc stream to Listenable for GoRouter
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((dynamic _) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}