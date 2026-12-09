import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/network/api_events.dart';
import 'package:rushd_studio/features/auth/domain/usecases/get_session_status.dart';
import 'package:rushd_studio/features/auth/domain/usecases/sign_out.dart';
import 'package:rushd_studio/features/auth/presentation/cubit/session_cubit.dart';

class _MockGetSessionStatus extends Mock implements GetSessionStatus {}

class _MockSignOut extends Mock implements SignOut {}

void main() {
  late _MockGetSessionStatus getStatus;
  late _MockSignOut signOut;
  late ApiEvents events;
  late SessionCubit cubit;

  setUp(() {
    getStatus = _MockGetSessionStatus();
    signOut = _MockSignOut();
    events = ApiEvents();
    cubit = SessionCubit(getStatus, signOut, events);
  });

  tearDown(() => cubit.close());

  test('restores a session kept from an earlier launch', () async {
    when(() => getStatus()).thenAnswer((_) async => true);
    await cubit.restore();
    expect(cubit.state, const SessionState.signedIn());
  });

  test(
    'signs out when the server ends the session, keeping the reason',
    () async {
      cubit.signedIn();

      events.add(const SessionEnded(ApiErrorCode.accountDisabled));
      await Future<void>.delayed(Duration.zero);

      expect(
        cubit.state,
        const SessionState.signedOut(
          endedBecause: ApiErrorCode.accountDisabled,
        ),
      );
    },
  );

  test('signOut ends the session on the server, then here', () async {
    when(() => signOut()).thenAnswer((_) async {});
    cubit.signedIn();

    await cubit.signOut();

    verify(() => signOut()).called(1);
    expect(cubit.state, const SessionState.signedOut());
  });
}
