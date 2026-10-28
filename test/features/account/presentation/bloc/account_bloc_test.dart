import 'package:bloc_test/bloc_test.dart';
import 'package:citywide_dev/core/failures/failure.dart';
import 'package:citywide_dev/features/account/domain/entities/account_entity.dart';
import 'package:citywide_dev/features/account/domain/usecases/get_account_balance.dart';
import 'package:citywide_dev/features/account/presentation/bloc/account_bloc.dart';
import 'package:citywide_dev/features/account/presentation/bloc/account_event.dart';
import 'package:citywide_dev/features/account/presentation/bloc/account_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetAccountBalance extends Mock implements GetAccountBalance {}

void main() {
  late AccountBloc bloc;
  late MockGetAccountBalance mockGetAccountBalance;

  setUp(() {
    mockGetAccountBalance = MockGetAccountBalance();
    bloc = AccountBloc(getAccountBalance: mockGetAccountBalance);
  });

  tearDown(() {
    bloc.close();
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

  test('initial state should be AccountInitialState', () {
    expect(bloc.state, AccountInitialState());
  });

  group('FetchAccountDetailsEvent', () {
    blocTest<AccountBloc, AccountState>(
      'should emit [Loading, Loaded] when data is gotten successfully',
      build: () {
        when(() => mockGetAccountBalance(
          accountId: any(named: 'accountId'),
          forceRefresh: any(named: 'forceRefresh'),
        )).thenAnswer((_) async => const Right(tAccount));
        return bloc;
      },
      act: (bloc) => bloc.add(const FetchAccountDetailsEvent()),
      expect: () => [
        AccountLoadingState(),
        const AccountLoadedState(account: tAccount),
      ],
    );

    blocTest<AccountBloc, AccountState>(
      'should emit [Loading, Error] when getting data fails',
      build: () {
        when(() => mockGetAccountBalance(
          accountId: any(named: 'accountId'),
          forceRefresh: any(named: 'forceRefresh'),
        )).thenAnswer((_) async => const Left(ServerFailure('failure')));
        return bloc;
      },
      act: (bloc) => bloc.add(const FetchAccountDetailsEvent()),
      expect: () => [
        AccountLoadingState(),
        const AccountErrorState('failure'),
      ],
    );
   group('ToggleBalanceVisibilityEvent', () {
      blocTest<AccountBloc, AccountState>(
        'should emit updated visibility when loaded',
        build: () {
          when(() => mockGetAccountBalance(
            accountId: any(named: 'accountId'),
            forceRefresh: any(named: 'forceRefresh'),
          )).thenAnswer((_) async => const Right(tAccount));
          return bloc;
        },
        act: (bloc) async {
          bloc.add(const FetchAccountDetailsEvent());
          // Wait for first event to finish to be in Loaded state
          await Future.delayed(Duration.zero);
          bloc.add(ToggleBalanceVisibilityEvent());
        },
        skip: 2, // Skip initial loading/loaded
        expect: () => [
          const AccountLoadedState(account: tAccount, isBalanceVisible: false),
        ],
      );
    });
  });
}
