import 'package:flutter/material.dart';
import 'package:rushd_studio/core/extensions/context_extensions.dart';
import 'package:rushd_studio/core/theme/app_colors.dart';

/// For screens and tools still being built, so no button is ever dead.
extension ComingSoon on BuildContext {
  void showComingSoon() => ScaffoldMessenger.of(this)
    ..clearSnackBars()
    ..showSnackBar(SnackBar(content: Text(l10n.comingSoon)));
}

/// A tab or screen still being built.
class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Center(
      child: Text(
        context.l10n.comingSoon,
        style: context.textTheme.bodyLarge?.copyWith(color: AppColors.inkMuted),
      ),
    ),
  );
}
