import 'package:equatable/equatable.dart';

enum KYCTier { unverified, tier1, tier2, tier3 }

class KYCStatusEntity extends Equatable {
  final KYCTier tier;
  final bool isBvnVerified;
  final bool isNinVerified;
  final bool isLivenessVerified;
  final bool isIdVerified;
  final bool isAddressVerified;
  final double dailyLimit;
  final double singleTransactionLimit;
  final String? rejectionReason;

  const KYCStatusEntity({
    required this.tier,
    required this.isBvnVerified,
    required this.isNinVerified,
    required this.isLivenessVerified,
    required this.isIdVerified,
    required this.isAddressVerified,
    required this.dailyLimit,
    required this.singleTransactionLimit,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [
        tier,
        isBvnVerified,
        isNinVerified,
        isLivenessVerified,
        isIdVerified,
        isAddressVerified,
        dailyLimit,
        singleTransactionLimit,
        rejectionReason,
      ];
}
