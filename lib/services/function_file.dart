import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;


int showError = 1;
bool shouldRetry(e) {
  return e is http.ClientException ||
      e is TimeoutException ||
      e is HandshakeException ||
      e is SocketException;
}

showDebugError(e, stackTrace) {
  if (showError == 1) {
    log(e.toString());
    log(stackTrace.toString());
  }
}

traceErrorMessage(message) {
  if (showError == 1) {
    log(message.toString());
    print(message.toString());
  }
}