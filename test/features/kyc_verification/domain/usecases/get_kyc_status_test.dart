import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/kyc_verification/domain/entities/kyc_status.dart';
import 'package:citywide_dev/features/kyc_verification/domain/repositories/kyc_repository.dart';
import 'package:citywide_dev/features/kyc_verification/domain/usecases/get_kyc_status.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockKYCRepository extends Mock implements KYCRepository {}

void main() {
  late GetKYCStatus usecase;
  late MockKYCRepository mockKYCRepository;

  setUp(() {
    mockKYCRepository = MockKYCRepository();
    usecase = GetKYCStatus(mockKYCRepository);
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

  test('should get KYC status from repository', () async {
    when(() => mockKYCRepository.getKYCStatus())
        .thenAnswer((_) async => const Right(tKYCStatus));

    final result = await usecase(NoParams());

    expect(result, const Right(tKYCStatus));
    verify(() => mockKYCRepository.getKYCStatus());
    verifyNoMoreInteractions(mockKYCRepository);
  });

  test('should return ServerFailure when repository call fails', () async {
    when(() => mockKYCRepository.getKYCStatus())
        .thenAnswer((_) async => const Left(ServerFailure('Server Error')));

    final result = await usecase(NoParams());

    expect(result, const Left(ServerFailure('Server Error')));
    verify(() => mockKYCRepository.getKYCStatus());
    verifyNoMoreInteractions(mockKYCRepository);
  });
}
