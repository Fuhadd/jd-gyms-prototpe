import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/widgets.dart';
import '../data/notifications_repository.dart';
import '../domain/notification_models.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  Future<void> _markAll(BuildContext context, WidgetRef ref) async {
    try {
      await ref.read(notificationsRepositoryProvider).markRead();
    } on ApiException catch (e) {
      if (context.mounted) showToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final n = ref.watch(notificationsProvider);
    final unread = n.valueOrNull?.value.unreadCount ?? 0;
    return AppPage(
      onRefresh: () async {
        ref.invalidate(notificationsProvider);
        await ref.read(notificationsProvider.future);
      },
      children: [
        ScreenHeader(
          'Notifications',
          fallback: Routes.home,
          trailing: TextLink(
            'Settings',
            size: 13,
            onTap: () => context.push(Routes.settings),
          ),
        ),
        AsyncView(
          value: n,
          onRetry: () => ref.invalidate(notificationsProvider),
          builder: (context, d) {
            if (d.groups.every((g) => g.items.isEmpty)) {
              return const Padding(
                padding: EdgeInsets.only(top: 40),
                child: EmptyState(
                  icon: Icons.notifications_none_rounded,
                  title: "You're all caught up",
                  body:
                      'Class reminders, waitlist news and quiet-gym alerts show here.',
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, g) in d.groups.indexed) ...[
                  if (g.items.isNotEmpty) ...[
                    SectionLabel(
                      g.label,
                      top: 22,
                      trailing: i == 0 && unread > 0
                          ? TextLink(
                              'Mark all read',
                              size: 13,
                              onTap: () => _markAll(context, ref),
                            )
                          : null,
                    ),
                    GroupCard(
                      children: [
                        for (final item in g.items) _NotificationRow(n: item),
                      ],
                    ),
                  ],
                ],
                const SizedBox(height: 14),
                Text(
                  'Turn types of notification on or off in Settings.',
                  textAlign: TextAlign.center,
                  style: AppText.caption(t.mute),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _NotificationRow extends ConsumerWidget with FullWidthRow {
  const _NotificationRow({required this.n});
  final AppNotification n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tok;
    final Widget badge = switch ((n.badge, n.kind)) {
      (final String b, _) => Text(b, style: AppText.smallStrong(t.tintInk)),
      (_, 'quiet') => Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: t.g, shape: BoxShape.circle),
      ),
      (_, 'waitlist') => Icon(
        Icons.hourglass_top_rounded,
        size: 18,
        color: t.tintInk,
      ),
      (_, 'payment') => Icon(
        Icons.receipt_long_outlined,
        size: 18,
        color: t.tintInk,
      ),
      (_, 'reminder') => Icon(Icons.alarm_rounded, size: 18, color: t.tintInk),
      (_, 'offer') => Icon(
        Icons.local_offer_outlined,
        size: 18,
        color: t.tintInk,
      ),
      _ => Icon(Icons.notifications_none_rounded, size: 18, color: t.tintInk),
    };
    final paymentProblem = n.kind == 'payment' && n.title.contains("didn't");
    return Semantics(
      button: true,
      label: '${n.read ? '' : 'New. '}${n.title}. ${n.body}. ${n.timeLabel}',
      excludeSemantics: true,
      child: InkWell(
        onTap: () {
          if (!n.read) {
            ref
                .read(notificationsRepositoryProvider)
                .markRead([n.id])
                .catchError((Object _) {});
          }
          context.push(n.route);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: paymentProblem ? t.badTint : t.tint,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: paymentProblem
                    ? Icon(Icons.error_outline_rounded, size: 18, color: t.bad)
                    : badge,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            n.title,
                            style: AppText.bodyStrong(t.ink),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(n.timeLabel, style: AppText.caption(t.mute)),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(n.body, style: AppText.small(t.mute)),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: n.read ? Colors.transparent : t.g,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
