import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../profile/domain/member_models.dart';
import '../data/settings_repository.dart';

class DevicesScreen extends ConsumerWidget {
  const DevicesScreen({super.key});

  Future<void> _signOutAll(BuildContext context, WidgetRef ref) async {
    final ok = await confirmSheet(
      context,
      title: 'Sign out of all devices?',
      body:
          "Every phone, tablet and watch is signed out, including this one. You'll need to sign in again here too.",
      confirm: 'Sign out of all devices',
      cancel: 'Not now',
      destructive: true,
      icon: Icons.phonelink_erase_rounded,
    );
    if (!ok) return;
    await ref.read(sessionProvider.notifier).signOut(everywhere: true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final d = ref.watch(devicesProvider);
    return AppPage(
      onRefresh: () async {
        ref.invalidate(devicesProvider);
        await ref.read(devicesProvider.future);
      },
      children: [
        const ScreenHeader('Signed-in devices', fallback: Routes.settings),
        const SizedBox(height: 12),
        Text(
          'Everywhere your account is signed in right now.',
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 16),
        AsyncView(
          value: d,
          onRetry: () => ref.invalidate(devicesProvider),
          builder: (context, list) => list.isEmpty
              ? const EmptyState(
                  icon: Icons.devices_other_rounded,
                  title: 'No other devices',
                  body: 'Only this phone is signed in.',
                )
              : GroupCard(children: [for (final x in list) _DeviceRow(d: x)]),
        ),
        const SizedBox(height: 18),
        AppCard(
          color: t.badTint,
          borderWidth: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Lost a phone?', style: AppText.bodyStrong(t.ink)),
              const SizedBox(height: 4),
              Text(
                "Use this if you lost a phone. You'll need to sign in again here too.",
                style: AppText.small(t.mute),
              ),
              const SizedBox(height: 12),
              DestructiveButton(
                'Sign out of all devices',
                height: 50,
                fontSize: 15,
                onPressed: () => _signOutAll(context, ref),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DeviceRow extends ConsumerStatefulWidget with FullWidthRow {
  const _DeviceRow({required this.d});
  final Device d;

  @override
  ConsumerState<_DeviceRow> createState() => _DeviceRowState();
}

class _DeviceRowState extends ConsumerState<_DeviceRow> {
  bool _busy = false;

  Future<void> _signOut() async {
    final ok = await confirmSheet(
      context,
      title: 'Sign out ${widget.d.name}?',
      body: 'It will need to sign in again to use your pass.',
      confirm: 'Sign out',
      destructive: true,
      icon: Icons.logout_rounded,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(settingsRepositoryProvider).signOutDevice(widget.d.id);
      if (mounted) showToast(context, 'Signed out of ${widget.d.name}');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final d = widget.d;
    final icon = switch (d.kind) {
      'watch' => Icons.watch_outlined,
      'tablet' => Icons.tablet_mac_outlined,
      _ => Icons.phone_iphone_rounded,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
      child: Row(
        children: [
          IconTile(
            icon,
            background: d.current ? t.tint : t.card2,
            color: d.current ? t.gText : t.mute,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d.current ? 'This ${d.name}' : d.name,
                  style: AppText.bodyStrong(t.ink),
                ),
                Text(
                  d.detail,
                  style: AppText.caption(d.stale ? t.warn : t.mute),
                ),
              ],
            ),
          ),
          if (d.current)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                'This device',
                style: AppText.smallStrong(t.gText, 12),
              ),
            )
          else
            TextButton(
              onPressed: _busy ? null : _signOut,
              style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
              child: Text(
                'Sign out',
                semanticsLabel: 'Sign out ${d.name}',
                style: AppText.smallStrong(t.bad),
              ),
            ),
        ],
      ),
    );
  }
}
