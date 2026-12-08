import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/device/biometrics.dart';
import '../../../core/session/session.dart';
import '../../../core/widgets/widgets.dart';

/// Asks for Face ID or fingerprint and unlocks the session. Devices without biometrics
/// set up are let in with a note, so nobody is locked out of the prototype.
Future<void> unlockWithBiometrics(BuildContext context, WidgetRef ref) async {
  final bio = ref.read(biometricsProvider);
  final result = await bio.authenticate('Unlock JD Gyms Concept');
  if (!context.mounted) return;
  switch (result) {
    case BiometricResult.success:
      ref.read(sessionProvider.notifier).unlock();
    case BiometricResult.unavailable:
      ref.read(sessionProvider.notifier).unlock();
      showToast(
        context,
        "Biometrics aren't set up on this device, so the app opened without them.",
      );
    case BiometricResult.failed:
      showToast(
        context,
        "That didn't match. Try again or email yourself a link.",
      );
    case BiometricResult.cancelled:
      break;
  }
}
