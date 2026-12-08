import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../config/env.dart';
import '../storage/secure_store.dart';
import 'api_exception.dart';
import 'token_holder.dart';

/// Tracks whether the last request reached the server.
class NetworkStatus extends ValueNotifier<bool> {
  NetworkStatus() : super(false);

  bool get offline => value;
  void markOnline() => value = false;
  void markOffline() => value = true;
}

/// The one HTTP client for the app. Adds the bearer token, refreshes it once when the
/// server says it has expired, maps every failure to [ApiException] and records whether
/// the device is offline.
class ApiClient {
  ApiClient({
    required this.tokens,
    required this.network,
    required this.forceOffline,
    this.onSignedOut,
    String? baseUrl,
    HttpClientAdapter? adapter,
  }) : _dio = Dio(_options(baseUrl ?? Env.apiV1)),
       _refreshDio = Dio(_options(baseUrl ?? Env.apiV1)) {
    if (adapter != null) {
      _dio.httpClientAdapter = adapter;
      _refreshDio.httpClientAdapter = adapter;
    }
    _dio.interceptors.add(
      QueuedInterceptorsWrapper(onRequest: _onRequest, onError: _onError),
    );
  }

  final TokenHolder tokens;
  final NetworkStatus network;

  /// Developer toggle that makes every request behave as if there were no signal.
  final bool Function() forceOffline;

  /// Called when the refresh token no longer works and the member must sign in again.
  final FutureOr<void> Function()? onSignedOut;

  final Dio _dio;
  final Dio _refreshDio;

  static BaseOptions _options(String base) => BaseOptions(
    baseUrl: base,
    connectTimeout: const Duration(seconds: 6),
    receiveTimeout: const Duration(seconds: 12),
    sendTimeout: const Duration(seconds: 12),
    headers: {'Accept': 'application/json'},
  );

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) =>
      _send(() => _dio.get<dynamic>(path, queryParameters: _clean(query)));

  Future<dynamic> post(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
  }) => _send(
    () => _dio.post<dynamic>(path, data: body, queryParameters: _clean(query)),
  );

  Future<dynamic> put(String path, {Object? body}) =>
      _send(() => _dio.put<dynamic>(path, data: body));

  Future<dynamic> patch(String path, {Object? body}) =>
      _send(() => _dio.patch<dynamic>(path, data: body));

  Future<dynamic> delete(
    String path, {
    Object? body,
    Map<String, dynamic>? query,
  }) => _send(
    () =>
        _dio.delete<dynamic>(path, data: body, queryParameters: _clean(query)),
  );

  Future<Uint8List> getBytes(String path) async {
    final data = await _send(
      () => _dio.get<List<int>>(
        path,
        options: Options(responseType: ResponseType.bytes),
      ),
    );
    return Uint8List.fromList((data as List).cast<int>());
  }

  /// Sends a refresh request directly. Used by the session after cold start.
  Future<Credentials?> refreshNow() async {
    final c = tokens.current;
    if (c == null) return null;
    return _refresh(c);
  }

  Map<String, dynamic>? _clean(Map<String, dynamic>? q) {
    if (q == null) return null;
    return {
      for (final e in q.entries)
        if (e.value != null &&
            !(e.value is Iterable && (e.value as Iterable).isEmpty))
          e.key: e.value,
    };
  }

  Future<dynamic> _send<T>(Future<Response<T>> Function() call) async {
    try {
      final res = await call();
      network.markOnline();
      return res.data;
    } on DioException catch (e) {
      throw _map(e);
    }
  }

  ApiException _map(DioException e) {
    final inner = e.error;
    if (inner is ApiException) {
      if (inner.isOffline) network.markOffline();
      return inner;
    }
    switch (e.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        network.markOffline();
        return const ApiException.offline();
      case DioExceptionType.badResponse:
        network.markOnline();
        return _fromResponse(e.response);
      case DioExceptionType.cancel:
        return const ApiException(
          code: 'cancelled',
          message: 'Request cancelled.',
        );
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        if (e.response == null) {
          network.markOffline();
          return const ApiException.offline();
        }
        return _fromResponse(e.response);
    }
  }

  static ApiException _fromResponse(Response<dynamic>? r) {
    final status = r?.statusCode;
    final data = r?.data;
    if (data is Map && data['error'] is Map) {
      final err = data['error'] as Map;
      return ApiException(
        code: '${err['code'] ?? 'error'}',
        message: '${err['message'] ?? 'Something went wrong.'}',
        status: status,
        details: err['details'] is Map
            ? Map<String, dynamic>.from(err['details'] as Map)
            : const {},
      );
    }
    return ApiException(
      code: 'http_$status',
      message: 'Something went wrong. Please try again.',
      status: status,
    );
  }

  void _onRequest(RequestOptions o, RequestInterceptorHandler h) {
    if (forceOffline()) {
      h.reject(
        DioException(
          requestOptions: o,
          type: DioExceptionType.connectionError,
          error: const ApiException.offline(),
        ),
      );
      return;
    }
    final token = tokens.current?.accessToken;
    if (token != null && o.headers['Authorization'] == null) {
      o.headers['Authorization'] = 'Bearer $token';
    }
    h.next(o);
  }

  Future<void> _onError(DioException e, ErrorInterceptorHandler h) async {
    final res = e.response;
    final code = res?.data is Map && (res!.data as Map)['error'] is Map
        ? ((res.data as Map)['error'] as Map)['code']
        : null;
    final retryable =
        res?.statusCode == 401 &&
        (code == 'token_expired' || code == 'invalid_token') &&
        e.requestOptions.extra['retried'] != true;
    final creds = tokens.current;
    if (!retryable || creds == null) {
      h.next(e);
      return;
    }
    final sentWith = '${e.requestOptions.headers['Authorization'] ?? ''}';
    Credentials? fresh = creds;
    // Another queued request may already have refreshed the token.
    if (sentWith == 'Bearer ${creds.accessToken}') {
      try {
        fresh = await _refresh(creds);
      } on ApiException catch (err) {
        h.reject(
          DioException(
            requestOptions: e.requestOptions,
            error: err,
            response: res,
          ),
        );
        return;
      }
    }
    if (fresh == null) {
      h.next(e);
      return;
    }
    final o = e.requestOptions
      ..headers['Authorization'] = 'Bearer ${fresh.accessToken}'
      ..extra['retried'] = true;
    try {
      h.resolve(await _dio.fetch<dynamic>(o));
    } on DioException catch (err) {
      h.next(err);
    }
  }

  Future<Credentials?> _refresh(Credentials c) async {
    try {
      final res = await _refreshDio.post<dynamic>(
        '/auth/refresh',
        data: {'refresh_token': c.refreshToken},
      );
      final m = res.data as Map<String, dynamic>;
      final next = c.copyWith(
        accessToken: m['access_token'] as String,
        refreshToken: m['refresh_token'] as String,
        passSecret: m['pass_secret'] as String?,
      );
      await tokens.set(next);
      network.markOnline();
      return next;
    } on DioException catch (e) {
      final err = _map(e);
      if (err.isUnauthorised) {
        await tokens.clear();
        await onSignedOut?.call();
      }
      throw err;
    }
  }
}
