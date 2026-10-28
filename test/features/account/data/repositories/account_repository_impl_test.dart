import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/features/account/data/datasources/account_local_data_source.dart';
import 'package:citywide_dev/features/account/data/datasources/account_remote_data_source.dart';
import 'package:citywide_dev/features/account/data/models/account_model.dart';
import 'package:citywide_dev/features/account/data/repositories/account_repository_impl.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockRemoteDataSource extends Mock implements AccountRemoteDataSource {}
class MockLocalDataSource extends Mock implements AccountLocalDataSource {}

class FakeAccountModel extends Fake implements AccountModel {}

void main() {
  late AccountRepositoryImpl repository;
  late MockRemoteDataSource mockRemoteDataSource;
  late MockLocalDataSource mockLocalDataSource;

  setUpAll(() {
    registerFallbackValue(FakeAccountModel());
  });

  setUp(() {
    mockRemoteDataSource = MockRemoteDataSource();
    mockLocalDataSource = MockLocalDataSource();
    repository = AccountRepositoryImpl(
      remoteDataSource: mockRemoteDataSource,
      localDataSource: mockLocalDataSource,
    );
  });

  const tAccountModel = AccountModel(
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

  group('getAccountDetails', () {
    test('should return cached data when it is available and forceRefresh is false', () async {
      // Arrange
      when(() => mockLocalDataSource.getCachedAccount()).thenAnswer((_) async => tAccountModel);

      // Act
      final result = await repository.getAccountDetails(forceRefresh: false);

      // Assert
      expect(result, const Right(tAccountModel));
      verify(() => mockLocalDataSource.getCachedAccount()).called(1);
      verifyZeroInteractions(mockRemoteDataSource);
    });

    test('should return remote data and cache it when cache is empty', () async {
      // Arrange
      when(() => mockLocalDataSource.getCachedAccount()).thenAnswer((_) async => null);
      when(() => mockRemoteDataSource.fetchAccountDetails(accountId: any(named: 'accountId')))
          .thenAnswer((_) async => tAccountModel);
      when(() => mockLocalDataSource.cacheAccount(any())).thenAnswer((_) async => {});

      // Act
      final result = await repository.getAccountDetails(forceRefresh: false);

      // Assert
      expect(result, const Right(tAccountModel));
      verify(() => mockRemoteDataSource.fetchAccountDetails()).called(1);
      verify(() => mockLocalDataSource.cacheAccount(tAccountModel)).called(1);
    });

    test('should return remote data when forceRefresh is true', () async {
      // Arrange
      when(() => mockRemoteDataSource.fetchAccountDetails(accountId: any(named: 'accountId')))
          .thenAnswer((_) async => tAccountModel);
      when(() => mockLocalDataSource.cacheAccount(any())).thenAnswer((_) async => {});

      // Act
      final result = await repository.getAccountDetails(forceRefresh: true);

      // Assert
      expect(result, const Right(tAccountModel));
      verify(() => mockRemoteDataSource.fetchAccountDetails()).called(1);
      verifyNever(() => mockLocalDataSource.getCachedAccount());
    });

    test('should return ServerFailure when remote call fails', () async {
      // Arrange
      when(() => mockLocalDataSource.getCachedAccount()).thenAnswer((_) async => null);
      when(() => mockRemoteDataSource.fetchAccountDetails(accountId: any(named: 'accountId')))
          .thenThrow(Exception('Server error'));

      // Act
      final result = await repository.getAccountDetails();

      // Assert
      expect(result, isA<Left<Failure, dynamic>>());
    });
  });
}
