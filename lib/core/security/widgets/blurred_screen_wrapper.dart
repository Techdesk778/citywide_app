import 'dart:ui';
import 'package:flutter/material.dart';

class BlurredScreenWrapper extends StatefulWidget {
  final Widget child;

  const BlurredScreenWrapper({super.key, required this.child});

  @override
  State<BlurredScreenWrapper> createState() => _BlurredScreenWrapperState();
}

class _BlurredScreenWrapperState extends State<BlurredScreenWrapper> with WidgetsBindingObserver {
  bool _isBackgrounded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() {
      _isBackgrounded = (state == AppLifecycleState.paused || state == AppLifecycleState.inactive);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        textDirection: TextDirection.ltr,
        children: [
          widget.child,
          if (_isBackgrounded)
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.6),
                  child: const Center(
                    child: Icon(Icons.lock_outline_rounded, color: Colors.white, size: 48),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
