import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';

/// The outcome of a repository call: [Ok] with data or [Err] with a [Failure].
/// Repositories return it instead of throwing, so BLoCs never need try/catch.
sealed class Result<T> extends Equatable {
  const Result();

  R fold<R>({
    required R Function(Failure failure) onErr,
    required R Function(T data) onOk,
  }) => switch (this) {
    Ok(:final data) => onOk(data),
    Err(:final failure) => onErr(failure),
  };
}

final class Ok<T> extends Result<T> {
  const Ok(this.data);

  final T data;

  @override
  List<Object?> get props => [data];
}

final class Err<T> extends Result<T> {
  const Err(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// Runs [call] and turns any thrown error into an [Err].
/// Wrap every remote/local data source call in repositories with it.
Future<Result<T>> guard<T>(Future<T> Function() call) async {
  try {
    return Ok(await call());
  } on DioException catch (e) {
    return Err(e.toFailure());
  } on Object catch (e, stackTrace) {
    log('Unexpected error', error: e, stackTrace: stackTrace, name: 'guard');
    // Not `const Err(...)`: a const can't capture T, so it would be Err<Never>.
    // ignore: prefer_const_constructors
    return Err(const UnknownFailure());
  }
}
