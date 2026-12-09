import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/core/session/session_manager.dart';
import 'package:rushd_studio/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:rushd_studio/features/auth/data/models/user_model.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/domain/entities/sign_in_result.dart';
import 'package:rushd_studio/features/auth/domain/repositories/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._session);

  final AuthRemoteDataSource _remote;
  final SessionManager _session;

  @override
  Future<bool> get isSignedIn => _session.isSignedIn;

  @override
  Future<Result<SignInResult>> signInWithEmail({
    required String email,
    required String password,
  }) => guard(() async {
    final answer = await _remote.signInWithEmail(
      email: email,
      password: password,
    );
    await _session.start(answer);
    return SignInResult(
      user: UserModel.fromJson(
        answer['user'] as Map<String, dynamic>,
      ).toEntity(),
      deletionCancelled: answer['deletion_cancelled'] == true,
    );
  });

  @override
  Future<Result<void>> register(Registration registration) =>
      guard(() => _remote.register(registration));

  @override
  Future<Result<void>> requestPasswordReset(String email) =>
      guard(() => _remote.forgotPassword(email));

  @override
  Future<void> signOut() async {
    // Best effort: the phone signs out even if the server can't be reached.
    await guard(
      () async =>
          _remote.logout(refreshToken: await _session.currentRefreshToken),
    );
    await _session.clear();
  }
}
