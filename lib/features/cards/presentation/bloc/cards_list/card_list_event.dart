import 'package:equatable/equatable.dart';

abstract class CardsListEvent extends Equatable {
  const CardsListEvent();
  @override
  List<Object?> get props => [];
}

class FetchCardsEvent extends CardsListEvent {}

class ToggleFreezeCardEvent extends CardsListEvent {
  final String cardId;
  final bool freeze;

  const ToggleFreezeCardEvent({required this.cardId, required this.freeze});

  @override
  List<Object?> get props => [cardId, freeze];
}
