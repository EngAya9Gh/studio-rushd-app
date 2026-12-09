import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/usecase/usecase.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

@injectable
class RegisterAccount implements UseCase<void, Registration> {
  const RegisterAccount(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<void>> call(Registration params) => _repository.register(
    Registration(
      email: params.email.trim(),
      password: params.password,
      name: params.name.trim(),
      phone: params.phone.replaceAll(RegExp(r'[\s-]'), ''),
      company: params.company.trim(),
    ),
  );
}
