import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/error/failure_message.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

void main() {
  final ar = lookupAppLocalizations(const Locale('ar'));

  test('shows the credits needed and the balance', () {
    const failure = ApiFailure(
      code: ApiErrorCode.insufficientCredits,
      needed: 30,
      balance: 12.5,
    );
    expect(
      failure.localizedMessage(ar),
      ar.errorInsufficientCredits('30', '12.5'),
    );
  });

  test('shows the reference of a server error', () {
    const failure = ApiFailure(code: ApiErrorCode.serverError, ref: 'a1b2c3d4');
    expect(failure.localizedMessage(ar), contains('a1b2c3d4'));
  });

  test('never shows the English message of a known code', () {
    const failure = ApiFailure(
      code: ApiErrorCode.invalidCredentials,
      message: 'invalid credentials',
    );
    expect(failure.localizedMessage(ar), ar.errorInvalidCredentials);
  });

  test('unknown codes: server text for 4xx, retry text for 5xx', () {
    const client = ApiFailure(
      code: ApiErrorCode.unknown,
      statusCode: 418,
      message: 'from server',
    );
    const server = ApiFailure(
      code: ApiErrorCode.unknown,
      statusCode: 503,
      message: 'from server',
    );

    expect(client.localizedMessage(ar), 'from server');
    expect(server.localizedMessage(ar), ar.errorServer);
  });
}
