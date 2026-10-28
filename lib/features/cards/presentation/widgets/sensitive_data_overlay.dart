import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/card_details/card_details_bloc.dart';
import '../bloc/card_details/card_details_event.dart';
import '../bloc/card_details/card_details_state.dart';

class SensitiveDataOverlay extends StatelessWidget {
  final String cardId;

  const SensitiveDataOverlay({super.key, required this.cardId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CardDetailsBloc, CardDetailsState>(
      builder: (context, state) {
        if (state is CardDetailsLoading) {
          return const CircularProgressIndicator();
        } else if (state is CardDetailsRevealed) {
          return Column(
            children: [
              Text('PAN: ${state.pan}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              Text('CVV: ${state.cvv}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () => context.read<CardDetailsBloc>().add(HideDetailsEvent()),
                child: const Text('Hide Details'),
              ),
            ],
          );
        } else if (state is CardDetailsFailure) {
          return Text(state.message, style: const TextStyle(color: Colors.red));
        }

        return ElevatedButton(
          onPressed: () {
            context.read<CardDetailsBloc>().add(
              RevealDetailsRequestedEvent(cardId: cardId, pin: '1234'),
            );
          },
          child: const Text('Reveal Details'),
        );
      },
    );
  }
}
