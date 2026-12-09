import 'package:equatable/equatable.dart';
import 'package:rushd_studio/features/auth/domain/entities/user.dart';

class SignInResult extends Equatable {
  const SignInResult({required this.user, this.deletionCancelled = false});

  final User user;

  /// The account had asked to be deleted; signing in kept it. Tell the user.
  final bool deletionCancelled;

  @override
  List<Object?> get props => [user, deletionCancelled];
}
