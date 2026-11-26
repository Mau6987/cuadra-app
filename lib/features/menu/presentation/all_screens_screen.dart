import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// One way into a screen of the app.
@immutable
class MenuEntry {
  const MenuEntry({
    required this.id,
    required this.icon,
    required this.label,
    required this.location,
    this.soon = false,
  });

  /// For the key of its row (`menu_<id>`).
  final String id;
  final IconData icon;
  final String label;
  final String location;

  /// Still "Disponible pronto": shown, marked, and it still opens.
  final bool soon;
}

/// A group of [MenuEntry] under its title.
typedef MenuSection = (String title, List<MenuEntry> entries);

/// Every screen of the app, grouped. A tab opens with `go` (it has its own
/// stack); the rest are pushed over the menu.
List<MenuSection> menuSections(AppLocalizations l10n) => [
  (
    l10n.menuSectionToday,
    [
      MenuEntry(
        id: 'map',
        icon: Icons.explore_outlined,
        label: l10n.navMap,
        location: AppRoutes.home,
      ),
      MenuEntry(
        id: 'safe_to_spend',
        icon: Icons.donut_large_outlined,
        label: l10n.safeToSpendTitle,
        location: AppRoutes.safeToSpend,
      ),
      MenuEntry(
        id: 'money_flow',
        icon: Icons.account_tree_outlined,
        label: l10n.moneyFlowTitle,
        location: AppRoutes.moneyFlow,
      ),
      MenuEntry(
        id: 'money_story',
        icon: Icons.auto_stories_outlined,
        label: l10n.menuMoneyStory,
        location: AppRoutes.moneyStory,
      ),
      MenuEntry(
        id: 'notices',
        icon: Icons.notifications_none,
        label: l10n.placeholderNoticesTitle,
        location: AppRoutes.notices,
      ),
    ],
  ),
  (
    l10n.menuSectionMoney,
    [
      MenuEntry(
        id: 'quick_add',
        icon: Icons.add_circle_outline,
        label: l10n.quickAddTitle,
        location: AppRoutes.quickAdd,
      ),
      MenuEntry(
        id: 'transfer',
        icon: Icons.swap_horiz,
        label: l10n.transferTitle,
        location: AppRoutes.transfer,
      ),
      MenuEntry(
        id: 'movements',
        icon: Icons.format_list_bulleted,
        label: l10n.navMovements,
        location: AppRoutes.movements,
      ),
      MenuEntry(
        id: 'accounts',
        icon: Icons.credit_card_outlined,
        label: l10n.accountsTitle,
        location: AppRoutes.accounts,
      ),
      MenuEntry(
        id: 'accounts_new',
        icon: Icons.add_card_outlined,
        label: l10n.menuNewAccount,
        location: AppRoutes.accountsNew,
      ),
      MenuEntry(
        id: 'income',
        icon: Icons.south_west,
        label: l10n.menuIncome,
        location: AppRoutes.recurringIncome,
      ),
      MenuEntry(
        id: 'fixed_expenses',
        icon: Icons.autorenew,
        label: l10n.menuFixedExpenses,
        location: AppRoutes.recurringExpenses,
      ),
    ],
  ),
  (
    l10n.menuSectionPlans,
    [
      MenuEntry(
        id: 'goals',
        icon: Icons.track_changes,
        label: l10n.navGoals,
        location: AppRoutes.goals,
      ),
      MenuEntry(
        id: 'goals_new',
        icon: Icons.flag_outlined,
        label: l10n.goalsNewTitle,
        location: AppRoutes.goalsNew,
      ),
      MenuEntry(
        id: 'scenarios',
        icon: Icons.tune_rounded,
        label: l10n.navScenarios,
        location: AppRoutes.scenarios,
      ),
      MenuEntry(
        id: 'budgets',
        icon: Icons.speed,
        label: l10n.budgetsTitle,
        location: AppRoutes.budgets,
      ),
    ],
  ),
  (
    l10n.menuSectionAccount,
    [
      MenuEntry(
        id: 'settings',
        icon: Icons.settings_outlined,
        label: l10n.placeholderSettingsTitle,
        location: AppRoutes.settings,
      ),
      MenuEntry(
        id: 'profile',
        icon: Icons.person_outline,
        label: l10n.settingsProfile,
        location: AppRoutes.settingsProfile,
      ),
      MenuEntry(
        id: 'personalization',
        icon: Icons.palette_outlined,
        label: l10n.settingsPersonalization,
        location: AppRoutes.settingsPersonalization,
      ),
      MenuEntry(
        id: 'categories',
        icon: Icons.sell_outlined,
        label: l10n.settingsCategories,
        location: AppRoutes.settingsCategories,
      ),
      MenuEntry(
        id: 'money_settings',
        icon: Icons.currency_exchange,
        label: l10n.moneySettingsTitle,
        location: AppRoutes.settingsMoney,
      ),
      MenuEntry(
        id: 'notification_settings',
        icon: Icons.notifications_active_outlined,
        label: l10n.noticesSettingsTitle,
        location: AppRoutes.settingsNotifications,
      ),
      MenuEntry(
        id: 'plans',
        icon: Icons.workspace_premium_outlined,
        label: l10n.placeholderPlansTitle,
        location: AppRoutes.settingsPlans,
      ),
    ],
  ),
];

/// The tabs of the bar: opening one from the menu goes to it, not over it.
const Set<String> _tabs = {
  AppRoutes.home,
  AppRoutes.movements,
  AppRoutes.goals,
  AppRoutes.scenarios,
};

/// "Todas las pantallas": every screen of the app in one list, opened from
/// the Map's header next to Ajustes, to move around without going back.
class AllScreensScreen extends StatelessWidget {
  const AllScreensScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.menuTitle,
              backKey: const Key('menu_back'),
            ),
            for (final (title, entries) in menuSections(l10n)) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(6, 20, 6, 8),
                child: Semantics(
                  header: true,
                  child: Text(
                    title.toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                      color: colors.mutedText,
                    ),
                  ),
                ),
              ),
              GlassCard(
                radius: 24,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                child: Column(
                  children: [
                    for (final entry in entries) _EntryRow(entry: entry),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _EntryRow extends StatelessWidget {
  const _EntryRow({required this.entry});

  final MenuEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: entry.soon ? l10n.menuSoonSemantics(entry.label) : null,
      button: true,
      excludeSemantics: entry.soon,
      child: ListTile(
        key: Key('menu_${entry.id}'),
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          entry.icon,
          color: entry.soon ? colors.mutedText : scheme.primary,
        ),
        title: Text(
          entry.label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: entry.soon ? colors.mutedText : null,
          ),
        ),
        trailing: entry.soon
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.fieldFill,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  l10n.menuSoon,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: colors.mutedText,
                  ),
                ),
              )
            : Icon(Icons.chevron_right, color: colors.mutedText),
        onTap: () => _tabs.contains(entry.location)
            ? context.go(entry.location)
            : context.push(entry.location),
      ),
    );
  }
}
