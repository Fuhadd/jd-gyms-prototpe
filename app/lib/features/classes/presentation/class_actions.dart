import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/widgets.dart';
import '../data/classes_repository.dart';
import '../domain/class_models.dart';

/// Books [c] and opens the confirmation. Returns true when booked.
Future<bool> bookClass(BuildContext context, WidgetRef ref, GymClass c) async {
  try {
    await ref.read(classesRepositoryProvider).book(c);
    if (context.mounted) context.push(Routes.booked(c.id));
    return true;
  } on ApiException catch (e) {
    if (!context.mounted) return false;
    if (e.code == 'class_full') {
      final join = await confirmSheet(
        context,
        icon: Icons.hourglass_top_rounded,
        title: 'That class just filled up',
        body: "Join the waitlist and we'll offer you a space if one opens.",
        confirm: 'Join the waitlist',
      );
      if (join && context.mounted) {
        await joinWaitlist(context, ref, c);
      }
    } else {
      showToast(context, e.message);
    }
    return false;
  }
}

Future<void> joinWaitlist(
  BuildContext context,
  WidgetRef ref,
  GymClass c,
) async {
  try {
    final w = await ref.read(classesRepositoryProvider).joinWaitlist(c.id);
    if (context.mounted) {
      showToast(
        context,
        "You're #${w.position ?? 1} on the waitlist for ${c.name}. We'll offer you a "
        'space if one opens.',
      );
    }
  } on ApiException catch (e) {
    if (context.mounted) showToast(context, e.message);
  }
}

Future<void> leaveWaitlist(
  BuildContext context,
  WidgetRef ref,
  GymClass c,
) async {
  final id = c.waitlistId;
  if (id == null) return;
  final ok = await confirmSheet(
    context,
    title: 'Leave the waitlist?',
    body: "You'll lose your place for ${c.name} at ${c.timeLabel}.",
    confirm: 'Leave waitlist',
    cancel: 'Stay on it',
    destructive: true,
  );
  if (!ok || !context.mounted) return;
  try {
    await ref.read(classesRepositoryProvider).leaveWaitlist(id, c.id);
    if (context.mounted) showToast(context, "You've left the waitlist.");
  } on ApiException catch (e) {
    if (context.mounted) showToast(context, e.message);
  }
}

/// "Priya covering" or "With Tom".
String whoTeaches(GymClass c) => c.coverInstructor != null
    ? '${c.coverInstructor} covering'
    : 'With ${c.instructor}';
