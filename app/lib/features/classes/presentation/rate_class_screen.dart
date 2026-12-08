import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';

const _faces = [
  ('😣', 'Awful'),
  ('🙁', 'Not great'),
  ('😐', 'OK'),
  ('🙂', 'Good'),
  ('😍', 'Loved it'),
];
const _tags = [
  'Great music',
  'Loved the coach',
  'Too busy',
  'Too hard',
  'Kit issue',
];

class RateClassScreen extends ConsumerStatefulWidget {
  const RateClassScreen({super.key, required this.classId});
  final int classId;

  @override
  ConsumerState<RateClassScreen> createState() => _RateClassScreenState();
}

class _RateClassScreenState extends ConsumerState<RateClassScreen> {
  int? _score;
  final _picked = <String>{};
  final _comment = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final score = _score;
    if (score == null) return;
    setState(() => _busy = true);
    try {
      final r = await ref
          .read(classesRepositoryProvider)
          .rate(widget.classId, score, _picked.toList(), _comment.text);
      if (!mounted) return;
      showToast(context, r.message);
      context.go(Routes.classes);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _busy = false);
      showToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = ref.watch(classDetailProvider(widget.classId)).valueOrNull?.value;
    final coach = c?.coverInstructor ?? c?.instructor ?? '';
    return AppPage(
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Semantics(
            button: true,
            label: 'Skip rating',
            onTap: () => goBack(context, Routes.classes),
            excludeSemantics: true,
            child: InkWell(
              onTap: () => goBack(context, Routes.classes),
              child: SizedBox(
                height: 44,
                child: Center(
                  child: Text('Skip', style: AppText.bodyStrong(t.mute)),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: t.tint, shape: BoxShape.circle),
              child: Text(
                coach.length >= 2 ? coach.substring(0, 2).toUpperCase() : coach,
                style: AppText.bodyStrong(t.tintInk, 17),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (c != null)
                    Text(
                      '${c.name} with $coach · ${c.timeLabel}',
                      style: AppText.small(t.mute),
                    ),
                  const SizedBox(height: 2),
                  Semantics(
                    header: true,
                    child: Text('How was it?', style: AppText.h1(t.ink)),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        AppCard(
          radius: 24,
          padding: const EdgeInsets.fromLTRB(14, 20, 14, 16),
          child: Column(
            children: [
              Row(
                children: [
                  for (var i = 0; i < _faces.length; i++) ...[
                    if (i > 0) const SizedBox(width: 6),
                    Expanded(
                      child: ChoiceCard(
                        selected: _score == i + 1,
                        semanticLabel: _faces[i].$2,
                        radius: 16,
                        minHeight: 56,
                        padding: EdgeInsets.zero,
                        onTap: () => setState(() => _score = i + 1),
                        child: SizedBox(
                          height: 56,
                          child: Center(
                            child: AnimatedScale(
                              scale: _score == i + 1 ? 1.15 : 1,
                              duration: Motion.of(context),
                              child: Text(
                                _faces[i].$1,
                                style: const TextStyle(fontSize: 26, height: 1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 14),
              Semantics(
                liveRegion: true,
                child: Text(
                  _score == null ? 'Tap a face' : _faces[_score! - 1].$2,
                  style: AppText.bodyStrong(_score == null ? t.mute : t.ink),
                ),
              ),
            ],
          ),
        ),
        const SectionLabel('What stood out? (optional)', top: 22),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final tag in _tags)
              AppChip(
                tag,
                height: 38,
                selected: _picked.contains(tag),
                onTap: () => setState(
                  () => _picked.contains(tag)
                      ? _picked.remove(tag)
                      : _picked.add(tag),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        AppTextField(
          label: coach.isEmpty
              ? 'Anything for the team?'
              : 'Anything for $coach or the team?',
          controller: _comment,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          'Send',
          loading: _busy,
          onPressed: _score == null || _busy ? null : _send,
        ),
        const SizedBox(height: 10),
        Text(
          'Coaches see ratings, never your name.',
          textAlign: TextAlign.center,
          style: AppText.caption(t.mute),
        ),
      ],
    );
  }
}
