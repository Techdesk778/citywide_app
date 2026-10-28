import 'package:equatable/equatable.dart';

abstract class CardDetailsState extends Equatable {
  const CardDetailsState();
  @override
  List<Object?> get props => [];
}

class CardDetailsHidden extends CardDetailsState {}

class CardDetailsLoading extends CardDetailsState {}

class CardDetailsRevealed extends CardDetailsState {
  final String pan;
  final String cvv;

  const CardDetailsRevealed({required this.pan, required this.cvv});

  @override
  List<Object?> get props => [pan, cvv];
}

class CardDetailsFailure extends CardDetailsState {
  final String message;

  const CardDetailsFailure(this.message);

  @override
  List<Object?> get props => [message];
}
