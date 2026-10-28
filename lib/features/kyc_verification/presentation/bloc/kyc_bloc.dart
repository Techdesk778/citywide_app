import 'package:citywide_dev/core/usecases/usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_kyc_status.dart';
import '../../domain/usecases/process_liveness_selfie.dart';
import '../../domain/usecases/submit_address_verification.dart';
import '../../domain/usecases/upload_government_id.dart';
import '../../domain/usecases/verify_bvn_nin.dart';
import 'kyc_event.dart';
import 'kyc_state.dart';

class KYCBloc extends Bloc<KYCEvent, KYCState> {
  final GetKYCStatus getKYCStatus;
  final VerifyBvnNin verifyBvnNin;
  final ProcessLivenessSelfie processLivenessSelfie;
  final UploadGovernmentId uploadGovernmentId;
  final SubmitAddressVerification submitAddressVerification;

  KYCBloc({
    required this.getKYCStatus,
    required this.verifyBvnNin,
    required this.processLivenessSelfie,
    required this.uploadGovernmentId,
    required this.submitAddressVerification,
  }) : super(const KYCState()) {
    on<FetchKYCStatusEvent>(_onFetchKYCStatus);
    on<SubmitBvnNinEvent>(_onSubmitBvnNin);
    on<ProcessLivenessCheckEvent>(_onProcessLivenessCheck);
    on<UploadGovernmentIdEvent>(_onUploadGovernmentId);
    on<SubmitAddressVerificationEvent>(_onSubmitAddressVerification);
  }

  Future<void> _onFetchKYCStatus(FetchKYCStatusEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStepStatus.loading));
    final result = await getKYCStatus(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: KYCStepStatus.failure,
        errorMessage: failure.message,
      )),
      (kycStatus) => emit(state.copyWith(
        status: KYCStepStatus.success,
        kycStatus: kycStatus,
      )),
    );
  }

  Future<void> _onSubmitBvnNin(SubmitBvnNinEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStepStatus.loading));
    final result = await verifyBvnNin(VerifyBvnNinParams(bvn: event.bvn, nin: event.nin));
    await result.fold(
      (failure) async => emit(state.copyWith(
        status: KYCStepStatus.failure,
        errorMessage: failure.message,
      )),
      (_) async {
        final statusResult = await getKYCStatus(NoParams());
        statusResult.fold(
          (failure) => emit(state.copyWith(
            status: KYCStepStatus.success,
            successMessage: 'BVN/NIN verified successfully! Account Number assigned.',
          )),
          (updatedStatus) => emit(state.copyWith(
            status: KYCStepStatus.success,
            kycStatus: updatedStatus,
            successMessage: 'BVN/NIN verified successfully! Account Number assigned.',
          )),
        );
      },
    );
  }

  Future<void> _onProcessLivenessCheck(ProcessLivenessCheckEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStepStatus.loading));
    final result = await processLivenessSelfie(ProcessLivenessParams(imagePath: event.imagePath));
    await result.fold(
      (failure) async => emit(state.copyWith(
        status: KYCStepStatus.failure,
        errorMessage: failure.message,
      )),
      (livenessResult) async {
        final statusResult = await getKYCStatus(NoParams());
        statusResult.fold(
          (_) => emit(state.copyWith(
            status: KYCStepStatus.success,
            livenessResult: livenessResult,
            successMessage: 'Liveness check passed successfully!',
          )),
          (updatedStatus) => emit(state.copyWith(
            status: KYCStepStatus.success,
            kycStatus: updatedStatus,
            livenessResult: livenessResult,
            successMessage: 'Liveness check passed successfully!',
          )),
        );
      },
    );
  }

  Future<void> _onUploadGovernmentId(UploadGovernmentIdEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStepStatus.loading));
    final result = await uploadGovernmentId(UploadGovernmentIdParams(
      documentType: event.documentType,
      documentNumber: event.documentNumber,
      filePath: event.filePath,
      expiryDate: event.expiryDate,
    ));
    await result.fold(
      (failure) async => emit(state.copyWith(
        status: KYCStepStatus.failure,
        errorMessage: failure.message,
      )),
      (document) async {
        final statusResult = await getKYCStatus(NoParams());
        statusResult.fold(
          (_) => emit(state.copyWith(
            status: KYCStepStatus.success,
            uploadedDocument: document,
            successMessage: 'Government ID uploaded successfully!',
          )),
          (updatedStatus) => emit(state.copyWith(
            status: KYCStepStatus.success,
            kycStatus: updatedStatus,
            uploadedDocument: document,
            successMessage: 'Government ID uploaded successfully!',
          )),
        );
      },
    );
  }

  Future<void> _onSubmitAddressVerification(SubmitAddressVerificationEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStepStatus.loading));
    final result = await submitAddressVerification(SubmitAddressParams(
      street: event.street,
      city: event.city,
      state: event.state,
      utilityBillPath: event.utilityBillPath,
    ));
    await result.fold(
      (failure) async => emit(state.copyWith(
        status: KYCStepStatus.failure,
        errorMessage: failure.message,
      )),
      (_) async {
        final statusResult = await getKYCStatus(NoParams());
        statusResult.fold(
          (_) => emit(state.copyWith(
            status: KYCStepStatus.success,
            successMessage: 'Address proof submitted for verification!',
          )),
          (updatedStatus) => emit(state.copyWith(
            status: KYCStepStatus.success,
            kycStatus: updatedStatus,
            successMessage: 'Address proof submitted for verification!',
          )),
        );
      },
    );
  }
}
