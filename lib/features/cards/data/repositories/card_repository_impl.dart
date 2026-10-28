import 'package:dartz/dartz.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/entities/virtual_card.dart';
import '../../domain/repositories/card_repository.dart';
import '../datasource/card_local_data_source.dart';
import '../datasource/card_remote_data_source.dart';
import '../models/credit_card_model.dart';
import '../models/virtual_card_model.dart';

class CardRepositoryImpl implements CardRepository {
  final CardRemoteDataSource remoteDataSource;
  final CardLocalDataSource localDataSource;

  CardRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<String, List<CardEntity>>> getCards() async {
    try {
      final jsonList = await remoteDataSource.fetchCards();
      final cards = jsonList.map<CardEntity>((json) {
        if (json['cardType'] == 'virtual') {
          return VirtualCardModel.fromJson(json);
        } else {
          return CreditCardModel.fromJson(json);
        }
      }).toList();
      return Right(cards);
    } catch (e) {
      return Left('Failed to fetch cards: ${e.toString()}');
    }
  }

  @override
  Future<Either<String, Map<String, String>>> revealSensitiveDetails({
    required String cardId,
    required String pin,
  }) async {
    try {
      final details = await remoteDataSource.fetchSensitiveCardDetails(cardId, pin);
      await localDataSource.cacheCardPin(cardId, pin);
      return Right(details);
    } catch (e) {
      return Left(e.toString().replaceAll('Exception: ', ''));
    }
  }

  @override
  Future<Either<String, void>> toggleFreezeCard(String cardId, bool freeze) async {
    try {
      await remoteDataSource.setFreezeState(cardId, freeze);
      return const Right(null);
    } catch (e) {
      return Left('Failed to update freeze status');
    }
  }

  @override
  Future<Either<String, VirtualCard>> issueVirtualCard({
    required double spendingLimit,
    required String currency,
  }) async {
    try {
      final virtualCard = await remoteDataSource.createVirtualCard(spendingLimit, currency);
      return Right(virtualCard);
    } catch (e) {
      return Left('Failed to create virtual card');
    }
  }
}
