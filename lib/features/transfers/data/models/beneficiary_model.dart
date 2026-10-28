import '../../domain/entities/beneficiary.dart';

class BeneficiaryModel extends Beneficiary {
  const BeneficiaryModel({
    required super.beneficiaryId,
    required super.fullName,
    required super.accountNumber,
    required super.bankName,
    required super.bankCode,
    super.profileImage,
  });

  factory BeneficiaryModel.fromJson(Map<String, dynamic> json) {
    return BeneficiaryModel(
      beneficiaryId: json['beneficiaryId'] as String,
      fullName: json['full_name'] as String,
      accountNumber: json['account_number'] as String,
      bankName: json['bank_name'] as String,
      bankCode: json['bank_code'] as String,
      profileImage: json['profile_image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'beneficiaryId': beneficiaryId,
      'full_name': fullName,
      'account_number': accountNumber,
      'bank_name': bankName,
      'bank_code': bankCode,
      'profile_image': profileImage,
    };
  }
}
