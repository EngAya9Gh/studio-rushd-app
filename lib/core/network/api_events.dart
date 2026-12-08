import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';

/// App-wide reactions to API answers, whatever screen made the call.
sealed class ApiEvent extends Equatable {
  const ApiEvent();
}

/// Show sign-in. [reason] says why (e.g. account disabled).
final class SessionEnded extends ApiEvent {
  const SessionEnded(this.reason);

  final ApiErrorCode reason;

  @override
  List<Object?> get props => [reason];
}

/// 426: show the blocking "please update" screen.
final class UpgradeRequired extends ApiEvent {
  const UpgradeRequired({this.minVersion});

  final String? minVersion;

  @override
  List<Object?> get props => [minVersion];
}

@lazySingleton
class ApiEvents {
  final _controller = StreamController<ApiEvent>.broadcast();

  Stream<ApiEvent> get stream => _controller.stream;

  void add(ApiEvent event) => _controller.add(event);

  @disposeMethod
  Future<void> dispose() => _controller.close();
}
