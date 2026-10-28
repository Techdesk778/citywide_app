import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_transaction_details.dart';
import '../../domain/usecases/get_transactions.dart';
import 'transactions_event.dart';
import 'transactions_state.dart';

class TransactionsBloc extends Bloc<TransactionsEvent, TransactionsState> {
  final GetTransactions getTransactions;
  final GetTransactionDetails getTransactionDetails;

  TransactionsBloc({
    required this.getTransactions,
    required this.getTransactionDetails,
  }) : super(const TransactionsState()) {
    on<FetchTransactionsEvent>(_onFetchTransactions);
    on<FetchTransactionDetailsEvent>(_onFetchDetails);
  }

  Future<void> _onFetchTransactions(FetchTransactionsEvent event, Emitter<TransactionsState> emit) async {
    emit(state.copyWith(status: TransactionsStatus.loading));
    final result = await getTransactions(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(status: TransactionsStatus.error, errorMessage: failure.message)),
      (list) => emit(state.copyWith(status: TransactionsStatus.loaded, transactions: list)),
    );
  }

  Future<void> _onFetchDetails(FetchTransactionDetailsEvent event, Emitter<TransactionsState> emit) async {
    emit(state.copyWith(status: TransactionsStatus.loading));
    final result = await getTransactionDetails(event.transactionId);
    result.fold(
      (failure) => emit(state.copyWith(status: TransactionsStatus.error, errorMessage: failure.message)),
      (details) => emit(state.copyWith(status: TransactionsStatus.loaded, selectedTransaction: details)),
    );
  }
}
