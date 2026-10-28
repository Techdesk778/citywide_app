import 'package:equatable/equatable.dart';

abstract class CardDetailsEvent extends Equatable {
  const CardDetailsEvent();
  @override
  List<Object?> get props => [];
}

class RevealDetailsRequestedEvent extends CardDetailsEvent {
  final String cardId;
  final String pin;

  const RevealDetailsRequestedEvent({required this.cardId, required this.pin});

  @override
  List<Object?> get props => [cardId, pin];
}

class HideDetailsEvent extends CardDetailsEvent {}