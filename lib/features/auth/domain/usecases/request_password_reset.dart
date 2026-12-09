import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/usecase/usecase.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

@injectable
class RequestPasswordReset implements UseCase<void, String> {
  const RequestPasswordReset(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<void>> call(String email) =>
      _repository.requestPasswordReset(email.trim());
}
