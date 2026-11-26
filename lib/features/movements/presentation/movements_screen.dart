import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/main_nav_bar.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/movements/domain/goal_movement.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_filters.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_row.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/two_column_view.dart';
import 'package:moneymap_app/features/voice/presentation/voice_fab.dart';

/// Whether the movements history is shown in two columns (Ingresos / Egresos).
class MovementsTwoColumnNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() => state = !state;
}

final movementsTwoColumnProvider =
    NotifierProvider<MovementsTwoColumnNotifier, bool>(
      MovementsTwoColumnNotifier.new,
    );

/// The "Movimientos" tab (mockup "Movimientos"): the days shown, a search,
/// the filters and "Todo · Gastos · Ingresos", and the history by day in
/// one pane of glass, the newest first.
class MovementsScreen extends ConsumerWidget {
  const MovementsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final list = ref.watch(movementsControllerProvider);
    final overview = ref.watch(accountsOverviewProvider).value;
    final categories = ref.watch(categoriesProvider).value ?? const [];
    final kind = ref.watch(movementsKindFilterProvider);
    final goals = ref.watch(movementsGoalsFilterProvider);
    final accountId = ref.watch(movementsQueryProvider).accountId;
    final twoColumn = ref.watch(movementsTwoColumnProvider);
    final goalMovements = twoColumn
        ? (ref.watch(goalMovementsControllerProvider).value?.items ?? const [])
        : const <GoalMovement>[];
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () => goals
              ? ref.refresh(goalMovementsControllerProvider.future)
              : ref.refresh(movementsControllerProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            children: [
              ScreenHeader(
                title: l10n.navMovements,
                showBack: false,
                action: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GlassIconButton(
                      key: const Key('movements_view_toggle'),
                      icon: twoColumn
                          ? Icons.view_agenda_outlined
                          : Icons.view_column_outlined,
                      tooltip: twoColumn ? 'Ver lista' : 'Ver dos columnas',
                      onPressed: () => ref
                          .read(movementsTwoColumnProvider.notifier)
                          .toggle(),
                    ),
                    const SizedBox(width: 6),
                    const MovementsDatesPill(),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const MovementsSearchBar(),
              const SizedBox(height: 12),
              const MovementsKindChips(),
              const SizedBox(height: 12),
              if (goals && overview != null)
                ..._goals(
                  context,
                  ref,
                  MovementLookup(overview, categories, accountId),
                )
              else if (goals)
                const LoadingBlock()
              else
                ...switch (list) {
                  AsyncData(:final value) when overview != null =>
                    twoColumn
                        ? [
                            TwoColumnMovementsView(
                              movements: value.items
                                  .where((m) => kind == null || m.kind == kind)
                                  .toList(),
                              goalMovements: goalMovements,
                              lookup: MovementLookup(
                                overview,
                                categories,
                                accountId,
                              ),
                              today: DateUtils.dateOnly(
                                ref.watch(clockProvider)(),
                              ),
                            ),
                            if (value.hasMore) ...[
                              const SizedBox(height: 12),
                              SecondaryButton(
                                label: value.loadingMore
                                    ? l10n.movementsLoading
                                    : l10n.movementsMore,
                                buttonKey: const Key('movements_more'),
                                onPressed: value.loadingMore
                                    ? null
                                    : ref
                                          .read(
                                            movementsControllerProvider
                                                .notifier,
                                          )
                                          .loadMore,
                              ),
                            ],
                          ]
                        : _days(
                            context,
                            ref,
                            value,
                            value.items
                                .where((m) => kind == null || m.kind == kind)
                                .toList(),
                            MovementLookup(overview, categories, accountId),
                          ),
                  AsyncError(:final error) => [
                    RetryCard(
                      message: accountErrorText(l10n, error),
                      retryKey: const Key('movements_retry'),
                      onRetry: () =>
                          ref.invalidate(movementsControllerProvider),
                    ),
                  ],
                  _ => const [LoadingBlock()],
                },
            ],
          ),
        ),
      ),
      extendBody: true,
      bottomNavigationBar: const MainNavBar(current: MainTab.movements),
      floatingActionButton: const VoiceFab(),
    );
  }

  List<Widget> _days(
    BuildContext context,
    WidgetRef ref,
    MovementsList list,
    List<Movement> shown,
    MovementLookup lookup,
  ) {
    final l10n = AppLocalizations.of(context);
    final today = DateUtils.dateOnly(ref.watch(clockProvider)());
    final days = <DateTime, List<Movement>>{};
    for (final movement in shown) {
      days.putIfAbsent(movement.occurredOn, () => []).add(movement);
    }
    final colors = context.moneyMapColors;
    return [
      if (shown.isEmpty)
        Padding(
          padding: const EdgeInsets.all(32),
          child: Text(
            list.items.isEmpty ? l10n.movementsEmpty : l10n.movementsNoMatch,
            key: const Key('movements_empty'),
            textAlign: TextAlign.center,
          ),
        )
      else
        // The mockup's one pane: the days as headers, the movements as rows.
        GlassCard(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final MapEntry(key: day, value: movements)
                  in days.entries) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
                  child: Semantics(
                    header: true,
                    child: Text(
                      _dayLabel(context, day, today).toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.9,
                        color: colors.mutedText,
                      ),
                    ),
                  ),
                ),
                for (final movement in movements)
                  MovementRow(movement: movement, lookup: lookup),
              ],
            ],
          ),
        ),
      if (list.hasMore) ...[
        const SizedBox(height: 12),
        if (list.loadMoreError != null)
          Text(
            accountErrorText(l10n, ApiException(list.loadMoreError!)),
            textAlign: TextAlign.center,
          ),
        SecondaryButton(
          label: list.loadingMore ? l10n.movementsLoading : l10n.movementsMore,
          buttonKey: const Key('movements_more'),
          onPressed: list.loadingMore
              ? null
              : ref.read(movementsControllerProvider.notifier).loadMore,
        ),
      ],
    ];
  }

  /// REQ-056: the goals' contributions and withdrawals, by day like the
  /// history, with "Ver más" for the next page.
  List<Widget> _goals(
    BuildContext context,
    WidgetRef ref,
    MovementLookup lookup,
  ) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final today = DateUtils.dateOnly(ref.watch(clockProvider)());
    return switch (ref.watch(goalMovementsControllerProvider)) {
      AsyncData(:final value) => [
        if (value.items.isEmpty)
          Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              l10n.movementsGoalsEmpty,
              key: const Key('movements_goals_empty'),
              textAlign: TextAlign.center,
            ),
          )
        else
          GlassCard(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final MapEntry(key: day, value: movements) in _byDay(
                  value.items,
                ).entries) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 10, 4, 4),
                    child: Semantics(
                      header: true,
                      child: Text(
                        _dayLabel(context, day, today).toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.9,
                          color: colors.mutedText,
                        ),
                      ),
                    ),
                  ),
                  for (final movement in movements)
                    GoalMovementRow(movement: movement, lookup: lookup),
                ],
              ],
            ),
          ),
        if (value.hasMore) ...[
          const SizedBox(height: 12),
          if (value.loadMoreError != null)
            Text(
              accountErrorText(l10n, ApiException(value.loadMoreError!)),
              textAlign: TextAlign.center,
            ),
          SecondaryButton(
            label: value.loadingMore
                ? l10n.movementsLoading
                : l10n.movementsMore,
            buttonKey: const Key('movements_goals_more'),
            onPressed: value.loadingMore
                ? null
                : ref.read(goalMovementsControllerProvider.notifier).loadMore,
          ),
        ],
      ],
      AsyncError(:final error) => [
        RetryCard(
          message: accountErrorText(l10n, error),
          retryKey: const Key('movements_goals_retry'),
          onRetry: () => ref.invalidate(goalMovementsControllerProvider),
        ),
      ],
      _ => const [LoadingBlock()],
    };
  }

  Map<DateTime, List<GoalMovement>> _byDay(List<GoalMovement> items) {
    final days = <DateTime, List<GoalMovement>>{};
    for (final movement in items) {
      days.putIfAbsent(movement.occurredOn, () => []).add(movement);
    }
    return days;
  }

  String _dayLabel(BuildContext context, DateTime day, DateTime today) {
    final l10n = AppLocalizations.of(context);
    final difference = today.difference(day).inDays;
    if (difference == 0) return l10n.movementsToday;
    if (difference == 1) return l10n.movementsYesterday;
    return MaterialLocalizations.of(context).formatMediumDate(day);
  }
}
