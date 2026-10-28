import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/features/credit_history/domain/entities/credit_eligibility_entity.dart';
import 'package:citywide_dev/features/credit_history/domain/entities/credit_score_entity.dart';
import 'package:citywide_dev/features/credit_history/domain/repositories/credit_history_repository.dart';
import 'package:citywide_dev/features/credit_history/domain/usecases/check_credit_eligibility.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCreditHistoryRepository extends Mock implements CreditHistoryRepository {}

void main() {
  late CheckCreditEligibility usecase;
  late MockCreditHistoryRepository mockRepository;

  setUp(() {
    mockRepository = MockCreditHistoryRepository();
    usecase = CheckCreditEligibility(mockRepository);
  });

  const tEligibility = CreditEligibilityEntity(
    isEligible: true,
    assignedCreditLimit: 500000.0,
    rating: CreditRating.excellent,
    recommendation: 'Approved',
    monoAccountId: 'mono_123',
  );

  test('should evaluate credit eligibility via repository', () async {
    when(() => mockRepository.evaluateCreditEligibility(
          userId: any(named: 'userId'),
          monoAuthCode: any(named: 'monoAuthCode'),
        )).thenAnswer((_) async => const Right(tEligibility));

    final result = await usecase(const CheckCreditEligibilityParams(
      userId: 'usr_123',
      monoAuthCode: 'code_123',
    ));

    expect(result, const Right(tEligibility));
    verify(() => mockRepository.evaluateCreditEligibility(
          userId: 'usr_123',
          monoAuthCode: 'code_123',
        ));
  });

  test('should return ServerFailure when repository fails', () async {
    when(() => mockRepository.evaluateCreditEligibility(
          userId: any(named: 'userId'),
          monoAuthCode: any(named: 'monoAuthCode'),
        )).thenAnswer((_) async => const Left(ServerFailure('API Error')));

    final result = await usecase(const CheckCreditEligibilityParams(
      userId: 'usr_123',
      monoAuthCode: 'code_123',
    ));

    expect(result, const Left(ServerFailure('API Error')));
  });
}
