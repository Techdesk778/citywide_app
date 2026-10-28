import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:local_auth/local_auth.dart';

class SecurityService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  /// Checks if the device is rooted or jailbroken.
  Future<bool> isDeviceSecure() async {
    // Web is always considered secure for jailbreak checks
    if (kIsWeb) {
      return true;
    }

    // Non-mobile platforms (Desktop)
    if (Platform.isMacOS || Platform.isWindows || Platform.isLinux) {
      return true;
    }

    try {
      bool isJailbroken = await FlutterJailbreakDetection.jailbroken;
      bool isDeveloperMode = await FlutterJailbreakDetection.developerMode;

      return !isJailbroken && !isDeveloperMode;
    } catch (e) {
      return true;
    }
  }

  /// Checks if the device supports biometrics.
  Future<bool> canUseBiometrics() async {
    if (kIsWeb) return false;
    final bool canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
    final bool canAuthenticate = canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();
    return canAuthenticate;
  }

  /// Performs biometric authentication.
  Future<bool> authenticateWithBiometrics() async {
    if (kIsWeb) return false;
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Please authenticate to access City Wide',
      );
    } catch (e) {
      return false;
    }
  }
}
