import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rushd_studio/app/router/app_routes.dart';
import 'package:rushd_studio/app/shell/rushd_tab_bar.dart';

/// The signed-in frame: the current tab above the bottom bar. Each tab
/// keeps its own state and navigation history.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The raised Create button sits over the bottom of the page.
      extendBody: true,
      body: navigationShell,
      bottomNavigationBar: RushdTabBar(
        currentIndex: navigationShell.currentIndex,
        // Tapping the open tab again goes back to its first screen.
        onSelect: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        onCreate: () => context.push(AppRoutes.create),
      ),
    );
  }
}
