import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/features/auth/domain/usecases/get_session_status.dart';
import 'package:rushd_studio/features/auth/domain/usecases/sign_out.dart';

enum SessionStatus { unknown, signedIn, signedOut }

class SessionState extends Equatable {
  const SessionState._(this.status, {this.endedBecause});

  const SessionState.unknown() : this._(SessionStatus.unknown);
  const SessionState.signedIn() : this._(SessionStatus.signedIn);
  const SessionState.signedOut({ApiErrorCode? endedBecause})
    : this._(SessionStatus.signedOut, endedBecause: endedBecause);

  final SessionStatus status;

  /// Set when the server ended the session (expired, account disabled...):
  /// the app tells the user why.
  final ApiErrorCode? endedBecause;

  @override
  List<Object?> get props => [status, endedBecause];
}

/// Whether someone is signed in on this phone. App-wide: the router
/// redirects on every change.
@lazySingleton
class SessionCubit extends Cubit<SessionState> {
  SessionCubit(this._getStatus, this._signOut, ApiEvents events)
    : super(const SessionState.unknown()) {
    _events = events.stream.listen((event) {
      if (event case SessionEnded(:final reason)) {
        emit(SessionState.signedOut(endedBecause: reason));
      }
    });
  }

  final GetSessionStatus _getStatus;
  final SignOut _signOut;
  late final StreamSubscription<ApiEvent> _events;

  /// Reads the session kept from an earlier launch.
  Future<void> restore() async {
    final signedIn = await _getStatus();
    if (isClosed) return;
    emit(
      signedIn ? const SessionState.signedIn() : const SessionState.signedOut(),
    );
  }

  /// Called by the sign-in screens once the session is stored.
  void signedIn() => emit(const SessionState.signedIn());

  Future<void> signOut() async {
    await _signOut();
    if (!isClosed) emit(const SessionState.signedOut());
  }

  @override
  Future<void> close() async {
    await _events.cancel();
    return super.close();
  }
}
