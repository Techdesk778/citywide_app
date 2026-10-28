import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/entities/beneficiary.dart';
import '../../../domain/entities/transfer_request.dart';
import '../../../domain/usecases/process_transfer.dart';
import 'transfer_flow_event.dart';
import 'transfer_flow_state.dart';

class TransferFlowBloc extends Bloc<TransferFlowEvent, TransferFlowState> {
  final ProcessTransfer processTransfer;

  TransferFlowBloc({required this.processTransfer}) : super(const TransferFlowState()) {
    on<ChangeTransferTypeEvent>((event, emit) {
      emit(state.copyWith(
        selectedType: event.type,
        recipientName: null,
        errorMessage: null,
        status: TransferStatus.initial,
      ));
    });

    on<ValidateAccountNumberEvent>(_onValidateAccount);

    on<SelectBeneficiaryEvent>((event, emit) {
      emit(state.copyWith(
        status: TransferStatus.selectingAmount,
        beneficiary: event.beneficiary,
      ));
    });

    on<SetAmountEvent>((event, emit) {
      emit(state.copyWith(
        status: TransferStatus.confirming,
        amount: event.amount,
        remark: event.remark,
      ));
    });

    on<ConfirmTransferEvent>(_onConfirmTransfer);
    on<ProceedToAmountEvent>((event, emit) {
      emit(state.copyWith(status: TransferStatus.selectingAmount));
    });

    on<ResetTransferFlowEvent>((_, emit) => emit(const TransferFlowState()));
  }

  Future<void> _onValidateAccount(ValidateAccountNumberEvent event, Emitter<TransferFlowState> emit) async {
    emit(state.copyWith(status: TransferStatus.validatingAccount, errorMessage: null, recipientName: null));

    // ============================================================
    // IMPLEMENTATION POINT: REAL BACKEND CALL
    // In production, you would call a UseCase here:
    // final result = await validateAccountNumberUseCase(params);
    // ============================================================

    // SIMULATED MOCK DATA LOGIC
    await Future.delayed(const Duration(seconds: 1));

    String prefix = '';
    if (event.bankCode != null) {
      prefix = '[${event.bankCode!.toUpperCase()}] ';
    }

    if (event.accountNumber == '1234567890') {
      final beneficiary = Beneficiary(
        beneficiaryId: 'res_123',
        fullName: '${prefix}JOHN DOE ADAMS',
        accountNumber: event.accountNumber,
        bankName: event.bankCode ?? 'Citywide',
        bankCode: event.bankCode ?? '001',
      );
      emit(state.copyWith(
        status: TransferStatus.initial,
        recipientName: beneficiary.fullName,
        beneficiary: beneficiary,
      ));
    } else if (event.accountNumber == '0987654321') {
      final beneficiary = Beneficiary(
        beneficiaryId: 'res_456',
        fullName: '${prefix}SARAH SMITH WILLIAMS',
        accountNumber: event.accountNumber,
        bankName: event.bankCode ?? 'Citywide',
        bankCode: event.bankCode ?? '001',
      );
      emit(state.copyWith(
        status: TransferStatus.initial,
        recipientName: beneficiary.fullName,
        beneficiary: beneficiary,
      ));
    } else {
      emit(state.copyWith(
        status: TransferStatus.initial,
        errorMessage: 'Account not found in ${event.bankCode ?? 'this bank'}.',
      ));
    }
  }

  Future<void> _onConfirmTransfer(ConfirmTransferEvent event, Emitter<TransferFlowState> emit) async {
    if (state.beneficiary == null || state.amount == null) {
      emit(state.copyWith(
        status: TransferStatus.failure,
        errorMessage: 'Transfer details are incomplete.',
      ));
      return;
    }

    emit(state.copyWith(status: TransferStatus.loading));
    
    try {
      final request = TransferRequest(
        beneficiary: state.beneficiary!,
        amount: state.amount!,
        remark: state.remark,
        transactionPin: event.pin,
      );

      final result = await processTransfer(request);
      
      result.fold(
        (failure) => emit(state.copyWith(
          status: TransferStatus.failure,
          errorMessage: failure.message,
        )),
        (result) => emit(state.copyWith(
          status: TransferStatus.success,
          transferResult: result,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        status: TransferStatus.failure,
        errorMessage: 'An unexpected error occurred: ${e.toString()}',
      ));
    }
  }
}
