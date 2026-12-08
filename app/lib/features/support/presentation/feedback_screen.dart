import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/support_repository.dart';

const feedbackTopics = [
  'Getting in',
  'Booking classes',
  'Rewards',
  'An idea',
  'Something broke',
];

class FeedbackScreen extends ConsumerStatefulWidget {
  const FeedbackScreen({super.key});

  @override
  ConsumerState<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends ConsumerState<FeedbackScreen> {
  int? _score;
  String? _topic;
  final _text = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (_score == null) {
      setState(() => _error = 'Pick a score from 1 to 5.');
      return;
    }
    if (_text.text.trim().isEmpty) {
      setState(() => _error = 'Tell us a little more.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref
          .read(supportRepositoryProvider)
          .feedback(score: _score!, topic: _topic, text: _text.text);
      if (!mounted) return;
      showToast(context, r.message);
      goBack(context, Routes.help);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return FlowPage(
      content: [
        const Align(
          alignment: Alignment.centerLeft,
          child: BackCircleButton(fallback: Routes.help),
        ),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text("How's the app?", style: AppText.display(32, t.ink)),
        ),
        const SizedBox(height: 8),
        Text('The app team reads every message.', style: AppText.lead(t.mute)),
        const SizedBox(height: 20),
        Row(
          children: [
            for (var n = 1; n <= 5; n++) ...[
              if (n > 1) const SizedBox(width: 8),
              Expanded(
                child: Tappable(
                  onTap: () => setState(() {
                    _score = n;
                    _error = null;
                  }),
                  radius: 16,
                  semanticLabel:
                      '$n out of 5${n == 1
                          ? ', not great'
                          : n == 5
                          ? ', love it'
                          : ''}${_score == n ? ', selected' : ''}',
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _score == n ? t.g : t.card,
                      borderRadius: BorderRadius.circular(16),
                      border: _score == n ? null : Border.all(color: t.line),
                    ),
                    child: Text(
                      '$n',
                      style: AppText.number(20, _score == n ? t.onG : t.ink),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        ExcludeSemantics(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Not great', style: AppText.smallStrong(t.mute, 12)),
                Text('Love it', style: AppText.smallStrong(t.mute, 12)),
              ],
            ),
          ),
        ),
        const SectionLabel("What's it about?", top: 20),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final topic in feedbackTopics)
              AppChip(
                topic,
                selected: _topic == topic,
                onTap: () =>
                    setState(() => _topic = _topic == topic ? null : topic),
              ),
          ],
        ),
        const SizedBox(height: 14),
        AppTextField(
          label: 'Your message',
          controller: _text,
          hint: "I'd love to book the same class every week in one go.",
          maxLines: 4,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
        ),
        const SizedBox(height: 10),
        AppCard(
          radius: 16,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          onTap: () =>
              showNotInPrototype(context, feature: 'Attaching screenshots'),
          semanticLabel: 'Attach a screenshot, optional',
          child: Row(
            children: [
              IconTile(Icons.image_outlined, background: t.card2, color: t.ink),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Attach a screenshot',
                      style: AppText.bodyStrong(t.ink, 14),
                    ),
                    Text(
                      'Optional · app version added for you',
                      style: AppText.caption(t.mute),
                    ),
                  ],
                ),
              ),
              Icon(Icons.add_rounded, color: t.gText),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(_error!, style: AppText.smallStrong(t.bad)),
          ),
        ],
      ],
      bottom: [
        PrimaryButton(
          'Send feedback',
          loading: _busy,
          onPressed: _busy ? null : _send,
        ),
      ],
    );
  }
}
