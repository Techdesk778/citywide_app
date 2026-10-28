import 'package:dartz/dartz.dart';
import '../entities/card_entity.dart';
import '../entities/virtual_card.dart';

abstract class CardRepository {
  Future<Either<String, List<CardEntity>>> getCards();
  Future<Either<String, Map<String, String>>> revealSensitiveDetails({
    required String cardId,
    required String pin,
  });
  Future<Either<String, void>> toggleFreezeCard(String cardId, bool freeze);
  Future<Either<String, VirtualCard>> issueVirtualCard({
    required double spendingLimit,
    required String currency,
  });
}
