import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/usecases/usecase.dart';
import '../../../domain/usecases/freeze_card_usecase.dart';
import '../../../domain/usecases/get_cards_usecase.dart';
import 'card_list_event.dart';
import 'card_list_state.dart';

class CardsListBloc extends Bloc<CardsListEvent, CardsListState> {
  final GetCardsUseCase getCardsUseCase;
  final FreezeCardUseCase freezeCardUseCase;

  CardsListBloc({
    required this.getCardsUseCase,
    required this.freezeCardUseCase,
  }) : super(const CardsListState()) {
    on<FetchCardsEvent>(_onFetchCards);
    on<ToggleFreezeCardEvent>(_onToggleFreezeCard);
  }

  Future<void> _onFetchCards(
    FetchCardsEvent event,
    Emitter<CardsListState> emit,
  ) async {
    emit(state.copyWith(status: CardsListStatus.loading));
    final result = await getCardsUseCase(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: CardsListStatus.failure,
        errorMessage: failure.message,
      )),
      (cardsList) => emit(state.copyWith(
        status: CardsListStatus.success,
        cards: cardsList,
      )),
    );
  }

  Future<void> _onToggleFreezeCard(
    ToggleFreezeCardEvent event,
    Emitter<CardsListState> emit,
  ) async {
    final result = await freezeCardUseCase(
      FreezeCardParams(cardId: event.cardId, freeze: event.freeze),
    );
    result.fold(
      (failure) => null, // Handle error if needed
      (_) {
        add(FetchCardsEvent());
      },
    );
  }
}
