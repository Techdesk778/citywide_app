import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';
import 'package:local_auth/local_auth.dart';

class SecurityService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  /// Checks if the device is rooted or jailbroken.
  Future<bool> isDeviceSecure() async {
    // Jailbreak detection is only for mobile platforms (iOS/Android)
    if (kIsWeb || Platform.isMacOS || Platform.isWindows || Platform.isLinux) {
      return true;
    }
    
    try {
      bool isJailbroken = await FlutterJailbreakDetection.jailbroken;
      bool isDeveloperMode = await FlutterJailbreakDetection.developerMode;
      
      // In a strict production environment, we often block developer mode as well.
      return !isJailbroken && !isDeveloperMode;
    } catch (e) {
      // If check fails on non-mobile, we assume secure or ignore
      return true;
    }
  }

  /// Checks if the device supports biometrics.
  Future<bool> canUseBiometrics() async {
    final bool canAuthenticateWithBiometrics = await _localAuth.canCheckBiometrics;
    final bool canAuthenticate = canAuthenticateWithBiometrics || await _localAuth.isDeviceSupported();
    return canAuthenticate;
  }

  /// Performs biometric authentication.
  Future<bool> authenticateWithBiometrics() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Please authenticate to access City Wide',
      );
    } catch (e) {
      return false;
    }
  }
}
