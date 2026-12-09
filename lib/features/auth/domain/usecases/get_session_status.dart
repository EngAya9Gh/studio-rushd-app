import 'package:injectable/injectable.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

/// Whether this phone holds a session from an earlier launch.
@injectable
class GetSessionStatus {
  const GetSessionStatus(this._repository);

  final AuthRepository _repository;

  Future<bool> call() => _repository.isSignedIn;
}
