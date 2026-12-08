import 'dart:async';

import 'package:flutter/widgets.dart';

/// Calls [onTick] every [interval] while this widget is on screen and the app is in the
/// foreground. Used for live counts.
class Poll extends StatefulWidget {
  const Poll({
    super.key,
    required this.interval,
    required this.onTick,
    required this.child,
  });
  final Duration interval;
  final VoidCallback onTick;
  final Widget child;

  @override
  State<Poll> createState() => _PollState();
}

class _PollState extends State<Poll> {
  Timer? _timer;
  late final AppLifecycleListener _life;

  @override
  void initState() {
    super.initState();
    _start();
    _life = AppLifecycleListener(
      onResume: () {
        widget.onTick();
        _start();
      },
      onPause: () => _timer?.cancel(),
    );
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.interval, (_) => widget.onTick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _life.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Rebuilds once a second, for countdowns and "updated 12s ago".
class EverySecond extends StatefulWidget {
  const EverySecond({super.key, required this.builder});
  final WidgetBuilder builder;

  @override
  State<EverySecond> createState() => _EverySecondState();
}

class _EverySecondState extends State<EverySecond> {
  late final Timer _t = Timer.periodic(
    const Duration(seconds: 1),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _t;
  }

  @override
  void dispose() {
    _t.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}
