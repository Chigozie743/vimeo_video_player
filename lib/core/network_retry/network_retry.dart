import 'dart:async';

import 'package:retry/retry.dart';

abstract class NetworkRetry {
  Future<T> networkRetry<T>(
    FutureOr<T> Function() function, {
    int maxAttempts,
    Duration maxDelay,
    Duration initialDelay,
    bool Function(Exception)? retryIf,
  });
}
class NetworkRetryImpl implements NetworkRetry {
  static NetworkRetryImpl? _instance;

  factory NetworkRetryImpl() {
    _instance ??= NetworkRetryImpl._();
    return _instance!;
  }

  NetworkRetryImpl._();

  @override
  Future<T> networkRetry<T>(
    FutureOr<T> Function() function, {
    int maxAttempts = 5,
    Duration initialDelay = const Duration(milliseconds: 500),
    Duration maxDelay = const Duration(seconds: 16),
    bool Function(Exception)? retryIf,
  }) async {
    // (e) => e is SocketException || e is TimeoutException,
    final retryOptions = RetryOptions(
      maxAttempts: maxAttempts,
      delayFactor: initialDelay,
      maxDelay: maxDelay,
    );

    return await retryOptions.retry(
      () async {
        return await function();
      },
      retryIf: (e) => retryIf == null || retryIf(e),
    );
  }
}
