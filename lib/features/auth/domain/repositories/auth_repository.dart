import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/domain/entities/sign_in_result.dart';

abstract interface class AuthRepository {
  Future<bool> get isSignedIn;

  /// Signs in and stores the session.
  Future<Result<SignInResult>> signInWithEmail({
    required String email,
    required String password,
  });

  /// Creates the account and emails a verification link. The user signs in
  /// after opening it.
  Future<Result<void>> register(Registration registration);

  /// Always succeeds on the server, whether or not the account exists.
  Future<Result<void>> requestPasswordReset(String email);

  /// Ends this phone's session. The local session is cleared even when the
  /// server can't be reached.
  Future<void> signOut();
}
