import '../../domain/entities/ajo_group.dart';

class AjoGroupModel extends AjoGroupEntity {
  const AjoGroupModel({
    required super.id,
    required super.name,
    required super.type,
    required super.frequency,
    required super.autoDebitDay,
    required super.amountPerMember,
    required super.adminUserId,
    required super.adminName,
    required super.totalPoolBalance,
    required super.totalMembersCount,
    required super.isCacRegistered,
    super.cacCertificateUrl,
    required super.createdAt,
  });

  factory AjoGroupModel.fromJson(Map<String, dynamic> json) {
    return AjoGroupModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      type: json['type'] == 'cooperative' ? AjoType.cooperative : AjoType.thrift,
      frequency: _parseFrequency(json['frequency'] as String?),
      autoDebitDay: json['auto_debit_day'] as String? ?? 'Friday',
      amountPerMember: (json['amount_per_member'] as num?)?.toDouble() ?? 5000.0,
      adminUserId: json['admin_user_id'] as String? ?? '',
      adminName: json['admin_name'] as String? ?? 'Admin',
      totalPoolBalance: (json['total_pool_balance'] as num?)?.toDouble() ?? 0.0,
      totalMembersCount: json['total_members_count'] as int? ?? 1,
      isCacRegistered: json['is_cac_registered'] as bool? ?? false,
      cacCertificateUrl: json['cac_certificate_url'] as String?,
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'type': type.name,
      'frequency': frequency.name,
      'auto_debit_day': autoDebitDay,
      'amount_per_member': amountPerMember,
      'admin_user_id': adminUserId,
      'admin_name': adminName,
      'total_pool_balance': totalPoolBalance,
      'total_members_count': totalMembersCount,
      'is_cac_registered': isCacRegistered,
      'cac_certificate_url': cacCertificateUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }

  static ContributionFrequency _parseFrequency(String? freq) {
    switch (freq?.toLowerCase()) {
      case 'daily':
        return ContributionFrequency.daily;
      case 'monthly':
        return ContributionFrequency.monthly;
      default:
        return ContributionFrequency.weekly;
    }
  }
}
