import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_jailbreak_detection/flutter_jailbreak_detection.dart';

class JailbreakDetector {
  Future<bool> isDeviceCompromised() async {
    if (kIsWeb) return false;
    if (Platform.isMacOS || Platform.isWindows || Platform.isLinux) return false;

    try {
      final bool isJailbroken = await FlutterJailbreakDetection.jailbroken;
      final bool isDevMode = await FlutterJailbreakDetection.developerMode;
      return isJailbroken || isDevMode;
    } catch (_) {
      return false;
    }
  }
}
