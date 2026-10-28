import '../../domain/entities/thrift_member.dart';

class ThriftMemberModel extends ThriftMemberEntity {
  const ThriftMemberModel({
    required super.userId,
    required super.name,
    required super.phoneNumber,
    required super.payoutPosition,
    required super.payoutUniqueId,
    required super.payoutDate,
    required super.starRating,
    required super.isDefaulter,
    required super.missedPaymentsCount,
    required super.hasCollectedPayout,
  });

  factory ThriftMemberModel.fromJson(Map<String, dynamic> json) {
    return ThriftMemberModel(
      userId: json['user_id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      phoneNumber: json['phone_number'] as String? ?? '',
      payoutPosition: json['payout_position'] as int? ?? 1,
      payoutUniqueId: json['payout_unique_id'] as String? ?? '',
      payoutDate: json['payout_date'] != null ? DateTime.parse(json['payout_date'] as String) : DateTime.now(),
      starRating: (json['star_rating'] as num?)?.toDouble() ?? 5.0,
      isDefaulter: json['is_defaulter'] as bool? ?? false,
      missedPaymentsCount: json['missed_payments_count'] as int? ?? 0,
      hasCollectedPayout: json['has_collected_payout'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'name': name,
      'phone_number': phoneNumber,
      'payout_position': payoutPosition,
      'payout_unique_id': payoutUniqueId,
      'payout_date': payoutDate.toIso8601String(),
      'star_rating': starRating,
      'is_defaulter': isDefaulter,
      'missed_payments_count': missedPaymentsCount,
      'has_collected_payout': hasCollectedPayout,
    };
  }
}
