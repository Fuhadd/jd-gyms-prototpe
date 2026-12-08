import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'buttons.dart';

/// Shows [child] in the app's bottom sheet style.
Future<T?> showAppSheet<T>(BuildContext context, {required Widget child}) {
  final t = context.tok;
  return showModalBottomSheet<T>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: t.onG.withValues(alpha: .4),
    builder: (_) => child,
  );
}

/// Bottom sheet chrome: rounded top, grab handle and padding.
class BottomSheetScaffold extends StatelessWidget {
  const BottomSheetScaffold({
    super.key,
    required this.children,
    this.scrollable = true,
  });
  final List<Widget> children;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    final safe = MediaQuery.paddingOf(context).bottom;
    final body = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Container(
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: t.line,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
        ...children,
      ],
    );
    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * .92,
        ),
        decoration: BoxDecoration(
          color: t.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        padding: EdgeInsets.fromLTRB(20, 10, 20, (safe > 0 ? safe : 16) + 16),
        child: scrollable ? SingleChildScrollView(child: body) : body,
      ),
    );
  }
}

/// Round icon at the top of a sheet or confirmation screen.
class SheetIcon extends StatelessWidget {
  const SheetIcon(
    this.icon, {
    super.key,
    this.background,
    this.color,
    this.size = 56,
  });
  final IconData icon;
  final Color? background;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: background ?? t.tint,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color ?? t.tintInk, size: size * .46),
      ),
    );
  }
}

/// The answer for anything not built in this prototype, so no button is dead.
Future<void> showNotInPrototype(BuildContext context, {String? feature}) {
  final t = context.tok;
  return showAppSheet<void>(
    context,
    child: Builder(
      builder: (context) => BottomSheetScaffold(
        children: [
          const SizedBox(height: 20),
          SheetIcon(
            Icons.construction_rounded,
            background: t.card2,
            color: t.ink,
          ),
          const SizedBox(height: 16),
          Text('Not in this prototype', style: AppText.display(26, t.ink)),
          const SizedBox(height: 6),
          Text(
            feature == null
                ? "This part isn't built in the concept yet. In the real app it would open here."
                : "$feature isn't built in the concept yet. In the real app it would open here.",
            style: AppText.lead(t.mute),
          ),
          const SizedBox(height: 20),
          PrimaryButton('OK', onPressed: () => Navigator.of(context).pop()),
        ],
      ),
    ),
  );
}

/// Simple confirm sheet. Returns true when the member confirms.
Future<bool> confirmSheet(
  BuildContext context, {
  required String title,
  String? body,
  required String confirm,
  String cancel = 'Not now',
  bool destructive = false,
  IconData? icon,
}) async {
  final t = context.tok;
  final ok = await showAppSheet<bool>(
    context,
    child: Builder(
      builder: (context) => BottomSheetScaffold(
        children: [
          const SizedBox(height: 20),
          if (icon != null) ...[
            SheetIcon(
              icon,
              background: destructive ? t.badTint : t.tint,
              color: destructive ? t.bad : t.tintInk,
            ),
            const SizedBox(height: 16),
          ],
          Text(title, style: AppText.display(26, t.ink)),
          if (body != null) ...[
            const SizedBox(height: 6),
            Text(body, style: AppText.lead(t.mute)),
          ],
          const SizedBox(height: 18),
          if (destructive) ...[
            PrimaryButton(
              cancel,
              height: 54,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            const SizedBox(height: 10),
            DestructiveButton(
              confirm,
              height: 54,
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ] else ...[
            PrimaryButton(
              confirm,
              height: 54,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 10),
            SecondaryButton(
              cancel,
              height: 54,
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ],
      ),
    ),
  );
  return ok ?? false;
}

/// Floating confirmation message.
void showToast(BuildContext context, String message) {
  ScaffoldMessenger.maybeOf(context)
    ?..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
}

/// Places a [BottomSheetScaffold] at the bottom of a transparent route, like a modal
/// sheet.
class SheetRouteFrame extends StatelessWidget {
  const SheetRouteFrame({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.bottomCenter,
    child: Material(type: MaterialType.transparency, child: child),
  );
}
