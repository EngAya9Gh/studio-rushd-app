/// `error.code` values from the API reference. Act on these, never on the
/// error's `message`, which is English text meant for logs.
enum ApiErrorCode {
  authRequired('auth_required'),
  tokenExpired('token_expired'),
  tokenInvalid('token_invalid'),
  sessionEnded('session_ended'),
  refreshInvalid('refresh_invalid'),
  invalidCredentials('invalid_credentials'),
  googleTokenInvalid('google_token_invalid'),
  appleTokenInvalid('apple_token_invalid'),
  unauthorized('unauthorized'),
  insufficientCredits('insufficient_credits'),
  emailNotVerified('email_not_verified'),
  accountDisabled('account_disabled'),
  accountPendingDeletion('account_pending_deletion'),
  reauthenticationRequired('reauthentication_required'),
  purchaseOtherAccount('purchase_other_account'),
  forbidden('forbidden'),
  notFound('not_found'),
  methodNotAllowed('method_not_allowed'),
  alreadyExists('already_exists'),
  busy('busy'),
  requestInProgress('request_in_progress'),
  conflict('conflict'),
  tooLarge('too_large'),
  validationFailed('validation_failed'),
  idempotencyKeyReused('idempotency_key_reused'),
  upgradeRequired('upgrade_required'),
  rateLimited('rate_limited'),
  dailyLimit('daily_limit'),
  limitReached('limit_reached'),
  badRequest('bad_request'),
  badCursor('bad_cursor'),
  appleDisabled('apple_disabled'),
  googleDisabled('google_disabled'),
  appleEmailMissing('apple_email_missing'),
  purchaseInvalid('purchase_invalid'),
  storeDisabled('store_disabled'),
  upstreamError('upstream_error'),
  serverError('server_error'),

  /// A code this app version doesn't know yet: handle it by HTTP status.
  unknown('')
  ;

  const ApiErrorCode(this.wire);

  /// The value as the server sends it.
  final String wire;

  static final Map<String, ApiErrorCode> _byWire = {
    for (final code in values) code.wire: code,
  };

  static ApiErrorCode fromWire(String? wire) => _byWire[wire] ?? unknown;

  /// After these the stored tokens are useless: clear them and show sign-in.
  bool get endsSession => switch (this) {
    authRequired ||
    tokenInvalid ||
    sessionEnded ||
    refreshInvalid ||
    unauthorized ||
    accountDisabled ||
    accountPendingDeletion => true,
    _ => false,
  };
}
