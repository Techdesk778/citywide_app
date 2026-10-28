import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/get_beneficiaries.dart';
import 'beneficiary_event.dart';
import 'beneficiary_state.dart';

class BeneficiaryBloc extends Bloc<BeneficiaryEvent, BeneficiaryState> {
  final GetBeneficiaries getBeneficiaries;

  BeneficiaryBloc({required this.getBeneficiaries}) : super(const BeneficiaryState()) {
    on<LoadBeneficiariesEvent>(_onLoadBeneficiaries);
    on<SearchBeneficiariesEvent>(_onSearchBeneficiaries);
  }

  Future<void> _onLoadBeneficiaries(LoadBeneficiariesEvent event, Emitter<BeneficiaryState> emit) async {
    emit(state.copyWith(status: BeneficiaryStatus.loading));
    final result = await getBeneficiaries(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: BeneficiaryStatus.error,
        errorMessage: failure.message,
      )),
      (items) => emit(state.copyWith(
        status: BeneficiaryStatus.loaded,
        beneficiaries: items,
        filteredBeneficiaries: items,
      )),
    );
  }

  void _onSearchBeneficiaries(SearchBeneficiariesEvent event, Emitter<BeneficiaryState> emit) {
    if (event.query.isEmpty) {
      emit(state.copyWith(filteredBeneficiaries: state.beneficiaries));
      return;
    }

    final filtered = state.beneficiaries.where((b) {
      return b.fullName.toLowerCase().contains(event.query.toLowerCase()) ||
             b.accountNumber.contains(event.query);
    }).toList();

    emit(state.copyWith(filteredBeneficiaries: filtered));
  }
}
