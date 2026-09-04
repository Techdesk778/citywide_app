import 'package:citywide_dev/features/account/domain/entities/account_entity.dart';
import 'package:citywide_dev/features/account/domain/repositories/account_repository.dart';
import 'package:citywide_dev/features/account/domain/usecases/get_account_balance.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockAccountRepository extends Mock implements AccountRepository {}

void main() {
  late GetAccountBalance useCase;
  late MockAccountRepository mockRepository;

  setUp(() {
    mockRepository = MockAccountRepository();
    useCase = GetAccountBalance(mockRepository);
  });

  const tAccount = AccountEntity(
    accountId: 'acc_123',
    accountNumber: '1234567890',
    accountName: 'Test User',
    bankCode: '001',
    bankName: 'Test Bank',
    balance: 10000,
    currency: 'NGN',
    status: 'Active',
    tierLevel: 'Tier 1',
    isRestricted: false,
  );

  test('should call getAccountDetails on repository', () async {
    // Arrange
    when(() => mockRepository.getAccountDetails(
      accountId: any(named: 'accountId'),
      forceRefresh: any(named: 'forceRefresh'),
    )).thenAnswer((_) async => const Right(tAccount));

    // Act
    final result = await useCase(accountId: 'acc_123', forceRefresh: true);

    // Assert
    expect(result, const Right(tAccount));
    verify(() => mockRepository.getAccountDetails(accountId: 'acc_123', forceRefresh: true)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
