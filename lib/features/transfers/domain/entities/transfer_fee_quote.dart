import 'package:equatable/equatable.dart';

class TransferFeeQuote extends Equatable {
  final double amount;
  final double fee;
  final double totalToPay;
  final String currency;

  const TransferFeeQuote({
    required this.amount,
    required this.fee,
    required this.totalToPay,
    required this.currency,
  });

  @override
  List<Object?> get props => [amount, fee, totalToPay, currency];
}
