import '../../domain/entities/cooperative_member.dart';

class CooperativeMemberModel extends CooperativeMemberEntity {
  const CooperativeMemberModel({
    required super.userId,
    required super.name,
    required super.phoneNumber,
    required super.position,
    required super.customContributionAmount,
    required super.ledgerBalance,
    required super.approvedLoanLimit,
    required super.claimedDividends,
    required super.autoDebitEnabled,
  });

  factory CooperativeMemberModel.fromJson(Map<String, dynamic> json) {
    return CooperativeMemberModel(
      userId: json['user_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      position: json['position'] as String? ?? 'Member',
      customContributionAmount: (json['custom_contribution_amount'] as num?)?.toDouble() ?? 10000.0,
      ledgerBalance: (json['ledger_balance'] as num?)?.toDouble() ?? 50000.0,
      approvedLoanLimit: (json['approved_loan_limit'] as num?)?.toDouble() ?? 200000.0,
      claimedDividends: (json['claimed_dividends'] as num?)?.toDouble() ?? 15000.0,
      autoDebitEnabled: json['auto_debit_enabled'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'name': name,
      'phone_number': phoneNumber,
      'position': position,
      'custom_contribution_amount': customContributionAmount,
      'ledger_balance': ledgerBalance,
      'approved_loan_limit': approvedLoanLimit,
      'claimed_dividends': claimedDividends,
      'auto_debit_enabled': autoDebitEnabled,
    };
  }
}
