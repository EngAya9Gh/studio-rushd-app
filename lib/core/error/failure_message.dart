import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

extension FailureMessage on Failure {
  /// The text to show the user, in the app's language.
  String localizedMessage(AppLocalizations l10n) => switch (this) {
    NetworkFailure() => l10n.errorNetwork,
    CancelledFailure() || UnknownFailure() => l10n.errorUnknown,
    final ApiFailure failure => _apiMessage(failure, l10n),
  };
}

String _apiMessage(ApiFailure failure, AppLocalizations l10n) =>
    switch (failure.code) {
      .authRequired ||
      .tokenExpired ||
      .tokenInvalid ||
      .sessionEnded ||
      .refreshInvalid ||
      .unauthorized => l10n.errorSessionEnded,
      .invalidCredentials => l10n.errorInvalidCredentials,
      .googleTokenInvalid || .appleTokenInvalid => l10n.errorSocialSignInFailed,
      .appleDisabled || .googleDisabled => l10n.errorSignInMethodUnavailable,
      .appleEmailMissing => l10n.errorAppleEmailMissing,
      .insufficientCredits => switch ((failure.needed, failure.balance)) {
        (final num needed, final num balance) => l10n.errorInsufficientCredits(
          _credits(needed),
          _credits(balance),
        ),
        _ => l10n.errorInsufficientCreditsGeneric,
      },
      .emailNotVerified => l10n.errorEmailNotVerified,
      .accountDisabled => l10n.errorAccountDisabled,
      .accountPendingDeletion => l10n.errorAccountPendingDeletion,
      .reauthenticationRequired => l10n.errorReauthenticationRequired,
      .purchaseOtherAccount => l10n.errorPurchaseOtherAccount,
      .purchaseInvalid => l10n.errorPurchaseInvalid,
      .storeDisabled => l10n.errorStoreDisabled,
      .forbidden => l10n.errorForbidden,
      .notFound => l10n.errorNotFound,
      .alreadyExists => l10n.errorAlreadyExists,
      .busy || .requestInProgress => l10n.errorBusy,
      .conflict => l10n.errorConflict,
      .tooLarge => l10n.errorTooLarge,
      .validationFailed => l10n.errorValidation,
      .upgradeRequired => l10n.errorUpgradeRequired,
      .rateLimited => l10n.errorRateLimited,
      .dailyLimit => l10n.errorDailyLimit,
      .limitReached => l10n.errorLimitReached,
      .badRequest => l10n.errorBadRequest,
      .upstreamError => l10n.errorUpstream,
      .serverError => switch (failure.ref) {
        final String ref => l10n.errorServerWithRef(ref),
        null => l10n.errorServer,
      },
      // Bugs on our side (wrong method, reused key, stale cursor).
      .methodNotAllowed ||
      .idempotencyKeyReused ||
      .badCursor => l10n.errorUnknown,
      // A code newer than this app: 5xx → retry text, 4xx → the server's text.
      .unknown => switch (failure.statusCode) {
        final int status when status >= 500 => l10n.errorServer,
        _ => failure.message ?? l10n.errorUnknown,
      },
    };

/// `30` not `30.0`, but keep `2.25`.
String _credits(num value) =>
    value == value.truncate() ? '${value.toInt()}' : '$value';
