import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Holds the four tabs of the bar (Map, Movimientos, Metas, Escenarios),
/// each with its own stack, so switching keeps where the user was. The
/// system back on another tab's first screen goes to the Map; only the
/// Map's leaves the app (MM-146).
class TabsShell extends StatelessWidget {
  const TabsShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: shell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) shell.goBranch(0);
      },
      child: shell,
    );
  }
}
