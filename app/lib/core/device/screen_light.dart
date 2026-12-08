import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:screen_brightness/screen_brightness.dart';

/// Turns the screen up while the pass is showing, so gate scanners can read it.
abstract class ScreenLight {
  Future<void> max();
  Future<void> reset();
}

class DeviceScreenLight implements ScreenLight {
  @override
  Future<void> max() async {
    try {
      await ScreenBrightness.instance.setApplicationScreenBrightness(1);
    } on Exception {
      // Not supported here; the pass still works.
    }
  }

  @override
  Future<void> reset() async {
    try {
      await ScreenBrightness.instance.resetApplicationScreenBrightness();
    } on Exception {
      // As above.
    }
  }
}

class FakeScreenLight implements ScreenLight {
  bool bright = false;
  @override
  Future<void> max() async => bright = true;
  @override
  Future<void> reset() async => bright = false;
}

final screenLightProvider = Provider<ScreenLight>((ref) => DeviceScreenLight());
