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
import '../../../features/notification/presentation/pages/notification_page.dart';
import '../../../features/cards/presentation/pages/cards_page.dart';
import '../../../features/transfers/presentation/pages/transfer_citywide.dart';
import '../../../features/transfers/presentation/pages/transfer_confirm_page.dart';
import '../../../features/transfers/presentation/pages/transfer_success_page.dart';
import '../../../features/transactions/presentation/pages/transactions_page.dart';
import '../../../features/transactions/presentation/pages/transaction_details_page.dart';
import '../../../features/profile/presentation/pages/profile_page.dart';
import '../../../features/credit_history/presentation/pages/dasboard_credit_analysis.dart';
import '../../../features/credit_history/presentation/pages/credit_analytic_page.dart';
import '../../../features/credit_history/presentation/pages/confirm_delivery_address_page.dart';
import '../../../features/credit_history/presentation/pages/credit_utilization_page.dart';
import '../../../features/credit_history/presentation/pages/card_delivery_activation_screen.dart';
import '../../../features/credit_history/presentation/pages/activate_citywide_card_screen.dart';

import '../../../features/kyc_verification/presentation/pages/kyc_dashboard_page.dart';
import '../../../features/kyc_verification/presentation/pages/bvn_verification_page.dart';
import '../../../features/kyc_verification/presentation/pages/liveness_detection_page.dart';
import '../../../features/kyc_verification/presentation/pages/document_upload_page.dart';
import '../../../features/kyc_verification/presentation/pages/address_verification_page.dart';

import '../../../features/ajo/presentation/pages/ajo_home_page.dart';
import '../../../features/ajo/presentation/pages/select_contribution_type_page.dart';
import '../../../features/ajo/presentation/pages/create_thrift_page.dart';
import '../../../features/ajo/presentation/pages/create_cooperative_page.dart';
import '../../../features/ajo/presentation/pages/thrift_dashboard_page.dart';
import '../../../features/ajo/presentation/pages/cooperative_dashboard_page.dart';

import '../../../features/escrow/presentation/pages/escrow_home_page.dart';
import '../../../features/escrow/presentation/pages/local_escrow_page.dart';
import '../../../features/escrow/presentation/pages/international_escrow_page.dart';
import '../../../features/escrow/presentation/pages/escrow_details_page.dart';

import '../../../features/more/presentation/pages/more_features_page.dart';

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
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/credit-history',
        builder: (context, state) => const CreditAnalyticPage(),
      ),
      GoRoute(
        path: '/credit-analytic-page',
        builder: (context, state) => const CreditAnalyticPage(),
      ),
      GoRoute(
        path: '/confirm-delivery-address-page',
        builder: (context, state) => const ConfirmDeliveryAddressPage(),
      ),
      GoRoute(
        path: '/credit-utilization-page',
        builder: (context, state) => const CreditUtilizationPage(),
      ),
      GoRoute(
        path: '/card-delivery-activation-screen',
        builder: (context, state) => const CardDeliveryActivationScreen(),
      ),
      GoRoute(
        path: '/activate-citywide-card-screen',
        builder: (context, state) => const ActivateCitywideCardScreen(),
      ),
      GoRoute(
        path: '/credit-history/dashboard-analysis',
        builder: (context, state) => const DashboardCreditAnalysis(),
      ),
      GoRoute(
        path: '/cards',
        builder: (context, state) => const CardsPage(),
      ),
      GoRoute(
        path: '/transfers',
        builder: (context, state) => const TransferCitywide(),
      ),
      GoRoute(
        path: '/transfer-confirm',
        builder: (context, state) => const TransferConfirmPage(),
      ),
      GoRoute(
        path: '/transfer-success',
        builder: (context, state) => const TransferSuccessPage(),
      ),
      GoRoute(
        path: '/transactions',
        builder: (context, state) => const TransactionsPage(),
      ),
      GoRoute(
        path: '/transaction-details',
        builder: (context, state) {
          final txId = state.extra as String;
          return TransactionDetailsPage(transactionId: txId);
        },
      ),
      GoRoute(
        path: '/kyc',
        builder: (context, state) => const KYCDashboardPage(),
      ),
      GoRoute(
        path: '/kyc/bvn',
        builder: (context, state) => const BvnVerificationPage(),
      ),
      GoRoute(
        path: '/kyc/liveness',
        builder: (context, state) => const LivenessDetectionPage(),
      ),
      GoRoute(
        path: '/kyc/documents',
        builder: (context, state) => const DocumentUploadPage(),
      ),
      GoRoute(
        path: '/kyc/address',
        builder: (context, state) => const AddressVerificationPage(),
      ),
      GoRoute(
        path: '/ajo',
        builder: (context, state) => const AjoHomePage(),
      ),
      GoRoute(
        path: '/ajo/select-type',
        builder: (context, state) => const SelectContributionTypePage(),
      ),
      GoRoute(
        path: '/ajo/create-thrift',
        builder: (context, state) => const CreateThriftPage(),
      ),
      GoRoute(
        path: '/ajo/create-coop',
        builder: (context, state) => const CreateCooperativePage(),
      ),
      GoRoute(
        path: '/ajo/thrift-dashboard',
        builder: (context, state) => const ThriftDashboardPage(),
      ),
      GoRoute(
        path: '/ajo/coop-dashboard',
        builder: (context, state) => const CooperativeDashboardPage(),
      ),
      GoRoute(
        path: '/escrow',
        builder: (context, state) => const EscrowHomePage(),
      ),
      GoRoute(
        path: '/escrow/local',
        builder: (context, state) => const LocalEscrowPage(),
      ),
      GoRoute(
        path: '/escrow/international',
        builder: (context, state) => const InternationalEscrowPage(),
      ),
      GoRoute(
        path: '/escrow/details',
        builder: (context, state) => const EscrowDetailsPage(),
      ),
      GoRoute(
        path: '/more',
        builder: (context, state) => const MoreFeaturesPage(),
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
