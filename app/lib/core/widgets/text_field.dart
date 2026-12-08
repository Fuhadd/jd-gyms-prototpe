import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import 'motion.dart';

/// Labelled input from the designs: the label sits inside the box, which gets a green
/// border while focused and a red one with a message when there is an error.
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.hint,
    this.error,
    this.keyboardType,
    this.textInputAction,
    this.onSubmitted,
    this.onChanged,
    this.autofillHints,
    this.inputFormatters,
    this.autofocus = false,
    this.obscure = false,
    this.maxLines = 1,
    this.textCapitalization = TextCapitalization.none,
    this.enabled = true,
    this.focusNode,
  });

  final String label;
  final TextEditingController? controller;
  final String? hint;
  final String? error;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final ValueChanged<String>? onChanged;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final bool obscure;
  final int maxLines;
  final TextCapitalization textCapitalization;
  final bool enabled;
  final FocusNode? focusNode;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focus = widget.focusNode ?? FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(_changed);
  }

  void _changed() => setState(() {});

  @override
  void dispose() {
    _focus.removeListener(_changed);
    if (widget.focusNode == null) _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tok;
    final focused = _focus.hasFocus;
    final hasError = widget.error != null;
    final borderColor = hasError ? t.bad : (focused ? t.g : t.line);
    final labelColor = hasError ? t.bad : (focused ? t.gText : t.mute);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Merged so the label is read with the field and the whole box is the target.
        MergeSemantics(
          child: GestureDetector(
            onTap: () => _focus.requestFocus(),
            child: AnimatedContainer(
              duration: Motion.of(context),
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
              decoration: BoxDecoration(
                color: t.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: borderColor,
                  width: focused || hasError ? 1.5 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: AppText.caption(
                      labelColor,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                  TextField(
                    controller: widget.controller,
                    focusNode: _focus,
                    enabled: widget.enabled,
                    autofocus: widget.autofocus,
                    obscureText: widget.obscure,
                    maxLines: widget.maxLines,
                    minLines: 1,
                    keyboardType: widget.keyboardType,
                    textInputAction: widget.textInputAction,
                    textCapitalization: widget.textCapitalization,
                    onSubmitted: widget.onSubmitted,
                    onChanged: widget.onChanged,
                    autofillHints: widget.autofillHints,
                    inputFormatters: widget.inputFormatters,
                    cursorColor: t.g,
                    style: AppText.body(t.ink, 16),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: const EdgeInsets.only(top: 3, bottom: 2),
                      border: InputBorder.none,
                      hintText: widget.hint,
                      hintStyle: AppText.lead(t.mute, 16).copyWith(height: 1.2),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
            child: Semantics(
              liveRegion: true,
              child: Text(widget.error!, style: AppText.small(t.bad)),
            ),
          ),
      ],
    );
  }
}
