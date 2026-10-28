import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/profile_repository.dart';
import '../../../domain/usecases/submit_kyc_document.dart';
import 'kyc_event.dart';
import 'kyc_state.dart';

class KYCBloc extends Bloc<KYCEvent, KYCState> {
  final ProfileRepository repository; // Simplified for this boilerplate
  final SubmitKYCDocument submitKYCDocument;

  KYCBloc({
    required this.repository,
    required this.submitKYCDocument,
  }) : super(const KYCState()) {
    on<FetchKYCStatusEvent>(_onFetchStatus);
    on<SubmitKYCDocumentEvent>(_onSubmitDocument);
  }

  Future<void> _onFetchStatus(FetchKYCStatusEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStatusEnum.loading));
    final result = await repository.getKYCStatus();
    result.fold(
      (failure) => emit(state.copyWith(status: KYCStatusEnum.error, errorMessage: failure.message)),
      (kyc) => emit(state.copyWith(status: KYCStatusEnum.loaded, kyc: kyc)),
    );
  }

  Future<void> _onSubmitDocument(SubmitKYCDocumentEvent event, Emitter<KYCState> emit) async {
    emit(state.copyWith(status: KYCStatusEnum.loading));
    final result = await submitKYCDocument(SubmitKYCParams(documentType: event.type, documentPath: event.path));
    result.fold(
      (failure) => emit(state.copyWith(status: KYCStatusEnum.error, errorMessage: failure.message)),
      (kyc) => emit(state.copyWith(status: KYCStatusEnum.loaded, kyc: kyc)),
    );
  }
}
