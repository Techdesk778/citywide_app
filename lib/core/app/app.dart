import 'package:citywide_dev/core/security/widgets/blurred_screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../init_dependencies.dart';
import 'routes/app_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/account/presentation/bloc/account_bloc.dart';
import '../../features/onboarding/bloc/onboarding_bloc.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';
import '../../features/notification/presentation/bloc/notification_bloc.dart';
import '../../features/cards/presentation/bloc/cards_list/card_list_bloc.dart';
import '../../features/transfers/presentation/bloc/transfer_flow/transfer_flow_bloc.dart';
import '../../features/transfers/presentation/bloc/beneficiary/beneficiary_bloc.dart';
import '../../features/profile/presentation/bloc/profile_bloc.dart';
import '../../features/kyc_verification/presentation/bloc/kyc_bloc.dart';
import '../../features/profile/presentation/bloc/security/security_bloc.dart';
import '../../features/transactions/presentation/bloc/transactions_bloc.dart';
import '../../features/credit_history/presentation/bloc/credit_history_bloc.dart';
import '../../features/ajo/presentation/bloc/ajo_bloc.dart';
import '../../features/escrow/presentation/bloc/escrow_bloc.dart';
import '../../features/more/presentation/bloc/more_bloc.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = serviceLocator<AuthBloc>();
    final sharedPrefs = serviceLocator<SharedPreferences>();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: authBloc),
        BlocProvider(
          create: (context) => serviceLocator<AccountBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<OnboardingBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<HomeBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<NotificationBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<CardsListBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<TransferFlowBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<BeneficiaryBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<ProfileBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<KYCBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<SecurityBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<TransactionsBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<CreditHistoryBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<AjoBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<EscrowBloc>(),
        ),
        BlocProvider(
          create: (context) => serviceLocator<MoreBloc>(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'City Wide',
        builder: (context, child) {
          return BlurredScreenWrapper(
            child: child ?? const SizedBox.shrink(),
          );
        },
        routerConfig: createRouter(sharedPrefs, authBloc),
      ),
    );
  }
}
