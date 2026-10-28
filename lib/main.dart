import 'package:citywide_dev/core/security/security_facade.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'core/app/app.dart';
import 'core/config/firebase_options.dart';
import 'init_dependencies.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Initialize Dependency Injection
    await initDependencies();

    if (!kIsWeb) {
      final isDeviceSecure = await serviceLocator<SecurityFacade>().evaluateStartupSecurity();
      if (!isDeviceSecure) {
        runApp(const MaterialApp(
          home: Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Text(
                'Security Check Failed: Device or binary integrity compromised.',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ));
        return;
      }
    }

    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } catch (e) {
      debugPrint('Firebase Initialization Warning: $e');
    }

    runApp(const MyApp());
  } catch (e, stack) {
    debugPrint('Startup Error: $e\n$stack');
    runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              'Startup Error: $e\n\nPlease check console logs for details.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
        ),
      ),
    ));
  }
}
