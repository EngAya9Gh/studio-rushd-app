import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/usecase/usecase.dart';
import 'package:rushd_studio/features/auth/domain/entities/sign_in_result.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

@injectable
class SignInWithEmail implements UseCase<SignInResult, EmailCredentials> {
  const SignInWithEmail(this._repository);

  final AuthRepository _repository;

  @override
  Future<Result<SignInResult>> call(EmailCredentials params) =>
      _repository.signInWithEmail(
        email: params.email.trim(),
        password: params.password,
      );
}

class EmailCredentials extends Equatable {
  const EmailCredentials({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}
