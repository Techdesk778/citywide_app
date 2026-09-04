import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'core/app/app.dart';
import 'core/config/firebase_options.dart';
import 'core/security/security_service.dart';
import 'init_dependencies.dart';

void main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    
    // Initialize Dependency Injection
    await initDependencies();

    // Security check: Prevent running on rooted/jailbroken devices
    final isDeviceSecure = await serviceLocator<SecurityService>().isDeviceSecure();
    
    if (!isDeviceSecure) {
      runApp(const MaterialApp(
        home: Scaffold(
          body: Center(child: Text('Security Check Failed: Device not supported.')),
        ),
      ));
      return;
    }

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    runApp(const MyApp());
  } catch (e) {
    debugPrint('Startup Error: $e');
    runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              'Startup Error: $e\n\nPlease check the console for more details.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          ),
        ),
      ),
    ));
  }
}
