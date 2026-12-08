import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// What the app tells the API about this device when signing in.
Map<String, String> deviceInfo() {
  final ios = !kIsWeb && Platform.isIOS;
  return {
    'name': ios ? 'iPhone' : 'Android phone',
    'platform': ios ? 'ios' : 'android',
  };
}

bool get isIOS => !kIsWeb && Platform.isIOS;
