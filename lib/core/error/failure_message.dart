import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

extension FailureMessage on Failure {
  /// The text to show the user: the server's message, else a localized one.
  String localizedMessage(AppLocalizations l10n) =>
      message ??
      switch (this) {
        NetworkFailure() => l10n.errorNetwork,
        UnauthorizedFailure() => l10n.errorUnauthorized,
        ServerFailure() => l10n.errorServer,
        ValidationFailure() ||
        CancelledFailure() ||
        UnknownFailure() => l10n.errorUnknown,
      };
}
