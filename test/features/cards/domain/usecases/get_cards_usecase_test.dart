import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:citywide_dev/features/cards/domain/entities/card_entity.dart';
import 'package:citywide_dev/features/cards/domain/entities/virtual_card.dart';
import 'package:citywide_dev/features/cards/domain/repositories/card_repository.dart';
import 'package:citywide_dev/features/cards/domain/usecases/get_cards_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockCardRepository extends Mock implements CardRepository {}

void main() {
  late GetCardsUseCase useCase;
  late MockCardRepository mockRepository;

  setUp(() {
    mockRepository = MockCardRepository();
    useCase = GetCardsUseCase(mockRepository);
  });

  const tCards = [
    VirtualCard(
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
    ),
  ];

  test('should get cards from the repository', () async {
    // Arrange
    when(() => mockRepository.getCards()).thenAnswer((_) async => const Right(tCards));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, const Right(tCards));
    verify(() => mockRepository.getCards()).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return Failure when repository call fails', () async {
    // Arrange
    when(() => mockRepository.getCards()).thenAnswer((_) async => const Left('Server error'));

    // Act
    final result = await useCase(NoParams());

    // Assert
    expect(result, const Left(ServerFailure('Server error')));
  });
}
