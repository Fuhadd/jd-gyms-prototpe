import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import 'device_info.dart';

enum BiometricResult { success, cancelled, unavailable, failed }

/// Face ID, Touch ID or Android biometrics, behind an interface so tests can fake it.
abstract class Biometrics {
  /// Button text such as "Face ID" or "fingerprint".
  Future<String> label();
  Future<BiometricResult> authenticate(String reason);
}

class DeviceBiometrics implements Biometrics {
  final _auth = LocalAuthentication();

  @override
  Future<String> label() async {
    final ios = !kIsWeb && Platform.isIOS;
    try {
      final types = await _auth.getAvailableBiometrics();
      if (types.contains(BiometricType.face)) {
        return ios ? 'Face ID' : 'face unlock';
      }
      if (types.contains(BiometricType.fingerprint)) {
        return ios ? 'Touch ID' : 'fingerprint';
      }
    } on Exception {
      // Fall through to the platform default.
    }
    return ios ? 'Face ID' : 'fingerprint';
  }

  @override
  Future<BiometricResult> authenticate(String reason) async {
    try {
      if (!await _auth.isDeviceSupported()) return BiometricResult.unavailable;
      final ok = await _auth.authenticate(localizedReason: reason);
      return ok ? BiometricResult.success : BiometricResult.failed;
    } on LocalAuthException catch (e) {
      return switch (e.code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.userRequestedFallback ||
        LocalAuthExceptionCode.timeout => BiometricResult.cancelled,
        LocalAuthExceptionCode.noCredentialsSet ||
        LocalAuthExceptionCode.noBiometricsEnrolled ||
        LocalAuthExceptionCode.noBiometricHardware ||
        LocalAuthExceptionCode.uiUnavailable => BiometricResult.unavailable,
        _ => BiometricResult.failed,
      };
    } on Exception {
      return BiometricResult.unavailable;
    }
  }
}

final biometricsProvider = Provider<Biometrics>((ref) => DeviceBiometrics());

final biometricLabelProvider = FutureProvider<String>(
  (ref) => ref.watch(biometricsProvider).label(),
);

/// The biometric name for button text, with a platform default while it loads.
final biometricLabelText = Provider<String>(
  (ref) =>
      ref.watch(biometricLabelProvider).valueOrNull ??
      (isIOS ? 'Face ID' : 'fingerprint'),
);
