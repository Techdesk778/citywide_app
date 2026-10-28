import 'package:equatable/equatable.dart';
import 'beneficiary.dart';

class TransferRequest extends Equatable {
  final Beneficiary beneficiary;
  final double amount;
  final String? remark;
  final String? transactionPin;

  const TransferRequest({
    required this.beneficiary,
    required this.amount,
    this.remark,
    this.transactionPin,
  });

  @override
  List<Object?> get props => [beneficiary, amount, remark, transactionPin];
}
