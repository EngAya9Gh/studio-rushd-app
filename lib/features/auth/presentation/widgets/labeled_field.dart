import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';
import 'package:rushd_studio/core/theme/app_dimens.dart';

/// A text field with its label above it, as in the designs' forms.
class LabeledField extends StatelessWidget {
  const LabeledField({
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction = TextInputAction.next,
    this.autofillHints,
    this.optional = false,
    this.obscureText = false,
    this.suffix,
    this.onSubmitted,
    this.textDirection,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final Iterable<String>? autofillHints;
  final bool optional;
  final bool obscureText;
  final Widget? suffix;
  final ValueChanged<String>? onSubmitted;

  /// Emails, passwords and phone numbers read left to right even in Arabic.
  final TextDirection? textDirection;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text.rich(
            TextSpan(
              text: label,
              children: [
                if (optional)
                  TextSpan(
                    text: ' ${context.l10n.optional}',
                    style: const TextStyle(
                      color: AppColors.inkMuted,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ),
            style: context.textTheme.labelMedium?.copyWith(fontSize: 13),
          ),
          const SizedBox(height: AppSpacing.xs),
          TextFormField(
            controller: controller,
            validator: validator,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            autofillHints: autofillHints,
            obscureText: obscureText,
            autocorrect: !obscureText,
            enableSuggestions: !obscureText,
            textDirection: textDirection,
            onFieldSubmitted: onSubmitted,
            decoration: InputDecoration(suffixIcon: suffix),
          ),
        ],
      ),
    );
  }
}

/// A password field with a show/hide button.
class PasswordField extends StatefulWidget {
  const PasswordField({
    required this.label,
    required this.controller,
    required this.validator,
    this.isNew = false,
    this.onSubmitted,
    super.key,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;

  /// A new password (sign-up) rather than the current one.
  final bool isNew;
  final ValueChanged<String>? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return LabeledField(
      label: widget.label,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: _hidden,
      textDirection: TextDirection.ltr,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.onSubmitted == null
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: widget.onSubmitted,
      autofillHints: [
        if (widget.isNew) AutofillHints.newPassword else AutofillHints.password,
      ],
      suffix: IconButton(
        onPressed: () => setState(() => _hidden = !_hidden),
        tooltip: _hidden ? l10n.showPassword : l10n.hidePassword,
        icon: Icon(
          _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          color: AppColors.inkMuted,
        ),
      ),
    );
  }
}
