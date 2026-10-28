import '../../domain/entities/transfer_fee_quote.dart';

class TransferQuoteModel extends TransferFeeQuote {
  const TransferQuoteModel({
    required super.amount,
    required super.fee,
    required super.totalToPay,
    required super.currency,
  });

  factory TransferQuoteModel.fromJson(Map<String, dynamic> json) {
    return TransferQuoteModel(
      amount: (json['amount'] as num).toDouble(),
      fee: (json['fee'] as num).toDouble(),
      totalToPay: (json['total_to_pay'] as num).toDouble(),
      currency: json['currency'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'amount': amount,
      'fee': fee,
      'total_to_pay': totalToPay,
      'currency': currency,
    };
  }
}
