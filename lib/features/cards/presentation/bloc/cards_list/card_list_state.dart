import 'package:equatable/equatable.dart';
import '../../../domain/entities/card_entity.dart';

enum CardsListStatus { initial, loading, success, failure }

class CardsListState extends Equatable {
  final CardsListStatus status;
  final List<CardEntity> cards;
  final String? errorMessage;

  const CardsListState({
    this.status = CardsListStatus.initial,
    this.cards = const [],
    this.errorMessage,
  });

  CardsListState copyWith({
    CardsListStatus? status,
    List<CardEntity>? cards,
    String? errorMessage,
  }) {
    return CardsListState(
      status: status ?? this.status,
      cards: cards ?? this.cards,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, cards, errorMessage];
}