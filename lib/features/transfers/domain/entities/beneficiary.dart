import 'package:equatable/equatable.dart';

class Beneficiary extends Equatable {
  final String beneficiaryId;
  final String fullName;
  final String accountNumber;
  final String bankName;
  final String bankCode;
  final String? profileImage;

  const Beneficiary({
    required this.beneficiaryId,
    required this.fullName,
    required this.accountNumber,
    required this.bankName,
    required this.bankCode,
    this.profileImage,
  });

  @override
  List<Object?> get props => [beneficiaryId, fullName, accountNumber, bankName, bankCode, profileImage];
}
