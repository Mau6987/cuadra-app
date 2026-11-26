import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

enum MainTab { map, movements, agenda, goals, scenarios }

/// The mockup's floating bar ("10 · Map"): Map, Movimientos, the "+" to
/// register, Agenda and Metas. The ink pill marks the current tab.
class MainNavBar extends StatelessWidget {
  const MainNavBar({required this.current, super.key});

  final MainTab current;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Semantics(
        container: true,
        label: l10n.navMain,
        explicitChildNodes: true,
        // The mockup's `nav.g`: a 72 px pill of glass (56 px tabs + 8 + 8).
        child: GlassCard(
          radius: 36,
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _Tab(
                key: const Key('nav_map'),
                tab: MainTab.map,
                icon: Icons.explore_outlined,
                label: l10n.navMap,
                selected: current == MainTab.map,
                location: AppRoutes.home,
              ),
              _Tab(
                key: const Key('nav_movements'),
                tab: MainTab.movements,
                icon: Icons.format_list_bulleted,
                label: l10n.navMovements,
                selected: current == MainTab.movements,
                location: AppRoutes.movements,
              ),
              const _AddButton(),
              _Tab(
                key: const Key('nav_agenda'),
                tab: MainTab.agenda,
                icon: Icons.calendar_today_outlined,
                label: l10n.navAgenda,
                selected: current == MainTab.agenda,
                location: AppRoutes.agenda,
              ),
              _Tab(
                key: const Key('nav_goals'),
                tab: MainTab.goals,
                icon: Icons.track_changes,
                label: l10n.navGoals,
                selected: current == MainTab.goals,
                location: AppRoutes.goals,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.icon,
    required this.label,
    required this.tab,
    required this.selected,
    required this.location,
    super.key,
  });

  final IconData icon;
  final String label;
  final MainTab tab;
  final bool selected;
  final String location;

  /// Inside the tabs, switches branch: the same tab again goes back to its
  /// first screen. Elsewhere (a test, a placeholder) it navigates.
  void _open(BuildContext context) {
    final shell = StatefulNavigationShell.maybeOf(context);
    if (shell == null) {
      if (!selected) context.go(location);
      return;
    }
    shell.goBranch(tab.index, initialLocation: selected);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final foreground = selected ? colors.onSegmentSelected : colors.mutedText;
    // 66 px as in the mockup's `.tab`; narrower phones squeeze it.
    return Flexible(
      child: Semantics(
        button: true,
        selected: selected,
        label: label,
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: () => _open(context),
          child: Container(
            width: 66,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: selected ? colors.segmentSelected : null,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: foreground),
                const SizedBox(height: 3),
                // Large text shrinks to fit instead of breaking the bar.
                FittedBox(
                  child: Text(
                    label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: scheme.primary.withValues(alpha: 0.5),
              blurRadius: 22,
              spreadRadius: -10,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: IconButton.filled(
          key: const Key('nav_quick_add'),
          tooltip: AppLocalizations.of(context).navQuickAdd,
          style: IconButton.styleFrom(fixedSize: const Size.square(58)),
          iconSize: 26,
          onPressed: () => context.push(AppRoutes.quickAdd),
          icon: const Icon(Icons.add),
        ),
      ),
    );
  }
}
