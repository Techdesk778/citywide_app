import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/kyc_verification/domain/entities/kyc_status.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/get_kyc_status.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/process_liveness_selfie.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/submit_address_verification.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/upload_government_id.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/verify_bvn_nin.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_bloc.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_event.dart';
import 'package:citywide_dev/features/kyc_verification/presentation/bloc/kyc_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetKYCStatus extends Mock implements GetKYCStatus {}
class MockVerifyBvnNin extends Mock implements VerifyBvnNin {}
class MockProcessLivenessSelfie extends Mock implements ProcessLivenessSelfie {}
class MockUploadGovernmentId extends Mock implements UploadGovernmentId {}
class MockSubmitAddressVerification extends Mock implements SubmitAddressVerification {}

void main() {
  late KYCBloc kycBloc;
  late MockGetKYCStatus mockGetKYCStatus;
  late MockVerifyBvnNin mockVerifyBvnNin;
  late MockProcessLivenessSelfie mockProcessLivenessSelfie;
  late MockUploadGovernmentId mockUploadGovernmentId;
  late MockSubmitAddressVerification mockSubmitAddressVerification;

  setUpAll(() {
    registerFallbackValue(NoParams());
    registerFallbackValue(const VerifyBvnNinParams(bvn: '12345678901'));
  });

  setUp(() {
    mockGetKYCStatus = MockGetKYCStatus();
    mockVerifyBvnNin = MockVerifyBvnNin();
    mockProcessLivenessSelfie = MockProcessLivenessSelfie();
    mockUploadGovernmentId = MockUploadGovernmentId();
    mockSubmitAddressVerification = MockSubmitAddressVerification();

    kycBloc = KYCBloc(
      getKYCStatus: mockGetKYCStatus,
      verifyBvnNin: mockVerifyBvnNin,
      processLivenessSelfie: mockProcessLivenessSelfie,
      uploadGovernmentId: mockUploadGovernmentId,
      submitAddressVerification: mockSubmitAddressVerification,
    );
  });

  tearDown(() {
    kycBloc.close();
  });

  const tKYCStatus = KYCStatusEntity(
    tier: KYCTier.tier1,
    isBvnVerified: true,
    isNinVerified: false,
    isLivenessVerified: false,
    isIdVerified: false,
    isAddressVerified: false,
    dailyLimit: 300000.0,
    singleTransactionLimit: 100000.0,
  );

  test('initial state should be KYCState with initial status', () {
    expect(kycBloc.state, const KYCState());
  });

  group('FetchKYCStatusEvent', () {
    blocTest<KYCBloc, KYCState>(
      'should emit [loading, success] when KYC status is fetched successfully',
      build: () {
        when(() => mockGetKYCStatus(any())).thenAnswer((_) async => const Right(tKYCStatus));
        return kycBloc;
      },
      act: (bloc) => bloc.add(FetchKYCStatusEvent()),
      expect: () => [
        const KYCState(status: KYCStepStatus.loading),
        const KYCState(status: KYCStepStatus.success, kycStatus: tKYCStatus),
      ],
    );

    blocTest<KYCBloc, KYCState>(
      'should emit [loading, failure] when fetching status fails',
      build: () {
        when(() => mockGetKYCStatus(any())).thenAnswer((_) async => const Left(ServerFailure('Failed to load status')));
        return kycBloc;
      },
      act: (bloc) => bloc.add(FetchKYCStatusEvent()),
      expect: () => [
        const KYCState(status: KYCStepStatus.loading),
        const KYCState(status: KYCStepStatus.failure, errorMessage: 'Failed to load status'),
      ],
    );
  });

  group('SubmitBvnNinEvent', () {
    blocTest<KYCBloc, KYCState>(
      'should emit [loading, success] when BVN verification succeeds',
      build: () {
        when(() => mockVerifyBvnNin(any())).thenAnswer((_) async => const Right(true));
        when(() => mockGetKYCStatus(any())).thenAnswer((_) async => const Right(tKYCStatus));
        return kycBloc;
      },
      act: (bloc) => bloc.add(const SubmitBvnNinEvent(bvn: '12345678901')),
      expect: () => [
        const KYCState(status: KYCStepStatus.loading),
        const KYCState(
          status: KYCStepStatus.success,
          kycStatus: tKYCStatus,
          successMessage: 'BVN/NIN verified successfully! Account Number assigned.',
        ),
      ],
    );
  });
}
