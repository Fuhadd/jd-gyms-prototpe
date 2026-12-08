import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/support_repository.dart';
import '../domain/support_models.dart';

class SupportScreen extends ConsumerStatefulWidget {
  const SupportScreen({super.key});

  @override
  ConsumerState<SupportScreen> createState() => _SupportScreenState();
}

class _Pending {
  _Pending(this.text, this.topic);
  final String text;
  final String? topic;
  bool failed = false;
}

class _SupportScreenState extends ConsumerState<SupportScreen> {
  final _text = TextEditingController();
  final _scroll = ScrollController();
  final _sent = <SupportMessage>[];
  final _pending = <_Pending>[];
  String? _topic;

  @override
  void dispose() {
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send([_Pending? retry]) async {
    final p = retry ?? _Pending(_text.text.trim(), _topic);
    if (p.text.isEmpty) return;
    setState(() {
      p.failed = false;
      if (retry == null) {
        _pending.add(p);
        _text.clear();
      }
    });
    _toBottom();
    try {
      final messages = await ref
          .read(supportRepositoryProvider)
          .send(p.text, topic: p.topic);
      if (!mounted) return;
      setState(() {
        _pending.remove(p);
        _sent.addAll(messages);
      });
      _toBottom();
    } on ApiException {
      if (mounted) setState(() => p.failed = true);
    }
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          0,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final c = ref.watch(conversationProvider);
    final conv = c.valueOrNull?.value;
    final seen = {
      for (final m in conv?.messages ?? const <SupportMessage>[]) m.id,
    };
    final messages = [
      ...?conv?.messages,
      for (final m in _sent)
        if (!seen.contains(m.id)) m,
    ];
    return Scaffold(
      backgroundColor: t.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
              child: Row(
                children: [
                  const BackCircleButton(fallback: Routes.help),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            conv?.title ?? 'Member support',
                            style: AppText.cardTitle(t.ink),
                          ),
                        ),
                        Row(
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: t.g,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                conv?.status ?? 'Online',
                                style: AppText.caption(t.mute),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: t.line),
            if (c.valueOrNull?.fromCache ?? false)
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 10, 20, 0),
                child: OfflineBanner(),
              ),
            SizedBox(
              height: 58,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                children: [
                  for (final topic in conv?.topics ?? const <String>[]) ...[
                    AppChip(
                      topic,
                      height: 34,
                      selected: _topic == topic,
                      onTap: () {
                        if (topic == 'Feedback') {
                          context.push(Routes.feedback);
                          return;
                        }
                        setState(() => _topic = _topic == topic ? null : topic);
                      },
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            Expanded(
              child: conv == null
                  ? (c.hasError
                        ? Padding(
                            padding: const EdgeInsets.all(20),
                            child: ErrorState(
                              error: c.error!,
                              onRetry: () =>
                                  ref.invalidate(conversationProvider),
                            ),
                          )
                        : const Padding(
                            padding: EdgeInsets.all(20),
                            child: SkeletonList(
                              header: false,
                              cards: 3,
                              cardHeight: 56,
                            ),
                          ))
                  : ListView(
                      controller: _scroll,
                      reverse: true,
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                      children: [
                        for (final p in _pending.reversed)
                          _PendingBubble(p: p, onRetry: () => _send(p)),
                        for (var i = messages.length - 1; i >= 0; i--)
                          _MessageView(
                            m: messages[i],
                            showTime:
                                i == 0 ||
                                messages[i].timeLabel !=
                                    messages[i - 1].timeLabel,
                          ),
                      ],
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      textField: true,
                      label: 'Message',
                      child: TextField(
                        controller: _text,
                        minLines: 1,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _send(),
                        style: AppText.body(t.ink),
                        decoration: InputDecoration(
                          hintText: _topic == null
                              ? 'Message'
                              : 'Message about $_topic',
                          hintStyle: AppText.lead(t.mute),
                          filled: true,
                          fillColor: t.card,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 15,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(26),
                            borderSide: BorderSide(color: t.line),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(26),
                            borderSide: BorderSide(color: t.g, width: 1.5),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Tappable(
                    onTap: _send,
                    radius: 26,
                    semanticLabel: 'Send',
                    child: Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: t.g,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_upward_rounded, color: t.onG),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({required this.m, required this.showTime});
  final SupportMessage m;
  final bool showTime;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final mine = m.sender == 'member';
    final card = m.card;
    return Column(
      crossAxisAlignment: mine
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        if (showTime)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(m.timeLabel, style: AppText.smallStrong(t.mute, 12)),
            ),
          ),
        if (m.text.isNotEmpty) _Bubble(text: m.text, mine: mine),
        if (card != null) ...[
          if (m.text.isNotEmpty) const SizedBox(height: 10),
          _RichCard(card: card),
        ],
        const SizedBox(height: 10),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.text, required this.mine, this.faded = false});
  final String text;
  final bool mine;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    const r = Radius.circular(20);
    const tail = Radius.circular(6);
    return Semantics(
      label: '${mine ? 'You' : 'Support'}: $text',
      excludeSemantics: true,
      child: FractionallySizedBox(
        widthFactor: .8,
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Align(
          alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
          child: Opacity(
            opacity: faded ? .6 : 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: mine ? t.g : t.card,
                border: mine ? null : Border.all(color: t.line),
                borderRadius: BorderRadius.only(
                  topLeft: r,
                  topRight: r,
                  bottomLeft: mine ? r : tail,
                  bottomRight: mine ? tail : r,
                ),
              ),
              child: Text(
                text,
                style: mine ? AppText.bodyStrong(t.onG) : AppText.body(t.ink),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RichCard extends StatelessWidget {
  const _RichCard({required this.card});
  final Map<String, dynamic> card;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final type = card['type'];
    if (type == 'link') {
      final route = card['route'] as String?;
      final label = card['label'] as String? ?? 'Open';
      return FractionallySizedBox(
        widthFactor: .8,
        alignment: Alignment.centerLeft,
        child: AppCard(
          radius: 20,
          onTap: route == null ? null : () => context.push(route),
          semanticLabel: label,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Expanded(child: Text(label, style: AppText.bodyStrong(t.gText))),
              Icon(Icons.chevron_right_rounded, color: t.gText),
            ],
          ),
        ),
      );
    }
    final amount = (card['amount'] as Map?)?['display'] as String?;
    final title = card['title'] as String? ?? '';
    final detail = card['detail'] as String?;
    return FractionallySizedBox(
      widthFactor: .8,
      alignment: Alignment.centerLeft,
      child: TintCard(
        radius: 20,
        semanticLabel: [title, ?amount, ?detail].join('. '),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: AppText.smallStrong(t.tintInk)),
                ),
                Icon(Icons.check_circle_rounded, size: 18, color: t.gText),
              ],
            ),
            if (amount != null) ...[
              const SizedBox(height: 8),
              Text(amount, style: AppText.number(30, t.ink)),
            ],
            if (detail != null) ...[
              const SizedBox(height: 6),
              Text(detail, style: AppText.caption(t.tintInk)),
            ],
          ],
        ),
      ),
    );
  }
}

class _PendingBubble extends StatelessWidget {
  const _PendingBubble({required this.p, required this.onRetry});
  final _Pending p;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _Bubble(text: p.text, mine: true, faded: true),
          const SizedBox(height: 4),
          if (p.failed)
            TextLink('Not sent. Tap to try again', size: 12, onTap: onRetry)
          else
            Text('Sending…', style: AppText.caption(t.mute)),
        ],
      ),
    );
  }
}
