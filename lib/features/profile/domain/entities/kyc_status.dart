import 'package:equatable/equatable.dart';

enum KYCLevel { unverified, level1, level2, level3 }

class KYCStatus extends Equatable {
  final KYCLevel level;
  final bool isBvnVerified;
  final bool isIdVerified;
  final bool isAddressVerified;
  final String? rejectionReason;

  const KYCStatus({
    required this.level,
    required this.isBvnVerified,
    required this.isIdVerified,
    required this.isAddressVerified,
    this.rejectionReason,
  });

  @override
  List<Object?> get props => [level, isBvnVerified, isIdVerified, isAddressVerified, rejectionReason];
}
