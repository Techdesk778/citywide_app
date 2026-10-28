import '../../domain/entities/kyc_status.dart';

class KYCStatusModel extends KYCStatusEntity {
  const KYCStatusModel({
    required super.tier,
    required super.isBvnVerified,
    required super.isNinVerified,
    required super.isLivenessVerified,
    required super.isIdVerified,
    required super.isAddressVerified,
    required super.dailyLimit,
    required super.singleTransactionLimit,
    super.rejectionReason,
  });

  factory KYCStatusModel.fromJson(Map<String, dynamic> json) {
    return KYCStatusModel(
      tier: _parseTier(json['tier'] as String?),
      isBvnVerified: json['is_bvn_verified'] as bool? ?? false,
      isNinVerified: json['is_nin_verified'] as bool? ?? false,
      isLivenessVerified: json['is_liveness_verified'] as bool? ?? false,
      isIdVerified: json['is_id_verified'] as bool? ?? false,
      isAddressVerified: json['is_address_verified'] as bool? ?? false,
      dailyLimit: (json['daily_limit'] as num?)?.toDouble() ?? 50000.0,
      singleTransactionLimit: (json['single_transaction_limit'] as num?)?.toDouble() ?? 50000.0,
      rejectionReason: json['rejection_reason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tier': tier.name,
      'is_bvn_verified': isBvnVerified,
      'is_nin_verified': isNinVerified,
      'is_liveness_verified': isLivenessVerified,
      'is_id_verified': isIdVerified,
      'is_address_verified': isAddressVerified,
      'daily_limit': dailyLimit,
      'single_transaction_limit': singleTransactionLimit,
      'rejection_reason': rejectionReason,
    };
  }

  static KYCTier _parseTier(String? tierStr) {
    switch (tierStr?.toLowerCase()) {
      case 'tier1':
        return KYCTier.tier1;
      case 'tier2':
        return KYCTier.tier2;
      case 'tier3':
        return KYCTier.tier3;
      default:
        return KYCTier.unverified;
    }
  }
}
