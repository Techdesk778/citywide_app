abstract class CardLocalDataSource {
  Future<void> cacheCardPin(String cardId, String pin);
  Future<String?> getCachedPin(String cardId);
  Future<void> clearSensitiveCache();
}
