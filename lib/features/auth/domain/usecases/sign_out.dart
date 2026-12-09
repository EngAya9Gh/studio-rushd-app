import 'package:injectable/injectable.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

@injectable
class SignOut {
  const SignOut(this._repository);

  final AuthRepository _repository;

  Future<void> call() => _repository.signOut();
}
