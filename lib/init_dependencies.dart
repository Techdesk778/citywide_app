import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/cache/cache_manager.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/security/security_facade.dart';
import 'core/security/security_service.dart';
import 'core/security/storage/secure_storage_vault.dart';

import 'features/kyc_verification/data/datasources/kyc_local_data_source.dart';
import 'features/kyc_verification/data/datasources/kyc_remote_data_source.dart';
import 'features/kyc_verification/data/repositories/kyc_repository_impl.dart';
import 'features/kyc_verification/domain/repositories/kyc_repository.dart';
import 'features/kyc_verification/domain/usecases/get_kyc_status.dart';
import 'features/kyc_verification/domain/usecases/process_liveness_selfie.dart';
import 'features/kyc_verification/domain/usecases/submit_address_verification.dart';

import 'features/credit_history/data/datasources/credit_history_remote_data_source.dart';
import 'features/credit_history/data/repositories/credit_history_repository_impl.dart';
import 'features/credit_history/domain/repositories/credit_history_repository.dart';
import 'features/credit_history/domain/usecases/assign_card_credit_limit.dart';
import 'features/credit_history/domain/usecases/check_credit_eligibility.dart';
import 'features/credit_history/presentation/bloc/credit_history_bloc.dart';
import 'features/kyc_verification/domain/usecases/upload_government_id.dart';
import 'features/kyc_verification/domain/usecases/verify_bvn_nin.dart';
import 'features/kyc_verification/presentation/bloc/kyc_bloc.dart';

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

import 'features/cards/data/datasource/card_local_data_source.dart';
import 'features/cards/data/datasource/card_local_data_source_impl.dart';
import 'features/cards/data/datasource/card_remote_data_source.dart';
import 'features/cards/data/datasource/card_remote_data_source_impl.dart';
import 'features/cards/data/repositories/card_repository_impl.dart';
import 'features/cards/domain/repositories/card_repository.dart';
import 'features/cards/domain/usecases/freeze_card_usecase.dart';
import 'features/cards/domain/usecases/get_cards_usecase.dart';
import 'features/cards/domain/usecases/issue_virtual_card_usecase.dart';
import 'features/cards/domain/usecases/reveal_card_details_usecase.dart';
import 'features/cards/presentation/bloc/card_details/card_details_bloc.dart';
import 'features/cards/presentation/bloc/cards_list/card_list_bloc.dart';

import 'features/home/data/datasources/home_remote_data_source.dart';
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/get_home_banners.dart';
import 'features/home/presentation/bloc/home_bloc.dart';

import 'features/notification/data/datasource/notification_remote_data_source.dart';
import 'features/notification/data/datasource/notification_remote_data_source_impl.dart';
import 'features/notification/data/repositories/notification_repository_impl.dart';
import 'features/notification/domain/repositories/notification_repository.dart';
import 'features/notification/domain/usecases/get_notifications.dart';
import 'features/notification/presentation/bloc/notification_bloc.dart';

import 'features/profile/data/datasource/profile_local_data_source.dart';
import 'features/profile/data/datasource/profile_local_data_source_impl.dart';
import 'features/profile/data/datasource/profile_remote_data_source.dart';
import 'features/profile/data/datasource/profile_remote_data_source_impl.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_user_profile.dart';
import 'features/profile/domain/usecases/submit_kyc_document.dart';
import 'features/profile/domain/usecases/update_biometric_settings.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';
import 'features/profile/presentation/bloc/kyc/kyc_bloc.dart' as profile_kyc;
import 'features/profile/presentation/bloc/security/security_bloc.dart';

import 'features/transfers/data/datasource/transfer_local_data_source.dart';
import 'features/transfers/data/datasource/transfer_local_data_source_impl.dart';
import 'features/transfers/data/datasource/transfer_remote_data_source.dart';
import 'features/transfers/data/datasource/transfer_remote_data_source_impl.dart';
import 'features/transfers/data/repositories/transfer_repository_impl.dart';
import 'features/transfers/domain/repositories/transfer_repository.dart';
import 'features/transfers/domain/usecases/get_beneficiaries.dart';
import 'features/transfers/domain/usecases/get_transfer_fee.dart';
import 'features/transfers/domain/usecases/process_transfer.dart';
import 'features/transfers/domain/usecases/validate_account_number.dart';
import 'features/transfers/presentation/bloc/beneficiary/beneficiary_bloc.dart';
import 'features/transfers/presentation/bloc/transfer_flow/transfer_flow_bloc.dart';

import 'features/transactions/data/datasource/transaction_local_data_source.dart';
import 'features/transactions/data/datasource/transaction_remote_data_source.dart';
import 'features/transactions/data/datasource/transaction_remote_data_source_impl.dart';
import 'features/transactions/data/repositories/transaction_repository_impl.dart';
import 'features/transactions/domain/repositories/transaction_repository.dart';
import 'features/transactions/domain/usecases/get_transaction_details.dart';
import 'features/transactions/domain/usecases/get_transactions.dart';
import 'features/transactions/presentation/bloc/transactions_bloc.dart';

import 'features/ajo/data/datasource/ajo_remote_data_source.dart';
import 'features/ajo/data/datasource/ajo_remote_data_source_impl.dart';
import 'features/ajo/data/repositories/ajo_repository_impl.dart';
import 'features/ajo/domain/repositories/ajo_repository.dart';
import 'features/ajo/domain/usecases/create_cooperative_group.dart';
import 'features/ajo/domain/usecases/create_thrift_group.dart';
import 'features/ajo/domain/usecases/report_fraud_alert.dart';
import 'features/ajo/domain/usecases/request_cooperative_withdrawal.dart';
import 'features/ajo/presentation/bloc/ajo_bloc.dart';

import 'features/escrow/data/datasources/escrow_remote_data_source.dart';
import 'features/escrow/data/datasources/escrow_remote_data_source_impl.dart';
import 'features/escrow/data/repositories/escrow_repository_impl.dart';
import 'features/escrow/domain/repositories/escrow_repository.dart';
import 'features/escrow/domain/usecases/confirm_escrow_delivery.dart';
import 'features/escrow/domain/usecases/file_escrow_dispute.dart';
import 'features/escrow/domain/usecases/initiate_international_escrow.dart';
import 'features/escrow/domain/usecases/initiate_local_escrow.dart';
import 'features/escrow/presentation/bloc/escrow_bloc.dart';

import 'features/more/data/datasources/more_remote_data_source.dart';
import 'features/more/data/datasources/more_remote_data_source_impl.dart';
import 'features/more/data/repositories/more_repository_impl.dart';
import 'features/more/domain/repositories/more_repository.dart';
import 'features/more/domain/usecases/get_more_features.dart';
import 'features/more/presentation/bloc/more_bloc.dart';

import 'features/onboarding/bloc/onboarding_bloc.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  // Core
  final prefs = await SharedPreferences.getInstance();
  serviceLocator.registerLazySingleton(() => prefs);
  serviceLocator.registerLazySingleton(() => const FlutterSecureStorage());
  serviceLocator.registerLazySingleton<CacheManager>(
    () => CacheManagerImpl(
      secureStorage: serviceLocator(),
      sharedPreferences: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => Dio());
  serviceLocator.registerLazySingleton(() => DioClient(serviceLocator()));
  serviceLocator.registerLazySingleton(() => InternetConnection());
  serviceLocator.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SecurityService());
  serviceLocator.registerLazySingleton<SecureStorageVault>(() => SecureStorageVaultImpl());
  serviceLocator.registerLazySingleton(() => SecurityFacade());

  // Features
  _initAuth();
  _initAccount();
  _initNotification();
  _initHome();
  _initCards();
  _initTransfers();
  _initProfile();
  _initTransactions();
  _initKYCVerification();
  _initCreditHistory();
  _initAjo();
  _initEscrow();
  _initMore();

  serviceLocator.registerFactory(() => OnboardingBloc());
}

void _initAjo() {
  serviceLocator.registerLazySingleton<AjoRemoteDataSource>(
    () => AjoRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<AjoRepository>(
    () => AjoRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => CreateThriftGroup(serviceLocator()));
  serviceLocator.registerLazySingleton(() => CreateCooperativeGroup(serviceLocator()));
  serviceLocator.registerLazySingleton(() => RequestCooperativeWithdrawal(serviceLocator()));
  serviceLocator.registerLazySingleton(() => ReportFraudAlert(serviceLocator()));
  serviceLocator.registerFactory(
    () => AjoBloc(
      repository: serviceLocator(),
      createThriftGroup: serviceLocator(),
      createCooperativeGroup: serviceLocator(),
      requestCooperativeWithdrawal: serviceLocator(),
      reportFraudAlert: serviceLocator(),
    ),
  );
}

void _initEscrow() {
  serviceLocator.registerLazySingleton<EscrowRemoteDataSource>(
    () => EscrowRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<EscrowRepository>(
    () => EscrowRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => InitiateLocalEscrow(serviceLocator()));
  serviceLocator.registerLazySingleton(() => InitiateInternationalEscrow(serviceLocator()));
  serviceLocator.registerLazySingleton(() => ConfirmEscrowDelivery(serviceLocator()));
  serviceLocator.registerLazySingleton(() => FileEscrowDispute(serviceLocator()));
  serviceLocator.registerFactory(
    () => EscrowBloc(
      repository: serviceLocator(),
      initiateLocalEscrow: serviceLocator(),
      initiateInternationalEscrow: serviceLocator(),
      confirmEscrowDelivery: serviceLocator(),
      fileEscrowDispute: serviceLocator(),
    ),
  );
}

void _initMore() {
  serviceLocator.registerLazySingleton<MoreRemoteDataSource>(
    () => MoreRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<MoreRepository>(
    () => MoreRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => GetMoreFeatures(serviceLocator()));
  serviceLocator.registerFactory(
    () => MoreBloc(getMoreFeatures: serviceLocator()),
  );
}

void _initTransactions() {
  serviceLocator.registerLazySingleton<TransactionRemoteDataSource>(
    () => TransactionRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => GetTransactions(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetTransactionDetails(serviceLocator()));
  serviceLocator.registerLazySingleton(
    () => TransactionsBloc(
      getTransactions: serviceLocator(),
      getTransactionDetails: serviceLocator(),
    ),
  );
}

void _initProfile() {
  serviceLocator.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<ProfileLocalDataSource>(
    () => ProfileLocalDataSourceImpl(cacheManager: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => GetUserProfile(serviceLocator()));
  serviceLocator.registerLazySingleton(() => UpdateBiometricSettings(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SubmitKYCDocument(serviceLocator()));
  serviceLocator.registerFactory(
    () => ProfileBloc(getUserProfile: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => profile_kyc.KYCBloc(
      repository: serviceLocator(),
      submitKYCDocument: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => SecurityBloc(updateBiometricSettings: serviceLocator()),
  );
}

void _initCards() {
  serviceLocator.registerLazySingleton<CardRemoteDataSource>(
    () => CardRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<CardLocalDataSource>(
    () => CardLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<CardRepository>(
    () => CardRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => GetCardsUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => FreezeCardUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => IssueVirtualCardUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => RevealCardDetailsUseCase(serviceLocator()));
  serviceLocator.registerFactory(
    () => CardsListBloc(
      getCardsUseCase: serviceLocator(),
      freezeCardUseCase: serviceLocator(),
    ),
  );
  serviceLocator.registerFactory(
    () => CardDetailsBloc(
      revealCardDetailsUseCase: serviceLocator(),
    ),
  );
}

void _initTransfers() {
  serviceLocator.registerLazySingleton<TransferRemoteDataSource>(
    () => TransferRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<TransferLocalDataSource>(
    () => TransferLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<TransferRepository>(
    () => TransferRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => ValidateAccountNumber(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetTransferFee(serviceLocator()));
  serviceLocator.registerLazySingleton(() => ProcessTransfer(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetBeneficiaries(serviceLocator()));
  serviceLocator.registerFactory(
    () => TransferFlowBloc(processTransfer: serviceLocator()),
  );
  serviceLocator.registerFactory(
    () => BeneficiaryBloc(getBeneficiaries: serviceLocator()),
  );
}

void _initHome() {
  serviceLocator.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => GetHomeBanners(serviceLocator()));
  serviceLocator.registerFactory(
    () => HomeBloc(getHomeBanners: serviceLocator()),
  );
}

void _initAuth() {
  serviceLocator.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AuthApiDataSource>(
    () => AuthApiDataSourceImpl(serviceLocator()),
  );
  serviceLocator.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: serviceLocator(),
      apiDataSource: serviceLocator(),
      networkInfo: serviceLocator(),
      secureStorage: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => LoginUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SignUpUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => LogoutUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetCurrentUserUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SendPasswordResetEmailUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => GetAuthStateChangesUseCase(serviceLocator()));
  serviceLocator.registerLazySingleton(() => UpdateProfileUseCase(serviceLocator()));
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
  serviceLocator.registerLazySingleton<AccountRemoteDataSource>(
    () => AccountRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<AccountLocalDataSource>(
    () => AccountLocalDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<account_domain.AccountRepository>(
    () => account_repo_impl.AccountRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => GetAccountBalance(serviceLocator()));
  serviceLocator.registerFactory(
    () => AccountBloc(
      getAccountBalance: serviceLocator(),
    ),
  );
}

void _initNotification() {
  serviceLocator.registerLazySingleton<NotificationRemoteDataSource>(
    () => NotificationRemoteDataSourceImpl(),
  );
  serviceLocator.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => GetNotifications(serviceLocator()));
  serviceLocator.registerLazySingleton(
    () => NotificationBloc(getNotifications: serviceLocator()),
  );
}

void _initKYCVerification() {
  serviceLocator.registerLazySingleton<KYCRemoteDataSource>(
    () => KYCRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<KYCLocalDataSource>(
    () => KYCLocalDataSourceImpl(cacheManager: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<KYCRepository>(
    () => KYCRepositoryImpl(
      remoteDataSource: serviceLocator(),
      localDataSource: serviceLocator(),
    ),
  );
  serviceLocator.registerLazySingleton(() => GetKYCStatus(serviceLocator()));
  serviceLocator.registerLazySingleton(() => VerifyBvnNin(serviceLocator()));
  serviceLocator.registerLazySingleton(() => ProcessLivenessSelfie(serviceLocator()));
  serviceLocator.registerLazySingleton(() => UploadGovernmentId(serviceLocator()));
  serviceLocator.registerLazySingleton(() => SubmitAddressVerification(serviceLocator()));
  serviceLocator.registerFactory(
    () => KYCBloc(
      getKYCStatus: serviceLocator(),
      verifyBvnNin: serviceLocator(),
      processLivenessSelfie: serviceLocator(),
      uploadGovernmentId: serviceLocator(),
      submitAddressVerification: serviceLocator(),
    ),
  );
}

void _initCreditHistory() {
  serviceLocator.registerLazySingleton<CreditHistoryRemoteDataSource>(
    () => CreditHistoryRemoteDataSourceImpl(dioClient: serviceLocator()),
  );
  serviceLocator.registerLazySingleton<CreditHistoryRepository>(
    () => CreditHistoryRepositoryImpl(remoteDataSource: serviceLocator()),
  );
  serviceLocator.registerLazySingleton(() => CheckCreditEligibility(serviceLocator()));
  serviceLocator.registerLazySingleton(() => AssignCardCreditLimit(serviceLocator()));
  serviceLocator.registerFactory(
    () => CreditHistoryBloc(
      repository: serviceLocator(),
      checkCreditEligibility: serviceLocator(),
      assignCardCreditLimit: serviceLocator(),
    ),
  );
}
