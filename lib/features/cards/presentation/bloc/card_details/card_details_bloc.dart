import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/reveal_card_details_usecase.dart';
import 'card_details_event.dart';
import 'card_details_state.dart';

class CardDetailsBloc extends Bloc<CardDetailsEvent, CardDetailsState> {
  final RevealCardDetailsUseCase revealCardDetailsUseCase;

  CardDetailsBloc({required this.revealCardDetailsUseCase})
      : super(CardDetailsHidden()) {
    on<RevealDetailsRequestedEvent>(_onRevealRequested);
    on<HideDetailsEvent>((_, emit) => emit(CardDetailsHidden()));
  }

  Future<void> _onRevealRequested(
    RevealDetailsRequestedEvent event,
    Emitter<CardDetailsState> emit,
  ) async {
    emit(CardDetailsLoading());
    final result = await revealCardDetailsUseCase(
      RevealCardDetailsParams(cardId: event.cardId, pin: event.pin),
    );
    result.fold(
      (failure) => emit(CardDetailsFailure(failure.message)),
      (details) => emit(CardDetailsRevealed(
        pan: details['pan']!,
        cvv: details['cvv']!,
      )),
    );
  }
}
