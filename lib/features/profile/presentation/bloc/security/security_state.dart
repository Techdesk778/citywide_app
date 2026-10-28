import 'package:equatable/equatable.dart';

enum SecurityStatus { initial, loading, success, error }

class SecurityState extends Equatable {
  final SecurityStatus status;
  final bool isBiometricsEnabled;
  final String? errorMessage;

  const SecurityState({
    this.status = SecurityStatus.initial,
    this.isBiometricsEnabled = false,
    this.errorMessage,
  });

  SecurityState copyWith({
    SecurityStatus? status,
    bool? isBiometricsEnabled,
    String? errorMessage,
  }) {
    return SecurityState(
      status: status ?? this.status,
      isBiometricsEnabled: isBiometricsEnabled ?? this.isBiometricsEnabled,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, isBiometricsEnabled, errorMessage];
}
