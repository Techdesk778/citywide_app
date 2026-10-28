import 'package:equatable/equatable.dart';

class ThriftMemberEntity extends Equatable {
  final String userId;
  final String name;
  final String phoneNumber;
  final int payoutPosition;
  final String payoutUniqueId;
  final DateTime payoutDate;
  final double starRating;
  final bool isDefaulter;
  final int missedPaymentsCount;
  final bool hasCollectedPayout;

  const ThriftMemberEntity({
    required this.userId,
    required this.name,
    required this.phoneNumber,
    required this.payoutPosition,
    required this.payoutUniqueId,
    required this.payoutDate,
    required this.starRating,
    required this.isDefaulter,
    required this.missedPaymentsCount,
    required this.hasCollectedPayout,
  });

  @override
  List<Object?> get props => [
        userId,
        name,
        phoneNumber,
        payoutPosition,
        payoutUniqueId,
        payoutDate,
        starRating,
        isDefaulter,
        missedPaymentsCount,
        hasCollectedPayout,
      ];
}
