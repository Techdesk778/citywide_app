import 'package:flutter/foundation.dart';
import 'threat_event.dart';

class RiskEngineClient {
  final List<ThreatEvent> _loggedEvents = [];

  void reportThreat(ThreatEvent event) {
    _loggedEvents.add(event);
    if (kDebugMode) {
      debugPrint('[SECURITY RISK ENGINE] Threat Detected: ${event.type.name} - ${event.description}');
    }
  }

  List<ThreatEvent> get loggedEvents => List.unmodifiable(_loggedEvents);

  double calculateRiskScore() {
    if (_loggedEvents.isEmpty) return 0.0;
    double score = 0.0;
    for (final ev in _loggedEvents) {
      switch (ev.type) {
        case ThreatType.rootJailbreak:
        case ThreatType.fridaHooking:
          score += 0.8;
          break;
        case ThreatType.sslPinningFailure:
        case ThreatType.replayAttack:
          score += 0.9;
          break;
        case ThreatType.debuggerAttached:
          score += 0.5;
          break;
      }
    }
    return score.clamp(0.0, 1.0);
  }
}
