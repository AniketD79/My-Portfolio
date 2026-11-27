import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../../firebase_options.dart';
import 'firebase_config.dart';

/// Initialises Firebase once at startup and reports whether it's usable.
class FirebaseService {
  FirebaseService._();

  static bool _ready = false;
  static bool get isReady => _ready;

  static FirebaseAnalytics? _analytics;

  static Future<void> init() async {
    if (!FirebaseConfig.enabled) {
      debugPrint('[Firebase] disabled via FirebaseConfig.enabled');
      return;
    }
    try {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      _ready = true;
      if (FirebaseConfig.analyticsEnabled) {
        _analytics = FirebaseAnalytics.instance;
      }
    } catch (e) {
      _ready = false;
      debugPrint('[Firebase] initialisation failed: $e');
    }
  }

  /// Fire-and-forget analytics event; never throws.
  static void logEvent(String name, [Map<String, Object>? params]) {
    final analytics = _analytics;
    if (analytics == null) return;
    analytics.logEvent(name: name, parameters: params).catchError((Object e) {
      debugPrint('[Analytics] $name failed: $e');
    });
  }
}
