import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/core/bloc/submit_status.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/features/auth/domain/entities/registration.dart';
import 'package:rushd_studio/features/auth/domain/usecases/register_account.dart';

class SignUpState extends Equatable {
  const SignUpState({this.status = SubmitStatus.idle, this.failure});

  final SubmitStatus status;
  final Failure? failure;

  @override
  List<Object?> get props => [status, failure];
}

@injectable
class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit(this._register) : super(const SignUpState());

  final RegisterAccount _register;

  Future<void> submit(Registration registration) async {
    if (state.status.isSubmitting) return;
    emit(const SignUpState(status: SubmitStatus.submitting));

    final result = await _register(registration);
    if (isClosed) return;
    emit(
      result.fold(
        onErr: (failure) =>
            SignUpState(status: SubmitStatus.failure, failure: failure),
        onOk: (_) => const SignUpState(status: SubmitStatus.success),
      ),
    );
  }
}
