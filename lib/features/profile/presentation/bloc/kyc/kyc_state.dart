import 'package:equatable/equatable.dart';
import '../../../domain/entities/kyc_status.dart';

enum KYCStatusEnum { initial, loading, loaded, error }

class KYCState extends Equatable {
  final KYCStatusEnum status;
  final KYCStatus? kyc;
  final String? errorMessage;

  const KYCState({
    this.status = KYCStatusEnum.initial,
    this.kyc,
    this.errorMessage,
  });

  KYCState copyWith({
    KYCStatusEnum? status,
    KYCStatus? kyc,
    String? errorMessage,
  }) {
    return KYCState(
      status: status ?? this.status,
      kyc: kyc ?? this.kyc,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, kyc, errorMessage];
}
