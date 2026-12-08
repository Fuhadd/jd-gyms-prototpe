import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/device/device_actions.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../gyms/data/gyms_repository.dart';
import '../../gyms/domain/gym_models.dart';
import '../data/support_repository.dart';

const gymMessageTopics = ['Lost property', 'Induction', 'Other'];

class ContactGymScreen extends ConsumerWidget {
  const ContactGymScreen({super.key, required this.gymId});
  final String gymId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = ref.watch(gymDetailProvider(gymId));
    return AppPage(
      onRefresh: () async {
        ref.invalidate(gymDetailProvider(gymId));
        await ref.read(gymDetailProvider(gymId).future);
      },
      children: [
        const ScreenHeader('Contact your gym', fallback: Routes.profile),
        const SizedBox(height: 18),
        AsyncView(
          value: g,
          onRetry: () => ref.invalidate(gymDetailProvider(gymId)),
          builder: (context, gym) => _Body(gym: gym),
        ),
      ],
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.gym});
  final GymDetail gym;

  Future<void> _open(BuildContext context, WidgetRef ref, Uri uri) async {
    final ok = await ref.read(deviceActionsProvider).openUrl(uri);
    if (!ok && context.mounted) {
      showToast(context, "Couldn't open that on this phone");
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final ios = Theme.of(context).platform == TargetPlatform.iOS;
    final directions = ios
        ? Uri.https('maps.apple.com', '/', {'daddr': '${gym.lat},${gym.lon}'})
        : Uri.https('www.google.com', '/maps/dir/', {
            'api': '1',
            'destination': '${gym.lat},${gym.lon}',
          });
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          radius: 24,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(gym.name, style: AppText.title(t.ink)),
                        const SizedBox(height: 2),
                        Text(
                          '${gym.opening} · ${gym.distanceLabel} away',
                          style: AppText.smallStrong(t.mute),
                        ),
                      ],
                    ),
                  ),
                  Pill(
                    gym.staffedNow ? 'Staffed now' : 'No staff now',
                    background: gym.staffedNow ? t.tint : t.card2,
                    color: gym.staffedNow ? t.tintInk : t.mute,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Team on site today ${gym.staffedToday}',
                style: AppText.smallStrong(t.ink),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _Action(
                    icon: Icons.call_outlined,
                    label: 'Call',
                    semantic: 'Call ${gym.phone}',
                    onTap: () => _open(
                      context,
                      ref,
                      Uri(scheme: 'tel', path: gym.phone.replaceAll(' ', '')),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _Action(
                    icon: Icons.mail_outline_rounded,
                    label: 'Email',
                    semantic: 'Email ${gym.email}',
                    onTap: () => _open(
                      context,
                      ref,
                      Uri(scheme: 'mailto', path: gym.email),
                    ),
                  ),
                  const SizedBox(width: 8),
                  _Action(
                    icon: Icons.directions_outlined,
                    label: 'Directions',
                    semantic: 'Directions to ${gym.name}',
                    onTap: () => _open(context, ref, directions),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SectionLabel('Message the team', top: 20),
        _MessageCard(gymId: gym.id),
        const SizedBox(height: 10),
        AppCard(
          onTap: () =>
              showAppSheet<void>(context, child: _FaultSheet(gymId: gym.id)),
          semanticLabel: "Report a broken machine. We'll tag it out of order",
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              IconTile(
                Icons.build_outlined,
                size: 40,
                background: t.badTint,
                color: t.bad,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Report a broken machine',
                      style: AppText.bodyStrong(t.ink),
                    ),
                    Text(
                      "Tell us which one, we'll tag it out of order",
                      style: AppText.caption(t.mute),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: t.mute),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                'For payments or your membership, ',
                style: AppText.caption(t.mute),
              ),
              TextLink(
                'chat with member support',
                size: 12,
                onTap: () => context.push(Routes.support),
              ),
              Text('.', style: AppText.caption(t.mute)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.label,
    required this.semantic,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final String semantic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Expanded(
      child: Tappable(
        onTap: onTap,
        radius: 16,
        semanticLabel: semantic,
        child: Container(
          height: 62,
          decoration: BoxDecoration(
            color: t.card2,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: t.ink),
              const SizedBox(height: 4),
              Text(label, style: AppText.smallStrong(t.ink, 12)),
            ],
          ),
        ),
      ),
    );
  }
}

class _MessageCard extends ConsumerStatefulWidget {
  const _MessageCard({required this.gymId});
  final String gymId;

  @override
  ConsumerState<_MessageCard> createState() => _MessageCardState();
}

class _MessageCardState extends ConsumerState<_MessageCard> {
  String _topic = gymMessageTopics.first;
  final _text = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_text.text.trim().isEmpty) {
      setState(() => _error = 'Write a message first.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref
          .read(supportRepositoryProvider)
          .messageGym(widget.gymId, _topic, _text.text);
      if (!mounted) return;
      _text.clear();
      showToast(context, r.message);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final topic in gymMessageTopics)
                AppChip(
                  topic,
                  height: 32,
                  selected: _topic == topic,
                  onTap: () => setState(() => _topic = topic),
                ),
            ],
          ),
          const SizedBox(height: 12),
          AppTextField(
            label: 'Message',
            controller: _text,
            hint: 'Left a black water bottle by the squat racks on Sunday…',
            maxLines: 3,
            error: _error,
            textCapitalization: TextCapitalization.sentences,
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 120,
              child: PrimaryButton(
                'Send',
                height: 44,
                fontSize: 14,
                loading: _busy,
                onPressed: _busy ? null : _send,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaultSheet extends ConsumerStatefulWidget {
  const _FaultSheet({required this.gymId});
  final String gymId;

  @override
  ConsumerState<_FaultSheet> createState() => _FaultSheetState();
}

class _FaultSheetState extends ConsumerState<_FaultSheet> {
  final _machine = TextEditingController();
  final _text = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _machine.dispose();
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_machine.text.trim().length < 2) {
      setState(() => _error = 'Say which machine, for example Treadmill 4.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref
          .read(supportRepositoryProvider)
          .reportFault(widget.gymId, _machine.text, _text.text);
      if (!mounted) return;
      Navigator.of(context).pop();
      showToast(context, r.message);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return BottomSheetScaffold(
      children: [
        Text('Report a broken machine', style: AppText.title(t.ink)),
        const SizedBox(height: 6),
        Text(
          'Staff tag it out of order so nobody gets hurt.',
          style: AppText.lead(t.mute, 14),
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: 'Which machine?',
          controller: _machine,
          hint: 'Treadmill 4, cardio area',
          error: _error,
          textCapitalization: TextCapitalization.sentences,
        ),
        const SizedBox(height: 10),
        AppTextField(
          label: "What's wrong? (optional)",
          controller: _text,
          hint: 'Belt slips at speed 10.',
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
        const SizedBox(height: 10),
        TextLink(
          'Add a photo',
          size: 13,
          onTap: () => showNotInPrototype(context, feature: 'Adding photos'),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          'Send report',
          loading: _busy,
          onPressed: _busy ? null : _send,
        ),
      ],
    );
  }
}
