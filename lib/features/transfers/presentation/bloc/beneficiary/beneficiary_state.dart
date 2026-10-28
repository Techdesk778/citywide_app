import 'package:equatable/equatable.dart';
import '../../../domain/entities/beneficiary.dart';

enum BeneficiaryStatus { initial, loading, loaded, error }

class BeneficiaryState extends Equatable {
  final BeneficiaryStatus status;
  final List<Beneficiary> beneficiaries;
  final List<Beneficiary> filteredBeneficiaries;
  final String? errorMessage;

  const BeneficiaryState({
    this.status = BeneficiaryStatus.initial,
    this.beneficiaries = const [],
    this.filteredBeneficiaries = const [],
    this.errorMessage,
  });

  BeneficiaryState copyWith({
    BeneficiaryStatus? status,
    List<Beneficiary>? beneficiaries,
    List<Beneficiary>? filteredBeneficiaries,
    String? errorMessage,
  }) {
    return BeneficiaryState(
      status: status ?? this.status,
      beneficiaries: beneficiaries ?? this.beneficiaries,
      filteredBeneficiaries: filteredBeneficiaries ?? this.filteredBeneficiaries,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, beneficiaries, filteredBeneficiaries, errorMessage];
}
