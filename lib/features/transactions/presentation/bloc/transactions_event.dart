import 'package:equatable/equatable.dart';

abstract class TransactionsEvent extends Equatable {
  const TransactionsEvent();
  @override
  List<Object?> get props => [];
}

class FetchTransactionsEvent extends TransactionsEvent {}

class FetchTransactionDetailsEvent extends TransactionsEvent {
  final String transactionId;
  const FetchTransactionDetailsEvent(this.transactionId);
  @override
  List<Object?> get props => [transactionId];
}
