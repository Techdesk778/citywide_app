import '../../domain/entities/kyc_status.dart';

class KYCStatusModel extends KYCStatus {
  const KYCStatusModel({
    required super.level,
    required super.isBvnVerified,
    required super.isIdVerified,
    required super.isAddressVerified,
    super.rejectionReason,
  });

  factory KYCStatusModel.fromJson(Map<String, dynamic> json) {
    return KYCStatusModel(
      level: KYCLevel.values.byName(json['level'] as String),
      isBvnVerified: json['is_bvn_verified'] as bool,
      isIdVerified: json['is_id_verified'] as bool,
      isAddressVerified: json['is_address_verified'] as bool,
      rejectionReason: json['rejection_reason'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'level': level.name,
      'is_bvn_verified': isBvnVerified,
      'is_id_verified': isIdVerified,
      'is_address_verified': isAddressVerified,
      'rejection_reason': rejectionReason,
    };
  }
}
