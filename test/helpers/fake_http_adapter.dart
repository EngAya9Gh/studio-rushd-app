import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

class StubResponse {
  const StubResponse(this.status, [this.body, this.headers = const {}]);

  /// An API error body, as the server sends it.
  StubResponse.error(
    this.status,
    String code, [
    Map<String, Object?> extra = const {},
  ]) : body = {
         'detail': code,
         'error': {'code': code, 'status': status, 'message': code, ...extra},
       },
       headers = const {};

  final int status;
  final Object? body;
  final Map<String, List<String>> headers;
}

/// Answers Dio requests from [handler] and records them, so tests never hit
/// the network.
class FakeHttpAdapter implements HttpClientAdapter {
  FakeHttpAdapter(this.handler);

  final FutureOr<StubResponse> Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  /// Headers as they were when each request was sent. A retried request
  /// reuses its [RequestOptions], so read headers from here, not [requests].
  final List<Map<String, dynamic>> sentHeaders = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    sentHeaders.add(Map.of(options.headers));
    final stub = await handler(options);
    return ResponseBody.fromString(
      jsonEncode(stub.body),
      stub.status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        ...stub.headers,
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
