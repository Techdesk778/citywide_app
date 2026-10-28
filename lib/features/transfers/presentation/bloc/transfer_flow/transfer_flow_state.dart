import 'package:equatable/equatable.dart';
import '../../../domain/entities/beneficiary.dart';
import '../../../domain/entities/transfer_result.dart';

enum TransferStatus { initial, validatingAccount, selectingAmount, confirming, loading, success, failure }
enum TransferType { none, citywide, other }

class TransferFlowState extends Equatable {
  final TransferStatus status;
  final TransferType selectedType;
  final Beneficiary? beneficiary;
  final String? recipientName;
  final double? amount;
  final String? remark;
  final TransferResult? transferResult;
  final String? errorMessage;

  const TransferFlowState({
    this.status = TransferStatus.initial,
    this.selectedType = TransferType.none,
    this.beneficiary,
    this.recipientName,
    this.amount,
    this.remark,
    this.transferResult,
    this.errorMessage,
  });

  TransferFlowState copyWith({
    TransferStatus? status,
    TransferType? selectedType,
    Beneficiary? beneficiary,
    String? recipientName,
    double? amount,
    String? remark,
    TransferResult? transferResult,
    String? errorMessage,
  }) {
    return TransferFlowState(
      status: status ?? this.status,
      selectedType: selectedType ?? this.selectedType,
      beneficiary: beneficiary ?? this.beneficiary,
      recipientName: recipientName ?? this.recipientName,
      amount: amount ?? this.amount,
      remark: remark ?? this.remark,
      transferResult: transferResult ?? this.transferResult,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, selectedType, beneficiary, recipientName, amount, remark, transferResult, errorMessage];
}
