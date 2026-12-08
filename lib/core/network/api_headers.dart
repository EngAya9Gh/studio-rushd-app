import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

abstract final class ApiHeaders {
  static const client = 'X-Client';
  static const appVersion = 'X-App-Version';
  static const deviceName = 'X-Device-Name';
  static const idempotencyKey = 'Idempotency-Key';
}

/// One key per user action (a tap on "design", "buy"...). Create it when the
/// user acts, and reuse it only to retry that same action: the server then
/// answers the first result and never charges twice.
///
/// Needed on every POST, PUT, PATCH and DELETE that creates something or
/// costs credits.
extension type const IdempotencyKey(String value) {
  IdempotencyKey.generate() : this(const Uuid().v4());

  Options get options => Options(headers: {ApiHeaders.idempotencyKey: value});
}
