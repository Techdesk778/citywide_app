import 'package:equatable/equatable.dart';

abstract class SecurityEvent extends Equatable {
  const SecurityEvent();
  @override
  List<Object?> get props => [];
}

class ToggleBiometricsEvent extends SecurityEvent {
  final bool enabled;
  const ToggleBiometricsEvent(this.enabled);
  @override
  List<Object?> get props => [enabled];
}
