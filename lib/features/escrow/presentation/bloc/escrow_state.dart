import 'package:equatable/equatable.dart';
import '../../domain/entities/escrow_transaction.dart';

enum EscrowStatusEnum { initial, loading, loaded, failure }

class EscrowState extends Equatable {
  final EscrowStatusEnum status;
  final List<EscrowTransactionEntity> activeEscrows;
  final EscrowTransactionEntity? selectedEscrow;
  final String? errorMessage;
  final String? successMessage;

  const EscrowState({
    this.status = EscrowStatusEnum.initial,
    this.activeEscrows = const [],
    this.selectedEscrow,
    this.errorMessage,
    this.successMessage,
  });

  EscrowState copyWith({
    EscrowStatusEnum? status,
    List<EscrowTransactionEntity>? activeEscrows,
    EscrowTransactionEntity? selectedEscrow,
    String? errorMessage,
    String? successMessage,
  }) {
    return EscrowState(
      status: status ?? this.status,
      activeEscrows: activeEscrows ?? this.activeEscrows,
      selectedEscrow: selectedEscrow ?? this.selectedEscrow,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [status, activeEscrows, selectedEscrow, errorMessage, successMessage];
}
