import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/confirm_escrow_delivery.dart';
import '../../domain/usecases/file_escrow_dispute.dart';
import '../../domain/usecases/initiate_international_escrow.dart';
import '../../domain/usecases/initiate_local_escrow.dart';
import '../../domain/repositories/escrow_repository.dart';
import 'escrow_event.dart';
import 'escrow_state.dart';

class EscrowBloc extends Bloc<EscrowEvent, EscrowState> {
  final EscrowRepository repository;
  final InitiateLocalEscrow initiateLocalEscrow;
  final InitiateInternationalEscrow initiateInternationalEscrow;
  final ConfirmEscrowDelivery confirmEscrowDelivery;
  final FileEscrowDispute fileEscrowDispute;

  EscrowBloc({
    required this.repository,
    required this.initiateLocalEscrow,
    required this.initiateInternationalEscrow,
    required this.confirmEscrowDelivery,
    required this.fileEscrowDispute,
  }) : super(const EscrowState()) {
    on<FetchActiveEscrowsEvent>(_onFetchActiveEscrows);
    on<InitiateLocalEscrowEvent>(_onInitiateLocalEscrow);
    on<InitiateInternationalEscrowEvent>(_onInitiateInternationalEscrow);
    on<ConfirmDeliveryEvent>(_onConfirmDelivery);
    on<FileDisputeEvent>(_onFileDispute);
  }

  Future<void> _onFetchActiveEscrows(FetchActiveEscrowsEvent event, Emitter<EscrowState> emit) async {
    emit(state.copyWith(status: EscrowStatusEnum.loading));
    final res = await repository.getActiveEscrows(event.userId);
    res.fold(
      (f) => emit(state.copyWith(status: EscrowStatusEnum.failure, errorMessage: f.message)),
      (list) => emit(state.copyWith(status: EscrowStatusEnum.loaded, activeEscrows: list)),
    );
  }

  Future<void> _onInitiateLocalEscrow(InitiateLocalEscrowEvent event, Emitter<EscrowState> emit) async {
    emit(state.copyWith(status: EscrowStatusEnum.loading));
    final res = await initiateLocalEscrow(InitiateLocalEscrowParams(
      category: event.category,
      amount: event.amount,
      recipientAccountNumber: event.recipientAccountNumber,
      bankCode: event.bankCode,
      reason: event.reason,
      recipientContact: event.recipientContact,
      deliveryDuration: event.deliveryDuration,
      initiatorUserId: event.initiatorUserId,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: EscrowStatusEnum.failure, errorMessage: f.message)),
      (escrow) => emit(state.copyWith(
        status: EscrowStatusEnum.loaded,
        selectedEscrow: escrow,
        successMessage: 'Local Escrow initiated! Invite sent to ${event.recipientContact}. Escrow Fee: ₦100',
      )),
    );
  }

  Future<void> _onInitiateInternationalEscrow(InitiateInternationalEscrowEvent event, Emitter<EscrowState> emit) async {
    emit(state.copyWith(status: EscrowStatusEnum.loading));
    final res = await initiateInternationalEscrow(InitiateInternationalEscrowParams(
      productType: event.productType,
      shipmentQuantity: event.shipmentQuantity,
      originCountry: event.originCountry,
      destinationCountry: event.destinationCountry,
      amount: event.amount,
      currency: event.currency,
      logisticsMethod: event.logisticsMethod,
      recipientEmail: event.recipientEmail,
      initiatorUserId: event.initiatorUserId,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: EscrowStatusEnum.failure, errorMessage: f.message)),
      (escrow) => emit(state.copyWith(
        status: EscrowStatusEnum.loaded,
        selectedEscrow: escrow,
        successMessage: 'International Escrow initiated! Email sent to ${event.recipientEmail}. Escrow Fee: \$2.00',
      )),
    );
  }

  Future<void> _onConfirmDelivery(ConfirmDeliveryEvent event, Emitter<EscrowState> emit) async {
    emit(state.copyWith(status: EscrowStatusEnum.loading));
    final res = await confirmEscrowDelivery(ConfirmDeliveryParams(escrowId: event.escrowId));
    res.fold(
      (f) => emit(state.copyWith(status: EscrowStatusEnum.failure, errorMessage: f.message)),
      (_) => emit(state.copyWith(
        status: EscrowStatusEnum.loaded,
        successMessage: 'Delivery confirmed and payment receipt released to recipient!',
      )),
    );
  }

  Future<void> _onFileDispute(FileDisputeEvent event, Emitter<EscrowState> emit) async {
    emit(state.copyWith(status: EscrowStatusEnum.loading));
    final res = await fileEscrowDispute(FileDisputeParams(escrowId: event.escrowId, reason: event.reason));
    res.fold(
      (f) => emit(state.copyWith(status: EscrowStatusEnum.failure, errorMessage: f.message)),
      (_) => emit(state.copyWith(
        status: EscrowStatusEnum.loaded,
        successMessage: 'Dispute filed. Escrow funds locked pending arbitration review.',
      )),
    );
  }
}
