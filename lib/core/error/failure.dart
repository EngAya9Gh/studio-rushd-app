import 'package:equatable/equatable.dart';

/// Every error the domain and presentation layers can see.
///
/// [message] is the server's own text when it sent one; otherwise the UI
/// shows a localized message for the failure type (see `failure_message.dart`).
sealed class Failure extends Equatable {
  const Failure({this.message, this.statusCode});

  final String? message;
  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

/// No connection, DNS failure or timeout.
final class NetworkFailure extends Failure {
  const NetworkFailure();
}

/// 401: the session is missing or expired.
final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure({super.message}) : super(statusCode: 401);
}

/// 422: the server rejected the input. [errors] maps a field to its messages.
final class ValidationFailure extends Failure {
  const ValidationFailure({super.message, this.errors = const {}})
    : super(statusCode: 422);

  final Map<String, List<String>> errors;

  @override
  List<Object?> get props => [...super.props, errors];
}

/// Any other non-2xx response.
final class ServerFailure extends Failure {
  const ServerFailure({super.message, super.statusCode});
}

/// The request was cancelled by the app (e.g. the user left the screen).
final class CancelledFailure extends Failure {
  const CancelledFailure();
}

final class UnknownFailure extends Failure {
  const UnknownFailure();
}
