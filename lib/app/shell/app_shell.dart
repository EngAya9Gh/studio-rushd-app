import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/app/shell/rushd_tab_bar.dart';
import 'package:rushd_studio/core/di/injection.dart';
import 'package:rushd_studio/features/pricing/domain/usecases/get_prices.dart';

/// The signed-in frame: the current tab above the bottom bar. Each tab
/// keeps its own state and navigation history.
class AppShell extends StatefulWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  void initState() {
    super.initState();
    // The API asks for prices when the app opens: kept for the Create
    // screen and the tools, which then show them at once.
    unawaited(getIt<GetPrices>()());
  }

  @override
  Widget build(BuildContext context) {
    final shell = widget.navigationShell;
    return Scaffold(
      // The raised Create button sits over the bottom of the page.
      extendBody: true,
      body: shell,
      bottomNavigationBar: RushdTabBar(
        currentIndex: shell.currentIndex,
        // Tapping the open tab again goes back to its first screen.
        onSelect: (index) => shell.goBranch(
          index,
          initialLocation: index == shell.currentIndex,
        ),
        onCreate: () => context.push(AppRoutes.create),
      ),
    );
  }
}
