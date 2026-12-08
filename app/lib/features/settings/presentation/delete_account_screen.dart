import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/session/session.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../membership/data/membership_repository.dart';
import '../data/settings_repository.dart';

class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final _confirm = TextEditingController();
  bool _busy = false;
  bool _exporting = false;
  String? _error;

  @override
  void dispose() {
    _confirm.dispose();
    super.dispose();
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

  Future<void> _delete() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(settingsRepositoryProvider).deleteAccount();
      await ref.read(sessionProvider.notifier).forget();
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final ms = ref.watch(membershipProvider).valueOrNull?.value;
    final active = ms?.status == 'active';
    final typed = _confirm.text.trim() == 'DELETE';
    return FlowPage(
      content: [
        const ScreenHeader('Delete account', fallback: Routes.privacy),
        const SizedBox(height: 16),
        Text(
          "This can't be undone. Here's what we delete for good:",
          style: AppText.lead(t.mute),
        ),
        const SizedBox(height: 14),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final s in const [
                'Your profile and photo',
                'Visit history, streaks and progress',
                'Class bookings and waitlists',
                'Saved payment methods',
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      ExcludeSemantics(
                        child: Text('✕', style: AppText.smallStrong(t.bad)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(s, style: AppText.bodyStrong(t.ink, 14)),
                      ),
                    ],
                  ),
                ),
              Text(
                'We only keep payment records the law says we must.',
                style: AppText.caption(t.mute),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        if (active)
          AppCard(
            color: t.badTint,
            borderWidth: 0,
            onTap: () => context.push(Routes.cancel),
            semanticLabel:
                'Membership active, cancel first. You can delete once it is cancelled.',
            child: Row(
              children: [
                Icon(Icons.error_outline_rounded, color: t.bad),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Membership active · cancel first',
                        style: AppText.bodyStrong(t.ink, 14),
                      ),
                      Text(
                        "You can delete once it's cancelled",
                        style: AppText.caption(t.mute),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded, color: t.mute),
              ],
            ),
          ),
        const SizedBox(height: 10),
        AppCard(
          onTap: _exporting ? null : _export,
          semanticLabel: 'Download my data first',
          child: Row(
            children: [
              Icon(Icons.download_rounded, color: t.gText),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _exporting
                      ? 'Preparing your data…'
                      : 'Download my data first',
                  style: AppText.bodyStrong(t.ink, 14),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: 'Type DELETE to confirm',
          controller: _confirm,
          hint: 'DELETE',
          error: _error,
          enabled: !active,
          textCapitalization: TextCapitalization.characters,
          onChanged: (_) => setState(() => _error = null),
        ),
      ],
      bottom: [
        DestructiveButton(
          'Delete my account',
          loading: _busy,
          onPressed: !active && typed && !_busy ? _delete : null,
        ),
      ],
    );
  }
}
