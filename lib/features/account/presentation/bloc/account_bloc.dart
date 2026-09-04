import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_account_balance.dart';
import 'account_event.dart';
import 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final GetAccountBalance getAccountBalance;

  AccountBloc({required this.getAccountBalance}) : super(AccountInitialState()) {
    on<FetchAccountDetailsEvent>(_onFetchAccountDetails);
    on<ToggleBalanceVisibilityEvent>(_onToggleVisibility);
  }

  Future<void> _onFetchAccountDetails(
      FetchAccountDetailsEvent event,
      Emitter<AccountState> emit,
      ) async {
    // Only emit full loading screen if we don't already have data
    if (state is! AccountLoadedState || event.forceRefresh) {
      emit(AccountLoadingState());
    }

    final result = await getAccountBalance(
      accountId: event.accountId,
      forceRefresh: event.forceRefresh,
    );

    result.fold(
          (failure) => emit(AccountErrorState(failure.message)),
          (account) {
        if (state is AccountLoadedState) {
          final current = state as AccountLoadedState;
          emit(current.copyWith(account: account));
        } else {
          emit(AccountLoadedState(account: account));
        }
      },
    );
  }

  void _onToggleVisibility(
      ToggleBalanceVisibilityEvent event,
      Emitter<AccountState> emit,
      ) {
    if (state is AccountLoadedState) {
      final current = state as AccountLoadedState;
      emit(current.copyWith(isBalanceVisible: !current.isBalanceVisible));
    }
  }
}