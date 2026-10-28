import 'package:equatable/equatable.dart';

class CooperativeMemberEntity extends Equatable {
  final String userId;
  final String name;
  final String phoneNumber;
  final String position;
  final double customContributionAmount;
  final double ledgerBalance;
  final double approvedLoanLimit;
  final double claimedDividends;
  final bool autoDebitEnabled;

  const CooperativeMemberEntity({
    required this.userId,
    required this.name,
    required this.phoneNumber,
    required this.position,
    required this.customContributionAmount,
    required this.ledgerBalance,
    required this.approvedLoanLimit,
    required this.claimedDividends,
    required this.autoDebitEnabled,
  });

  @override
  List<Object?> get props => [
        userId,
        name,
        phoneNumber,
        position,
        customContributionAmount,
        ledgerBalance,
        approvedLoanLimit,
        claimedDividends,
        autoDebitEnabled,
      ];
}
