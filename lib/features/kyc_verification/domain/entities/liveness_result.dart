import 'package:equatable/equatable.dart';

class LivenessResult extends Equatable {
  final bool isPassed;
  final double confidenceScore;
  final String? imagePath;
  final String? sessionId;

  const LivenessResult({
    required this.isPassed,
    required this.confidenceScore,
    this.imagePath,
    this.sessionId,
  });

  @override
  List<Object?> get props => [isPassed, confidenceScore, imagePath, sessionId];
}
