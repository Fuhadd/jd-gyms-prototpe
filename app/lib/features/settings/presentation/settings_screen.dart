import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/biometrics.dart';
import '../../../core/providers.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../notifications/domain/notification_models.dart';
import '../../profile/data/member_repository.dart';
import '../data/settings_repository.dart';

/// Tapping the version this many times opens the hidden demo panel.
const demoPanelTaps = 7;

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  NotificationPrefs? _pending;
  int _versionTaps = 0;

  Future<void> _savePrefs(NotificationPrefs p) async {
    setState(() => _pending = p);
    try {
      await ref.read(settingsRepositoryProvider).saveNotificationPrefs(p);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  Future<void> _toggleBio(bool on) async {
    final label = ref.read(biometricLabelText);
    if (on) {
      final r = await ref
          .read(biometricsProvider)
          .authenticate('Turn on $label for JD Gyms Concept');
      if (!mounted) return;
      if (r == BiometricResult.unavailable) {
        showToast(context, "$label isn't set up on this device.");
        return;
      }
      if (r != BiometricResult.success) return;
    }
    await ref.read(biometricsEnabledProvider.notifier).set(on);
    try {
      await ref.read(memberRepositoryProvider).update({'face_id_enabled': on});
    } on ApiException {
      // The lock is a device setting; the server copy catches up next time.
    }
  }

  void _versionTapped() {
    _versionTaps++;
    if (_versionTaps >= demoPanelTaps) {
      _versionTaps = 0;
      context.push(Routes.demo);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final mode = ref.watch(appearanceProvider);
    final prefs = ref.watch(notificationPrefsProvider);
    final p = _pending ?? prefs.valueOrNull?.value;
    final bio = ref.watch(biometricsEnabledProvider);
    final bioLabel = ref.watch(biometricLabelText);
    final devices = ref.watch(devicesProvider).valueOrNull?.value;
    return AppPage(
      children: [
        const ScreenHeader('Settings', fallback: Routes.profile),
        const SectionLabel('Appearance', top: 18),
        SegmentedChoice<ThemeMode>(
          options: const [ThemeMode.light, ThemeMode.dark, ThemeMode.system],
          value: mode,
          labelOf: (m) => switch (m) {
            ThemeMode.light => 'Light',
            ThemeMode.dark => 'Dark',
            ThemeMode.system => 'System',
          },
          onChanged: (m) => ref.read(appearanceProvider.notifier).set(m),
        ),
        const SectionLabel('Notifications'),
        if (p == null && prefs.hasError)
          ErrorState(
            error: prefs.error!,
            onRetry: () => ref.invalidate(notificationPrefsProvider),
          )
        else if (p == null)
          const Skeleton(height: 196, radius: 20)
        else ...[
          if (prefs.valueOrNull?.fromCache ?? false) ...[
            const OfflineBanner(),
            const SizedBox(height: 8),
          ],
          GroupCard(
            children: [
              ToggleRow(
                label: 'Class reminders',
                value: p.classReminders,
                onChanged: (v) => _savePrefs(p.copyWith(classReminders: v)),
              ),
              ToggleRow(
                label: 'Quiet-gym alerts',
                value: p.quietAlerts,
                onChanged: (v) => _savePrefs(p.copyWith(quietAlerts: v)),
              ),
              ToggleRow(
                label: 'Waitlist updates',
                value: p.waitlistUpdates,
                onChanged: (v) => _savePrefs(p.copyWith(waitlistUpdates: v)),
              ),
              ToggleRow(
                label: 'JD offers',
                value: p.offers,
                onChanged: (v) => _savePrefs(p.copyWith(offers: v)),
              ),
            ],
          ),
        ],
        const SectionLabel('App'),
        GroupCard(
          children: [
            ToggleRow(
              label: 'Sign in with $bioLabel',
              value: bio,
              onChanged: _toggleBio,
            ),
            ListRow(
              label: 'Units',
              value: 'kg, km',
              onTap: () =>
                  showNotInPrototype(context, feature: 'Changing units'),
            ),
            ListRow(
              label: 'Language',
              value: 'English (UK)',
              onTap: () =>
                  showNotInPrototype(context, feature: 'Other languages'),
            ),
            ListRow(
              label: 'Wallet, watch and widgets',
              onTap: () => context.push(Routes.beyond),
            ),
            ListRow(
              label: 'Privacy and your data',
              onTap: () => context.push(Routes.privacy),
            ),
            ListRow(
              label: 'Signed-in devices',
              value: devices == null ? null : '${devices.length}',
              onTap: () => context.push(Routes.devices),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Semantics(
          label:
              'Version 2.0 (concept). Unofficial concept, not affiliated with JD Gyms',
          excludeSemantics: true,
          child: GestureDetector(
            onTap: _versionTapped,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                children: [
                  Text(
                    'Version 2.0 (concept)',
                    style: AppText.smallStrong(t.mute),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Unofficial concept, not affiliated with JD Gyms',
                    textAlign: TextAlign.center,
                    style: AppText.caption(t.mute),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
