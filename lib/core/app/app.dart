import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../init_dependencies.dart';
import 'routes/app_router.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/account/presentation/bloc/account_bloc.dart';
import '../../features/onboarding/bloc/onboarding_bloc.dart';
import '../../features/home/presentation/bloc/home_bloc.dart';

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
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'City Wide',
        routerConfig: createRouter(sharedPrefs, authBloc),
      ),
    );
  }
}
