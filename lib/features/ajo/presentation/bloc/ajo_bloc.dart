import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/ajo_group.dart';
import '../../domain/repositories/ajo_repository.dart';
import '../../domain/usecases/create_cooperative_group.dart';
import '../../domain/usecases/create_thrift_group.dart';
import '../../domain/usecases/report_fraud_alert.dart';
import '../../domain/usecases/request_cooperative_withdrawal.dart';
import 'ajo_event.dart';
import 'ajo_state.dart';

class AjoBloc extends Bloc<AjoEvent, AjoState> {
  final AjoRepository repository;
  final CreateThriftGroup createThriftGroup;
  final CreateCooperativeGroup createCooperativeGroup;
  final RequestCooperativeWithdrawal requestCooperativeWithdrawal;
  final ReportFraudAlert reportFraudAlert;

  AjoBloc({
    required this.repository,
    required this.createThriftGroup,
    required this.createCooperativeGroup,
    required this.requestCooperativeWithdrawal,
    required this.reportFraudAlert,
  }) : super(const AjoState()) {
    on<FetchUserAjoGroupsEvent>(_onFetchUserAjoGroups);
    on<CreateThriftGroupEvent>(_onCreateThriftGroup);
    on<CreateCooperativeGroupEvent>(_onCreateCooperativeGroup);
    on<FetchGroupMembersEvent>(_onFetchGroupMembers);
    on<RequestWithdrawalEvent>(_onRequestWithdrawal);
    on<FundLedgerEvent>(_onFundLedger);
    on<ReportFraudEvent>(_onReportFraud);
  }

  Future<void> _onFetchUserAjoGroups(FetchUserAjoGroupsEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await repository.getUserAjoGroups(event.userId);
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (groups) => emit(state.copyWith(status: AjoStatus.loaded, userGroups: groups)),
    );
  }

  Future<void> _onCreateThriftGroup(CreateThriftGroupEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await createThriftGroup(CreateThriftParams(
      name: event.name,
      frequency: event.frequency,
      autoDebitDay: event.autoDebitDay,
      fixedAmount: event.fixedAmount,
      adminUserId: event.adminUserId,
      adminName: event.adminName,
      invitedPhoneNumbers: event.invitedPhoneNumbers,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (group) => emit(state.copyWith(
        status: AjoStatus.loaded,
        selectedGroup: group,
        successMessage: 'Thrift Group "${group.name}" created successfully!',
      )),
    );
  }

  Future<void> _onCreateCooperativeGroup(CreateCooperativeGroupEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await createCooperativeGroup(CreateCooperativeParams(
      name: event.name,
      isCacRegistered: event.isCacRegistered,
      cacCertificateUrl: event.cacCertificateUrl,
      frequency: event.frequency,
      adminUserId: event.adminUserId,
      adminName: event.adminName,
      invitedPhoneNumbers: event.invitedPhoneNumbers,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (group) => emit(state.copyWith(
        status: AjoStatus.loaded,
        selectedGroup: group,
        successMessage: 'Cooperative Society "${group.name}" created successfully!',
      )),
    );
  }

  Future<void> _onFetchGroupMembers(FetchGroupMembersEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    if (event.type == AjoType.thrift) {
      final res = await repository.getThriftMembers(event.groupId);
      res.fold(
        (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
        (members) => emit(state.copyWith(status: AjoStatus.loaded, thriftMembers: members)),
      );
    } else {
      final res = await repository.getCooperativeMembers(event.groupId);
      res.fold(
        (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
        (members) => emit(state.copyWith(status: AjoStatus.loaded, coopMembers: members)),
      );
    }
  }

  Future<void> _onRequestWithdrawal(RequestWithdrawalEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await requestCooperativeWithdrawal(RequestCooperativeWithdrawalParams(
      groupId: event.groupId,
      userId: event.userId,
      amount: event.amount,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (_) => emit(state.copyWith(
        status: AjoStatus.loaded,
        successMessage: 'Withdrawal request of ₦${event.amount.toStringAsFixed(0)} submitted for Admin & Committee approval.',
      )),
    );
  }

  Future<void> _onFundLedger(FundLedgerEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await repository.fundCooperativeLedger(
      groupId: event.groupId,
      userId: event.userId,
      amount: event.amount,
    );
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (_) => emit(state.copyWith(
        status: AjoStatus.loaded,
        successMessage: 'Ledger successfully credited with ₦${event.amount.toStringAsFixed(0)}!',
      )),
    );
  }

  Future<void> _onReportFraud(ReportFraudEvent event, Emitter<AjoState> emit) async {
    emit(state.copyWith(status: AjoStatus.loading));
    final res = await reportFraudAlert(ReportFraudParams(
      groupId: event.groupId,
      reporterUserId: event.reporterUserId,
      suspectUserId: event.suspectUserId,
      reason: event.reason,
    ));
    res.fold(
      (f) => emit(state.copyWith(status: AjoStatus.failure, errorMessage: f.message)),
      (_) => emit(state.copyWith(
        status: AjoStatus.loaded,
        successMessage: 'Fraud alert filed and submitted to compliance audit team.',
      )),
    );
  }
}
