import 'package:equatable/equatable.dart';

enum ThreatType { rootJailbreak, fridaHooking, sslPinningFailure, replayAttack, debuggerAttached }

class ThreatEvent extends Equatable {
  final ThreatType type;
  final String description;
  final DateTime timestamp;

  const ThreatEvent({
    required this.type,
    required this.description,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'description': description,
        'timestamp': timestamp.toIso8601String(),
      };

  @override
  List<Object?> get props => [type, description, timestamp];
}
