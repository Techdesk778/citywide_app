import '../models/virtual_card_model.dart';

abstract class CardRemoteDataSource {
  Future<List<dynamic>> fetchCards();
  Future<Map<String, String>> fetchSensitiveCardDetails(String cardId, String pin);
  Future<void> setFreezeState(String cardId, bool isFrozen);
  Future<VirtualCardModel> createVirtualCard(double limit, String currency);
}
