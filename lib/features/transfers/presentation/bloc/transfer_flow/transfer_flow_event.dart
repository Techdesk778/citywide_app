import 'package:equatable/equatable.dart';
import '../../../domain/entities/beneficiary.dart';
import 'transfer_flow_state.dart';

abstract class TransferFlowEvent extends Equatable {
  const TransferFlowEvent();
  @override
  List<Object?> get props => [];
}

class ChangeTransferTypeEvent extends TransferFlowEvent {
  final TransferType type;
  const ChangeTransferTypeEvent(this.type);
  @override
  List<Object?> get props => [type];
}

class ValidateAccountNumberEvent extends TransferFlowEvent {
  final String accountNumber;
  final String? bankCode;
  const ValidateAccountNumberEvent({required this.accountNumber, this.bankCode});
  @override
  List<Object?> get props => [accountNumber, bankCode];
}

class SelectBeneficiaryEvent extends TransferFlowEvent {
  final Beneficiary beneficiary;
  const SelectBeneficiaryEvent(this.beneficiary);
  @override
  List<Object?> get props => [beneficiary];
}

class SetAmountEvent extends TransferFlowEvent {
  final double amount;
  final String? remark;
  const SetAmountEvent({required this.amount, this.remark});
  @override
  List<Object?> get props => [amount, remark];
}

class ConfirmTransferEvent extends TransferFlowEvent {
  final String pin;
  const ConfirmTransferEvent(this.pin);
  @override
  List<Object?> get props => [pin];
}

class ProceedToAmountEvent extends TransferFlowEvent {}

class ResetTransferFlowEvent extends TransferFlowEvent {}
