import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/features/auth/domain/entities/sign_in_result.dart';
import 'package:rushd_studio/features/auth/domain/usecases/sign_in_with_email.dart';

class SignInState extends Equatable {
  const SignInState({
    this.status = SubmitStatus.idle,
    this.failure,
    this.result,
  });

  final SubmitStatus status;
  final Failure? failure;
  final SignInResult? result;

  @override
  List<Object?> get props => [status, failure, result];
}

@injectable
class SignInCubit extends Cubit<SignInState> {
  SignInCubit(this._signIn) : super(const SignInState());

  final SignInWithEmail _signIn;

  Future<void> submit({required String email, required String password}) async {
    if (state.status.isSubmitting) return;
    emit(const SignInState(status: SubmitStatus.submitting));

    final result = await _signIn(
      EmailCredentials(email: email, password: password),
    );
    if (isClosed) return;
    emit(
      result.fold(
        onErr: (failure) =>
            SignInState(status: SubmitStatus.failure, failure: failure),
        onOk: (signIn) =>
            SignInState(status: SubmitStatus.success, result: signIn),
      ),
    );
  }
}
