import 'package:equatable/equatable.dart';

abstract class BeneficiaryEvent extends Equatable {
  const BeneficiaryEvent();
  @override
  List<Object?> get props => [];
}

class LoadBeneficiariesEvent extends BeneficiaryEvent {}

class SearchBeneficiariesEvent extends BeneficiaryEvent {
  final String query;
  const SearchBeneficiariesEvent(this.query);
  @override
  List<Object?> get props => [query];
}
