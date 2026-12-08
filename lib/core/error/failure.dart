import 'package:equatable/equatable.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';

/// Every error the domain and presentation layers can see.
/// Show it with `failure.localizedMessage(context.l10n)`.
sealed class Failure extends Equatable {
  const Failure();
}

/// No connection, DNS failure or timeout.
final class NetworkFailure extends Failure {
  const NetworkFailure();

  @override
  List<Object?> get props => const [];
}

/// The request was cancelled by the app (e.g. the user left the screen).
final class CancelledFailure extends Failure {
  const CancelledFailure();

  @override
  List<Object?> get props => const [];
}

final class UnknownFailure extends Failure {
  const UnknownFailure();

  @override
  List<Object?> get props => const [];
}

/// The server answered with its error body:
/// `{"error": {"code": "...", "status": 402, "message": "...", ...}}`.
final class ApiFailure extends Failure {
  const ApiFailure({
    required this.code,
    this.rawCode,
    this.statusCode,
    this.message,
    this.fieldErrors = const {},
    this.needed,
    this.balance,
    this.retryAfter,
    this.minVersion,
    this.ref,
  });

  final ApiErrorCode code;

  /// The code exactly as sent; useful in logs when [code] is unknown.
  final String? rawCode;
  final int? statusCode;

  /// English, for logs. Shown to the user only for codes the app doesn't
  /// know yet, as the API reference asks.
  final String? message;

  /// `validation_failed`: field name → server message.
  final Map<String, String> fieldErrors;

  /// `insufficient_credits`: credits the action needs, and the balance.
  final num? needed;
  final num? balance;

  /// `rate_limited`, `request_in_progress`: when to try again.
  final Duration? retryAfter;

  /// `upgrade_required`: the oldest app version the server accepts.
  final String? minVersion;

  /// `server_error`: show it so support can find the log line.
  final String? ref;

  @override
  List<Object?> get props => [
    code,
    rawCode,
    statusCode,
    message,
    fieldErrors,
    needed,
    balance,
    retryAfter,
    minVersion,
    ref,
  ];
}
