import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'motion.dart';

/// Small grey label above a group, e.g. "Notifications".
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key, this.top = 16, this.trailing});
  final String text;
  final double top;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(4, top, 4, 8),
      child: Semantics(
        header: true,
        child: Row(
          children: [
            Expanded(child: Text(text, style: AppText.small(context.tok.mute))),
            ?trailing,
          ],
        ),
      ),
    );
  }
}

/// Section heading with an optional link on the right ("Up next · All classes").
class SectionHeading extends StatelessWidget {
  const SectionHeading(
    this.text, {
    super.key,
    this.action,
    this.onAction,
    this.top = 22,
  });
  final String text;
  final String? action;
  final VoidCallback? onAction;
  final double top;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Padding(
      padding: EdgeInsets.fromLTRB(2, top, 2, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(text, style: AppText.h2(t.ink)),
            ),
          ),
          if (action != null)
            Semantics(
              button: true,
              label: action,
              onTap: onAction,
              excludeSemantics: true,
              child: InkWell(
                onTap: onAction,
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 44,
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      action!,
                      style: AppText.bodyStrong(t.gText, 14),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Marks a row that pads itself, so [GroupCard] puts it edge to edge like [ListRow].
mixin FullWidthRow on Widget {}

/// A card holding rows separated by hairlines, as in Settings and Profile.
class GroupCard extends StatelessWidget {
  const GroupCard({super.key, required this.children, this.padding = 16});
  final List<Widget> children;
  final double padding;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Material(
      color: t.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusCard),
        side: BorderSide(color: t.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: Divider(height: 1, thickness: 1, color: t.line),
              ),
            if (children[i] is ListRow ||
                children[i] is ToggleRow ||
                children[i] is FullWidthRow)
              children[i]
            else
              Padding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                child: children[i],
              ),
          ],
        ],
      ),
    );
  }
}

/// A tappable row with a label, optional leading icon, optional value and a chevron.
/// Without a tap action and chevron it is a summary row, with the value in bold.
class ListRow extends StatelessWidget {
  const ListRow({
    super.key,
    required this.label,
    this.value,
    this.subtitle,
    this.leading,
    this.onTap,
    this.chevron = true,
    this.height = 48,
    this.labelColor,
    this.trailing,
  });

  final String label;
  final String? value;
  final String? subtitle;
  final Widget? leading;
  final VoidCallback? onTap;
  final bool chevron;
  final double height;
  final Color? labelColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final semantic = [label, ?value, ?subtitle].join(', ');
    return Semantics(
      button: onTap != null,
      label: semantic,
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: height < 44 ? 44 : height),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 12)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(label, style: AppText.body(labelColor ?? t.ink)),
                      if (subtitle != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            subtitle!,
                            style: AppText.caption(t.mute),
                          ),
                        ),
                    ],
                  ),
                ),
                if (value != null) ...[
                  const SizedBox(width: 10),
                  Flexible(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        value!,
                        textAlign: TextAlign.right,
                        overflow: TextOverflow.ellipsis,
                        style: onTap == null && !chevron
                            ? AppText.bodyStrong(t.ink).copyWith(height: 1.2)
                            : AppText.lead(t.mute, 14).copyWith(height: 1.2),
                      ),
                    ),
                  ),
                ],
                ?trailing,
                if (chevron) ...[
                  const SizedBox(width: 8),
                  Icon(Icons.chevron_right_rounded, size: 20, color: t.mute),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The 46 by 28 switch from the designs: green when on, grey when off.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, this.onChanged});
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final d = Motion.of(context);
    return GestureDetector(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: AnimatedContainer(
        duration: d,
        width: 46,
        height: 28,
        decoration: BoxDecoration(
          color: value ? t.g : t.toggleOff,
          borderRadius: BorderRadius.circular(14),
        ),
        child: AnimatedAlign(
          duration: d,
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            margin: const EdgeInsets.all(3),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: value ? t.qr : t.knob,
              borderRadius: BorderRadius.circular(11),
            ),
          ),
        ),
      ),
    );
  }
}

/// A row with a label and an [AppSwitch]. The whole row is the tap target.
class ToggleRow extends StatelessWidget {
  const ToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
    this.leading,
  });

  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? subtitle;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      toggled: value,
      label: subtitle == null ? label : '$label, $subtitle',
      enabled: onChanged != null,
      onTap: onChanged == null ? null : () => onChanged!(!value),
      excludeSemantics: true,
      child: InkWell(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                if (leading != null) ...[leading!, const SizedBox(width: 12)],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(label, style: AppText.body(t.ink)),
                      if (subtitle != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            subtitle!,
                            style: AppText.caption(t.mute),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                AppSwitch(value: value, onChanged: onChanged),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Label on the left, value on the right; used in receipts and summaries.
class InfoRow extends StatelessWidget {
  const InfoRow(
    this.label,
    this.value, {
    super.key,
    this.strong = false,
    this.valueColor,
  });
  final String label;
  final String value;
  final bool strong;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: AppText.lead(t.mute, 14).copyWith(height: 1.3),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              value,
              style: strong
                  ? AppText.bodyStrong(valueColor ?? t.ink, 14)
                  : AppText.body(valueColor ?? t.ink, 14),
            ),
          ],
        ),
      ),
    );
  }
}
