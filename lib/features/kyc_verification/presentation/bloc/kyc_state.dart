import 'package:equatable/equatable.dart';
import '../../domain/entities/kyc_status.dart';
import '../../domain/entities/liveness_result.dart';
import '../../domain/entities/verification_document.dart';

enum KYCStepStatus { initial, loading, success, failure }

class KYCState extends Equatable {
  final KYCStepStatus status;
  final KYCStatusEntity? kycStatus;
  final LivenessResult? livenessResult;
  final VerificationDocument? uploadedDocument;
  final String? errorMessage;
  final String? successMessage;

  const KYCState({
    this.status = KYCStepStatus.initial,
    this.kycStatus,
    this.livenessResult,
    this.uploadedDocument,
    this.errorMessage,
    this.successMessage,
  });

  KYCState copyWith({
    KYCStepStatus? status,
    KYCStatusEntity? kycStatus,
    LivenessResult? livenessResult,
    VerificationDocument? uploadedDocument,
    String? errorMessage,
    String? successMessage,
  }) {
    return KYCState(
      status: status ?? this.status,
      kycStatus: kycStatus ?? this.kycStatus,
      livenessResult: livenessResult ?? this.livenessResult,
      uploadedDocument: uploadedDocument ?? this.uploadedDocument,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        kycStatus,
        livenessResult,
        uploadedDocument,
        errorMessage,
        successMessage,
      ];
}
