import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/security/security_service.dart';

import 'features/account/data/datasources/account_local_data_source.dart';
import 'features/account/data/datasources/account_remote_data_source.dart';
import 'features/account/data/repositories/account_repository_impl.dart' as account_repo_impl;
import 'features/account/domain/repositories/account_repository.dart' as account_domain;
import 'features/account/domain/usecases/get_account_balance.dart';
import 'features/account/presentation/bloc/account_bloc.dart';

import 'features/auth/data/datasources/auth_api_data_source.dart';
import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repo/auth_repository.dart';
import 'features/auth/domain/usecases/get_auth_state_changes_usecase.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/logout_usecase.dart';
import 'features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'features/auth/domain/usecases/sign_up_usecase.dart';
import 'features/auth/domain/usecases/update_profile_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

import 'features/home/presentation/bloc/home_bloc.dart';
import 'features/onboarding/bloc/onboarding_bloc.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  // Core
  final prefs = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton(() => prefs);
  serviceLocator.registerLazySingleton(() => const FlutterSecureStorage());
  serviceLocator.registerLazySingleton(() => Dio());
  serviceLocator.registerLazySingleton(() => DioClient(serviceLocator()));
  serviceLocator.registerLazySingleton(() => InternetConnection());
  serviceLocator.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SecurityService());

  // Features - Auth
  _initAuth();
  
  // Features - Account
  _initAccount();

  // Features - Other
  serviceLocator.registerFactory(() => OnboardingBloc());
  serviceLocator.registerFactory(() => HomeBloc());
}

void _initAuth() {
  // Data Sources
  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AuthApiDataSource>(
    () => AuthApiDataSourceImpl(serviceLocator()),
  );

  // Repository
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: serviceLocator(),
      apiDataSource: serviceLocator(),
      networkInfo: serviceLocator(),
      secureStorage: serviceLocator(),
    ),
  );

  // UseCases
  serviceLocator.registerLazySingleton(() => LoginUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SignUpUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => LogoutUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetCurrentUserUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SendPasswordResetEmailUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetAuthStateChangesUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => UpdateProfileUseCase(serviceLocator()));

  // Bloc
  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      loginUseCase: serviceLocator(),
      signUpUseCase: serviceLocator(),
      logoutUseCase: serviceLocator(),
      sendPasswordResetEmailUseCase: serviceLocator(),
      getAuthStateChangesUseCase: serviceLocator(),
      updateProfileUseCase: serviceLocator(),
    ),
  );
}

void _initAccount() {
  // Data Sources
  serviceLocator.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AccountLocalDataSource>(
    () => AccountLocalDataSourceImpl(),
  );

  // Repository
  serviceLocator.registerLazySingleton<account_domain.AccountRepository>(
    () => account_repo_impl.AccountRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );

  // UseCases
  serviceLocator.registerLazySingleton(() => GetAccountBalance(serviceLocator()));

  // Bloc
  serviceLocator.registerFactory(
    () => AccountBloc(
      getAccountBalance: serviceLocator(),
    ),
  );
}
