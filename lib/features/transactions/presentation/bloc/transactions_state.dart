import 'package:equatable/equatable.dart';
import '../../domain/entities/transaction.dart';

enum TransactionsStatus { initial, loading, loaded, error }

class TransactionsState extends Equatable {
  final TransactionsStatus status;
  final List<Transaction> transactions;
  final Transaction? selectedTransaction;
  final String? errorMessage;

  const TransactionsState({
    this.status = TransactionsStatus.initial,
    this.transactions = const [],
    this.selectedTransaction,
    this.errorMessage,
  });

  TransactionsState copyWith({
    TransactionsStatus? status,
    List<Transaction>? transactions,
    Transaction? selectedTransaction,
    String? errorMessage,
  }) {
    return TransactionsState(
      status: status ?? this.status,
      transactions: transactions ?? this.transactions,
      selectedTransaction: selectedTransaction ?? this.selectedTransaction,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, transactions, selectedTransaction, errorMessage];
}
