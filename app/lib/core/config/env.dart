import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// Build-time configuration.
///
/// Pass `--dart-define=API_BASE_URL=http://192.168.1.20:8000` to point the app at an API
/// running elsewhere, such as your laptop when testing on a real phone. Without it the app
/// uses localhost on iOS simulators and 10.0.2.2 (the host machine) on Android emulators.
class Env {
  static const _override = String.fromEnvironment('API_BASE_URL');

  static String get apiBaseUrl {
    if (_override.isNotEmpty) return _override.replaceAll(RegExp(r'/+$'), '');
    if (!kIsWeb && Platform.isAndroid) return 'http://10.0.2.2:8000';
    return 'http://localhost:8000';
  }

  static String get apiV1 => '$apiBaseUrl/v1';

  static const appScheme = 'jdgymsconcept';
  static const appName = 'JD Gyms Concept';
  static const unofficialLabel =
      'Unofficial concept, not affiliated with JD Gyms';
}
