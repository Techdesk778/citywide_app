import 'card_local_data_source.dart';

class CardLocalDataSourceImpl implements CardLocalDataSource {
  final Map<String, String> _secureStorageMock = {};

  @override
  Future<void> cacheCardPin(String cardId, String pin) async {
    _secureStorageMock[cardId] = pin;
  }

  @override
  Future<String?> getCachedPin(String cardId) async {
    return _secureStorageMock[cardId];
  }

  @override
  Future<void> clearSensitiveCache() async {
    _secureStorageMock.clear();
  }
}
