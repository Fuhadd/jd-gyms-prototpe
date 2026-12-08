import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../progress/data/progress_repository.dart';
import '../../support/domain/support_models.dart';
import '../data/settings_repository.dart';

class PrivacyScreen extends ConsumerStatefulWidget {
  const PrivacyScreen({super.key});

  @override
  ConsumerState<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends ConsumerState<PrivacyScreen> {
  PrivacyPrefs? _pending;
  bool _exporting = false;

  Future<void> _save(PrivacyPrefs p) async {
    setState(() => _pending = p);
    try {
      await ref.read(settingsRepositoryProvider).savePrivacy(p);
      ref.invalidate(progressProvider);
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _pending = null);
    }
  }

  Future<void> _export() async {
    setState(() => _exporting = true);
    try {
      final path = await ref.read(settingsRepositoryProvider).exportData();
      await ref
          .read(deviceActionsProvider)
          .shareFile(path, subject: 'My JD Gyms data');
    } on ApiException catch (e) {
      if (mounted) showToast(context, e.message);
    } on Exception {
      if (mounted) showToast(context, "Couldn't save your data. Try again.");
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final prefs = ref.watch(privacyPrefsProvider);
    final p = _pending ?? prefs.valueOrNull?.value;
    return FlowPage(
      content: [
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.settings),
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text(
            'Your data,\nyour rules.',
            style: AppText.display(32, t.ink),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Encrypted and never sold. Switch anything off, take a copy, or delete it all.',
          style: AppText.lead(t.mute),
        ),
        const SectionLabel('What the app uses', top: 22),
        if (p == null && prefs.hasError)
          ErrorState(
            error: prefs.error!,
            onRetry: () => ref.invalidate(privacyPrefsProvider),
          )
        else if (p == null)
          const Skeleton(height: 256, radius: 20)
        else ...[
          if (prefs.valueOrNull?.fromCache ?? false) ...[
            const OfflineBanner(),
            const SizedBox(height: 8),
          ],
          GroupCard(
            children: [
              ToggleRow(
                label: 'Visit history',
                subtitle: 'Powers Progress and streaks',
                value: p.visitHistory,
                onChanged: (v) => _save(p.copyWith(visitHistory: v)),
              ),
              ToggleRow(
                label: 'Personalised JD offers',
                subtitle: 'Uses your JD Status activity',
                value: p.personalisedOffers,
                onChanged: (v) => _save(p.copyWith(personalisedOffers: v)),
              ),
              ToggleRow(
                label: 'Location',
                subtitle: 'Only for the gym finder',
                value: p.location,
                onChanged: (v) => _save(p.copyWith(location: v)),
              ),
              ListRow(
                label: 'Signed-in devices',
                subtitle: p.devicesLabel,
                height: 64,
                chevron: false,
                trailing: TextButton(
                  onPressed: () => context.push(Routes.devices),
                  style: TextButton.styleFrom(minimumSize: const Size(44, 44)),
                  child: Text(
                    'Sign out all',
                    style: AppText.smallStrong(t.bad),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
      bottom: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: AppCard(
                  color: t.tint,
                  borderColor: t.tintLine,
                  onTap: _exporting ? null : _export,
                  semanticLabel: 'Download my data',
                  child: _Tile(
                    icon: Icons.download_rounded,
                    iconColor: t.tintInk,
                    label: _exporting ? 'Preparing…' : 'Download my data',
                    labelColor: t.ink,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppCard(
                  onTap: () => context.push(Routes.deleteAccount),
                  semanticLabel: 'Delete my account',
                  child: _Tile(
                    icon: Icons.delete_outline_rounded,
                    iconColor: t.bad,
                    label: 'Delete my account',
                    labelColor: t.bad,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.labelColor,
  });
  final IconData icon;
  final Color iconColor;
  final String label;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor),
          const SizedBox(height: 12),
          Text(label, style: AppText.bodyStrong(labelColor)),
        ],
      ),
    );
  }
}
