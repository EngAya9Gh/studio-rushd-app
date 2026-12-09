import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/features/auth/domain/usecases/request_password_reset.dart';

class ForgotPasswordState extends Equatable {
  const ForgotPasswordState({this.status = SubmitStatus.idle, this.failure});

  final SubmitStatus status;
  final Failure? failure;

  @override
  List<Object?> get props => [status, failure];
}

@injectable
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._requestReset) : super(const ForgotPasswordState());

  final RequestPasswordReset _requestReset;

  Future<void> submit(String email) async {
    if (state.status.isSubmitting) return;
    emit(const ForgotPasswordState(status: SubmitStatus.submitting));

    final result = await _requestReset(email);
    if (isClosed) return;
    emit(
      result.fold(
        onErr: (failure) =>
            ForgotPasswordState(status: SubmitStatus.failure, failure: failure),
        onOk: (_) => const ForgotPasswordState(status: SubmitStatus.success),
      ),
    );
  }
}
