import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/features/credit_history/domain/entities/credit_eligibility_entity.dart';
import 'package:citywide_dev/features/credit_history/domain/entities/credit_score_entity.dart';
import 'package:citywide_dev/features/credit_history/domain/repositories/credit_history_repository.dart';
import 'package:citywide_dev/features/credit_history/domain/usecases/assign_card_credit_limit.dart';
import 'package:citywide_dev/features/credit_history/domain/usecases/check_credit_eligibility.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_bloc.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_event.dart';
import 'package:citywide_dev/features/credit_history/presentation/bloc/credit_history_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCreditHistoryRepository extends Mock implements CreditHistoryRepository {}
class MockCheckCreditEligibility extends Mock implements CheckCreditEligibility {}
class MockAssignCardCreditLimit extends Mock implements AssignCardCreditLimit {}

void main() {
  late CreditHistoryBloc bloc;
  late MockCreditHistoryRepository mockRepository;
  late MockCheckCreditEligibility mockCheckCreditEligibility;
  late MockAssignCardCreditLimit mockAssignCardCreditLimit;

  setUpAll(() {
    registerFallbackValue(const CheckCreditEligibilityParams(
      userId: 'usr_123',
      monoAuthCode: 'code_123',
    ));
    registerFallbackValue(const AssignCreditLimitParams(
      cardId: 'card_123',
      creditLimit: 500000.0,
    ));
  });

  setUp(() {
    mockRepository = MockCreditHistoryRepository();
    mockCheckCreditEligibility = MockCheckCreditEligibility();
    mockAssignCardCreditLimit = MockAssignCardCreditLimit();

    bloc = CreditHistoryBloc(
      repository: mockRepository,
      checkCreditEligibility: mockCheckCreditEligibility,
      assignCardCreditLimit: mockAssignCardCreditLimit,
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state should be CreditHistoryStatus.initial', () {
    expect(bloc.state, const CreditHistoryState());
  });

  group('EvaluateCreditEligibilityEvent', () {
    const tEligibility = CreditEligibilityEntity(
      isEligible: true,
      assignedCreditLimit: 500000.0,
      rating: CreditRating.excellent,
      recommendation: 'Approved',
      monoAccountId: 'mono_123',
    );

    blocTest<CreditHistoryBloc, CreditHistoryState>(
      'should emit [loading, loaded] when evaluation succeeds',
      build: () {
        when(() => mockCheckCreditEligibility(any()))
            .thenAnswer((_) async => const Right(tEligibility));
        return bloc;
      },
      act: (b) => b.add(const EvaluateCreditEligibilityEvent(
        userId: 'usr_123',
        monoAuthCode: 'code_123',
      )),
      expect: () => [
        const CreditHistoryState(status: CreditHistoryStatus.loading),
        const CreditHistoryState(
          status: CreditHistoryStatus.loaded,
          eligibility: tEligibility,
          successMessage: 'Credit evaluation completed! Limit assigned.',
        ),
      ],
    );
  });
}
