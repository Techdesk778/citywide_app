import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/cards/domain/entities/card_entity.dart';
import 'package:citywide_dev/features/cards/domain/entities/virtual_card.dart';
import 'package:citywide_dev/features/cards/domain/usecases/freeze_card_usecase.dart';
import 'package:citywide_dev/features/cards/domain/usecases/get_cards_usecase.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_bloc.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_event.dart';
import 'package:citywide_dev/features/cards/presentation/bloc/cards_list/card_list_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetCardsUseCase extends Mock implements GetCardsUseCase {}
class MockFreezeCardUseCase extends Mock implements FreezeCardUseCase {}

void main() {
  late CardsListBloc bloc;
  late MockGetCardsUseCase mockGetCardsUseCase;
  late MockFreezeCardUseCase mockFreezeCardUseCase;

  setUpAll(() {
    registerFallbackValue(NoParams());
    registerFallbackValue(const FreezeCardParams(cardId: '', freeze: false));
  });

  setUp(() {
    mockGetCardsUseCase = MockGetCardsUseCase();
    mockFreezeCardUseCase = MockFreezeCardUseCase();
    bloc = CardsListBloc(
      getCardsUseCase: mockGetCardsUseCase,
      freezeCardUseCase: mockFreezeCardUseCase,
    );
  });

  tearDown(() {
    bloc.close();
  });

  const tCard = VirtualCard(
    cardId: '1',
    cardholderName: 'John',
    maskedPan: '4242',
    expiryDate: '12/25',
    brand: CardBrand.visa,
    isFrozen: false,
    status: CardStatus.active,
    spendingLimit: 1000,
    currentSpent: 0,
    currency: CardCurrency.usd,
  );

  test('initial state should be initial', () {
    expect(bloc.state, const CardsListState());
  });

  group('FetchCardsEvent', () {
    blocTest<CardsListBloc, CardsListState>(
      'should emit [loading, success] when data is gotten successfully',
      build: () {
        when(() => mockGetCardsUseCase(any()))
            .thenAnswer((_) async => const Right([tCard]));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchCardsEvent()),
      expect: () => [
        const CardsListState(status: CardsListStatus.loading),
        const CardsListState(
          status: CardsListStatus.success,
          cards: [tCard],
        ),
      ],
    );

    blocTest<CardsListBloc, CardsListState>(
      'should emit [loading, failure] when getting data fails',
      build: () {
        when(() => mockGetCardsUseCase(any()))
            .thenAnswer((_) async => const Left(ServerFailure('failure')));
        return bloc;
      },
      act: (bloc) => bloc.add(FetchCardsEvent()),
      expect: () => [
        const CardsListState(status: CardsListStatus.loading),
        const CardsListState(
          status: CardsListStatus.failure,
          errorMessage: 'failure',
        ),
      ],
    );
  });

  group('ToggleFreezeCardEvent', () {
    blocTest<CardsListBloc, CardsListState>(
      'should call freezeCardUseCase and then add FetchCardsEvent',
      build: () {
        when(() => mockFreezeCardUseCase(any()))
            .thenAnswer((_) async => const Right(null));
        when(() => mockGetCardsUseCase(any()))
            .thenAnswer((_) async => const Right([tCard]));
        return bloc;
      },
      act: (bloc) => bloc.add(const ToggleFreezeCardEvent(cardId: '1', freeze: true)),
      verify: (_) {
        verify(() => mockFreezeCardUseCase(any())).called(1);
      },
    );
  });
}
