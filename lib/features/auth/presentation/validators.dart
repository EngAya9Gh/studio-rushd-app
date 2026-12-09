import 'package:rushd_studio/l10n/gen/app_localizations.dart';

/// Checks the server would also make, so most mistakes show at once.
abstract final class AuthValidators {
  static final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final _phone = RegExp(r'^\+?\d{8,15}$');

  static String? email(String? value, AppLocalizations l10n) =>
      _email.hasMatch(value?.trim() ?? '') ? null : l10n.validationEmail;

  static String? password(String? value, AppLocalizations l10n) =>
      (value ?? '').isEmpty ? l10n.validationPasswordRequired : null;

  /// For a new password: the API needs at least 8 characters.
  static String? newPassword(String? value, AppLocalizations l10n) =>
      (value ?? '').length < 8 ? l10n.validationPasswordShort : null;

  static String? optionalPhone(String? value, AppLocalizations l10n) {
    final phone = (value ?? '').replaceAll(RegExp(r'[\s-]'), '');
    return phone.isEmpty || _phone.hasMatch(phone)
        ? null
        : l10n.validationPhone;
  }
}
