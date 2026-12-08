import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/biometrics.dart';
import '../../../core/notifications/local_notifications.dart';
import '../../../core/providers.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/join_repository.dart';

/// First-run choices: biometric sign-in, notifications and the (simulated) Wallet pass.
class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key});

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  bool _bio = true;
  bool _notify = true;
  bool _reminders = true;
  bool _quiet = true;
  bool _offers = false;
  bool _wallet = false;
  bool _busy = false;

  Future<void> _toggleBio(bool on) async {
    if (!on) return setState(() => _bio = false);
    final label = ref.read(biometricLabelText);
    final r = await ref
        .read(biometricsProvider)
        .authenticate('Turn on $label for JD Gyms Concept');
    if (!mounted) return;
    switch (r) {
      case BiometricResult.success:
        setState(() => _bio = true);
      case BiometricResult.unavailable:
        showToast(context, "$label isn't set up on this device.");
      case BiometricResult.cancelled || BiometricResult.failed:
        break;
    }
  }

  Future<void> _finish() async {
    setState(() => _busy = true);
    try {
      await ref
          .read(joinRepositoryProvider)
          .setup(
            faceId: _bio,
            notifications: _notify,
            classReminders: _reminders,
            quietAlerts: _quiet,
            offers: _offers,
            wallet: _wallet,
          );
      await ref.read(biometricsEnabledProvider.notifier).set(_bio);
      if (_notify) {
        await ref.read(localNotificationsProvider).requestPermission();
      }
      if (mounted) context.go(Routes.home);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final label = ref.watch(biometricLabelText);
    final title = label[0].toUpperCase() + label.substring(1);
    return FlowPage(
      content: [
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.joinDone),
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text(
            "Two taps and\nyou're set",
            style: AppText.display(32, t.ink).copyWith(height: 1.05),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'All optional. Change any of these later in Settings.',
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 22),
        _SetupCard(
          icon: Icons.face_retouching_natural_rounded,
          title:
              'Sign in with ${label == 'fingerprint' ? 'fingerprint' : title}',
          subtitle: 'No passwords, no codes',
          value: _bio,
          onChanged: _toggleBio,
        ),
        const SizedBox(height: 10),
        _SetupCard(
          icon: Icons.notifications_none_rounded,
          title: 'Notifications',
          subtitle: 'Only the useful ones',
          value: _notify,
          onChanged: (v) => setState(() => _notify = v),
          extra: AnimatedSize(
            duration: Motion.of(context, Motion.fast),
            child: !_notify
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.fromLTRB(56, 12, 0, 0),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        AppChip(
                          'Class reminders',
                          height: 32,
                          selected: _reminders,
                          showCheck: false,
                          onTap: () => setState(() => _reminders = !_reminders),
                        ),
                        AppChip(
                          'Quiet-gym alerts',
                          height: 32,
                          selected: _quiet,
                          showCheck: false,
                          onTap: () => setState(() => _quiet = !_quiet),
                        ),
                        AppChip(
                          'Offers',
                          height: 32,
                          selected: _offers,
                          showCheck: false,
                          onTap: () => setState(() => _offers = !_offers),
                        ),
                      ],
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 10),
        _SetupCard(
          icon: Icons.watch_outlined,
          title: 'Pass in Wallet and watch',
          subtitle: 'Get in without opening the app',
          value: _wallet,
          onChanged: (v) {
            setState(() => _wallet = v);
            if (v) {
              showToast(
                context,
                'Simulated: in the real app this adds your pass to Wallet and your watch.',
              );
            }
          },
        ),
      ],
      bottom: [
        PrimaryButton(
          'Finish',
          loading: _busy,
          onPressed: _busy ? null : _finish,
        ),
      ],
    );
  }
}

class _SetupCard extends StatelessWidget {
  const _SetupCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.extra,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        children: [
          MergeSemantics(
            child: Row(
              children: [
                IconTile(
                  icon,
                  size: 42,
                  radius: 13,
                  background: t.tint,
                  color: t.tintInk,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: AppText.bodyStrong(t.ink)),
                      Text(subtitle, style: AppText.caption(t.mute)),
                    ],
                  ),
                ),
                AppSwitch(value: value, onChanged: onChanged),
              ],
            ),
          ),
          ?extra,
        ],
      ),
    );
  }
}
