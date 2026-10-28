import 'analytics/risk_engine_client.dart';
import 'analytics/threat_event.dart';
import 'biometrics/biometric_auth_service.dart';
import 'biometrics/biometric_key_manager.dart';
import 'crypto/aes_gcm_cipher.dart';
import 'crypto/payload_signer.dart';
import 'integrity/app_integrity_checker.dart';
import 'integrity/jailbreak_detector.dart';
import 'integrity/ssl_pinning_client.dart';
import 'storage/secure_storage_vault.dart';

class SecurityFacade {
  final SecureStorageVault vault;
  final AesGcmCipher cipher;
  final PayloadSigner signer;
  final JailbreakDetector jailbreakDetector;
  final AppIntegrityChecker integrityChecker;
  final SslPinningClient sslPinningClient;
  final BiometricAuthService biometricAuth;
  final BiometricKeyManager biometricKeyManager;
  final RiskEngineClient riskEngine;

  SecurityFacade({
    SecureStorageVault? vault,
    AesGcmCipher? cipher,
    PayloadSigner? signer,
    JailbreakDetector? jailbreakDetector,
    AppIntegrityChecker? integrityChecker,
    SslPinningClient? sslPinningClient,
    BiometricAuthService? biometricAuth,
    BiometricKeyManager? biometricKeyManager,
    RiskEngineClient? riskEngine,
  })  : vault = vault ?? SecureStorageVaultImpl(),
        cipher = cipher ?? AesGcmCipher(),
        signer = signer ?? PayloadSigner(),
        jailbreakDetector = jailbreakDetector ?? JailbreakDetector(),
        integrityChecker = integrityChecker ?? AppIntegrityChecker(),
        sslPinningClient = sslPinningClient ?? SslPinningClient(),
        biometricAuth = biometricAuth ?? BiometricAuthService(),
        biometricKeyManager = biometricKeyManager ??
            BiometricKeyManager(
              authService: biometricAuth ?? BiometricAuthService(),
              vault: vault ?? SecureStorageVaultImpl(),
            ),
        riskEngine = riskEngine ?? RiskEngineClient();

  Future<bool> evaluateStartupSecurity() async {
    final bool isCompromised = await jailbreakDetector.isDeviceCompromised();
    if (isCompromised) {
      riskEngine.reportThreat(ThreatEvent(
        type: ThreatType.rootJailbreak,
        description: 'Device root or jailbreak detected on startup.',
        timestamp: DateTime.now(),
      ));
      return false;
    }

    final bool isBinaryIntact = await integrityChecker.verifyBinaryIntegrity();
    if (!isBinaryIntact) {
      riskEngine.reportThreat(ThreatEvent(
        type: ThreatType.fridaHooking,
        description: 'App binary integrity check failed.',
        timestamp: DateTime.now(),
      ));
      return false;
    }

    return true;
  }
}
