abstract class ProfileLocalDataSource {
  Future<void> saveBiometricPreference(bool enabled);
  Future<bool?> getBiometricPreference();
}
