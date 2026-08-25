import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'config/firebase_options.dart';
import 'app/routes/app_router.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/presentation/cubits/auth_cubit.dart';
import 'features/onboarding/cubit/onboarding_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();
  const secureStorage = FlutterSecureStorage();

  // Initialize Repository
  final authRepository = AuthRepositoryImpl(
    secureStorage: secureStorage,
  );

  runApp(MyApp(
    prefs: prefs,
    authRepository: authRepository,
  ));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final AuthRepositoryImpl authRepository;

  const MyApp({
    super.key,
    required this.prefs,
    required this.authRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(authRepository: authRepository),
        ),
        BlocProvider(
          create: (context) => OnboardingCubit(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'City Wide',
        routerConfig: createRouter(prefs),
      ),
    );
  }
}