import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/cached_fetch.dart';
import 'states.dart';

/// Renders an [AsyncValue] of [Loaded] data: skeleton while loading, error with retry,
/// and an offline banner above saved data.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.value,
    required this.builder,
    required this.onRetry,
    this.loading,
  });

  final AsyncValue<Loaded<T>> value;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback onRetry;
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    final data = value.valueOrNull;
    if (data != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (data.fromCache) const OfflineBanner(),
          builder(context, data.value),
        ],
      );
    }
    if (value.hasError) {
      return ErrorState(error: value.error!, onRetry: onRetry);
    }
    return loading ?? const SkeletonList();
  }
}
