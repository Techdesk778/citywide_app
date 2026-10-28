import 'package:equatable/equatable.dart';
import '../../domain/entities/ajo_group.dart';

abstract class AjoEvent extends Equatable {
  const AjoEvent();

  @override
  List<Object?> get props => [];
}

class FetchUserAjoGroupsEvent extends AjoEvent {
  final String userId;

  const FetchUserAjoGroupsEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}

class CreateThriftGroupEvent extends AjoEvent {
  final String name;
  final ContributionFrequency frequency;
  final String autoDebitDay;
  final double fixedAmount;
  final String adminUserId;
  final String adminName;
  final List<String> invitedPhoneNumbers;

  const CreateThriftGroupEvent({
    required this.name,
    required this.frequency,
    required this.autoDebitDay,
    required this.fixedAmount,
    required this.adminUserId,
    required this.adminName,
    required this.invitedPhoneNumbers,
  });

  @override
  List<Object?> get props => [name, frequency, autoDebitDay, fixedAmount, adminUserId, adminName, invitedPhoneNumbers];
}

class CreateCooperativeGroupEvent extends AjoEvent {
  final String name;
  final bool isCacRegistered;
  final String? cacCertificateUrl;
  final ContributionFrequency frequency;
  final String adminUserId;
  final String adminName;
  final List<String> invitedPhoneNumbers;

  const CreateCooperativeGroupEvent({
    required this.name,
    required this.isCacRegistered,
    this.cacCertificateUrl,
    required this.frequency,
    required this.adminUserId,
    required this.adminName,
    required this.invitedPhoneNumbers,
  });

  @override
  List<Object?> get props => [name, isCacRegistered, cacCertificateUrl, frequency, adminUserId, adminName, invitedPhoneNumbers];
}

class FetchGroupMembersEvent extends AjoEvent {
  final String groupId;
  final AjoType type;

  const FetchGroupMembersEvent({required this.groupId, required this.type});

  @override
  List<Object?> get props => [groupId, type];
}

class RequestWithdrawalEvent extends AjoEvent {
  final String groupId;
  final String userId;
  final double amount;

  const RequestWithdrawalEvent({required this.groupId, required this.userId, required this.amount});

  @override
  List<Object?> get props => [groupId, userId, amount];
}

class FundLedgerEvent extends AjoEvent {
  final String groupId;
  final String userId;
  final double amount;

  const FundLedgerEvent({required this.groupId, required this.userId, required this.amount});

  @override
  List<Object?> get props => [groupId, userId, amount];
}

class ReportFraudEvent extends AjoEvent {
  final String groupId;
  final String reporterUserId;
  final String suspectUserId;
  final String reason;

  const ReportFraudEvent({
    required this.groupId,
    required this.reporterUserId,
    required this.suspectUserId,
    required this.reason,
  });

  @override
  List<Object?> get props => [groupId, reporterUserId, suspectUserId, reason];
}
