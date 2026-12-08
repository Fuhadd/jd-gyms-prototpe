/// An error from the API (`{"error":{"code","message"}}`) or from the network.
class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.message,
    this.status,
    this.details = const {},
  });

  const ApiException.offline()
    : code = 'offline',
      message = "You're offline. Check your connection and try again.",
      status = null,
      details = const {};

  final String code;
  final String message;
  final int? status;
  final Map<String, dynamic> details;

  bool get isOffline => code == 'offline';
  bool get isUnauthorised => status == 401;

  /// Field-level validation messages, keyed by field name.
  Map<String, String> get fieldErrors {
    final f = details['fields'];
    if (f is Map) return f.map((k, v) => MapEntry('$k', '$v'));
    return const {};
  }

  @override
  String toString() => 'ApiException($status $code: $message)';
}
