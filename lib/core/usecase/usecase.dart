import 'package:equatable/equatable.dart';
import 'package:rushd_studio/core/error/result.dart';

/// One business action. Keep it small: a use case calls repositories and
/// applies rules; it never touches Flutter or Dio.
abstract interface class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

final class NoParams extends Equatable {
  const NoParams();

  @override
  List<Object?> get props => const [];
}
