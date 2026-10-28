import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/update_biometric_settings.dart';
import 'security_event.dart';
import 'security_state.dart';

class SecurityBloc extends Bloc<SecurityEvent, SecurityState> {
  final UpdateBiometricSettings updateBiometricSettings;

  SecurityBloc({required this.updateBiometricSettings}) : super(const SecurityState()) {
    on<ToggleBiometricsEvent>(_onToggleBiometrics);
  }

  Future<void> _onToggleBiometrics(ToggleBiometricsEvent event, Emitter<SecurityState> emit) async {
    emit(state.copyWith(status: SecurityStatus.loading));
    final result = await updateBiometricSettings(event.enabled);
    result.fold(
      (failure) => emit(state.copyWith(status: SecurityStatus.error, errorMessage: failure.message)),
      (_) => emit(state.copyWith(status: SecurityStatus.success, isBiometricsEnabled: event.enabled)),
    );
  }
}
