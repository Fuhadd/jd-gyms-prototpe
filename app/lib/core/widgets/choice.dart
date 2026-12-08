import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Round radio indicator: filled green with a tick when chosen, a hairline ring when not.
class RadioDot extends StatelessWidget {
  const RadioDot({super.key, required this.selected, this.size = 22});
  final bool selected;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? t.g : Colors.transparent,
        border: selected ? null : Border.all(color: t.line, width: 1.5),
      ),
      child: selected
          ? Icon(Icons.check_rounded, size: size * .68, color: t.onG)
          : null,
    );
  }
}

/// A selectable option card: tinted with a green border when chosen.
class ChoiceCard extends StatelessWidget {
  const ChoiceCard({
    super.key,
    required this.selected,
    required this.onTap,
    required this.child,
    required this.semanticLabel,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    this.radius = 18,
    this.minHeight = 0,
  });

  final bool selected;
  final VoidCallback? onTap;
  final Widget child;
  final String semanticLabel;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      button: true,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: semanticLabel,
      onTap: onTap,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        constraints: BoxConstraints(minHeight: minHeight),
        decoration: BoxDecoration(
          color: selected ? t.tint : t.card,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: selected ? t.g : t.line,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: BorderRadius.circular(radius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// Square tick box with text beside it, as in "Tell me about quiet times and offers".
class CheckRow extends StatelessWidget {
  const CheckRow({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });
  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Semantics(
      checked: value,
      label: label,
      onTap: () => onChanged(!value),
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => onChanged(!value),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 22,
                height: 22,
                margin: const EdgeInsets.only(top: 1),
                decoration: BoxDecoration(
                  color: value ? t.g : Colors.transparent,
                  borderRadius: BorderRadius.circular(7),
                  border: value ? null : Border.all(color: t.line, width: 1.5),
                ),
                child: value
                    ? Icon(Icons.check_rounded, size: 16, color: t.onG)
                    : null,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: AppText.lead(t.mute, 13).copyWith(height: 1.45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Quiet", "Busy" or "Very busy" with a coloured dot. Level is quiet, busy or very_busy.
class BusyLabel extends StatelessWidget {
  const BusyLabel({
    super.key,
    required this.level,
    required this.label,
    this.size = 12,
  });
  final String level;
  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final (dot, text) = switch (level) {
      'very_busy' || 'veryBusy' => (t.bad, t.bad),
      'busy' => (t.amber, t.warn),
      _ => (t.g, t.ok),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(label, style: AppText.smallStrong(text, size)),
      ],
    );
  }
}

/// Rounded search box with a magnifier, as on Find a gym and Choose your home gym.
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.controller,
  });
  final String hint;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      decoration: BoxDecoration(
        color: t.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.line),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: t.mute),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              textInputAction: TextInputAction.search,
              style: AppText.body(t.ink),
              cursorColor: t.g,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: AppText.lead(t.mute),
                border: InputBorder.none,
                isCollapsed: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
