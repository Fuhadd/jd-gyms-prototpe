import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';

/// Goes to [to] after the first frame. Used when a screen is opened without the state it
/// needs, such as a join step opened from a stale link.
class RedirectTo extends StatefulWidget {
  const RedirectTo(this.to, {super.key});
  final String to;

  @override
  State<RedirectTo> createState() => _RedirectToState();
}

class _RedirectToState extends State<RedirectTo> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.go(widget.to);
    });
  }

  @override
  Widget build(BuildContext context) =>
      Scaffold(backgroundColor: context.tok.bg);
}
