import 'package:equatable/equatable.dart';

enum AjoType { thrift, cooperative }
enum ContributionFrequency { daily, weekly, monthly }

class AjoGroupEntity extends Equatable {
  final String id;
  final String name;
  final AjoType type;
  final ContributionFrequency frequency;
  final String autoDebitDay;
  final double amountPerMember;
  final String adminUserId;
  final String adminName;
  final double totalPoolBalance;
  final int totalMembersCount;
  final bool isCacRegistered;
  final String? cacCertificateUrl;
  final DateTime createdAt;

  const AjoGroupEntity({
    required this.id,
    required this.name,
    required this.type,
    required this.frequency,
    required this.autoDebitDay,
    required this.amountPerMember,
    required this.adminUserId,
    required this.adminName,
    required this.totalPoolBalance,
    required this.totalMembersCount,
    required this.isCacRegistered,
    this.cacCertificateUrl,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        type,
        frequency,
        autoDebitDay,
        amountPerMember,
        adminUserId,
        adminName,
        totalPoolBalance,
        totalMembersCount,
        isCacRegistered,
        cacCertificateUrl,
        createdAt,
      ];
}
