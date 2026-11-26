import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/movements/domain/financial_period.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_filters.dart';
import 'package:moneymap_app/features/quick_add/domain/category_order.dart';
import 'package:moneymap_app/features/quick_add/presentation/category_uses_provider.dart';

/// The mockup "Filtros": the days (this month, last month or a range), a
/// category and an account. Nothing is asked until "Ver movimientos".
Future<void> showMovementsFilters(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) =>
          const FractionallySizedBox(heightFactor: 0.85, child: _FilterSheet()),
    );

class _FilterSheet extends ConsumerStatefulWidget {
  const _FilterSheet();

  @override
  ConsumerState<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends ConsumerState<_FilterSheet> {
  /// "Más" open: every category, not just the four most used (MM-179).
  bool _allCategories = false;
  late MovementsQuery _query = ref.read(movementsQueryProvider);

  Future<void> _dates(MovementsDates dates) async {
    final today = movementsToday(ref);
    if (dates != MovementsDates.range) {
      final period = ref.read(currentPeriodProvider).value;
      setState(
        () => _query = _query.withDates(dates, today: today, period: period),
      );
      return;
    }
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(today.year - 5),
      lastDate: today,
      initialDateRange: _query.from == null || _query.to == null
          ? null
          : DateTimeRange(start: _query.from!, end: _query.to!),
    );
    if (picked == null) return;
    setState(
      () => _query = _query.withDates(
        MovementsDates.range,
        today: today,
        from: picked.start,
        to: picked.end,
      ),
    );
  }

  void _apply() {
    ref.read(movementsQueryProvider.notifier).apply(_query);
    Navigator.of(context).pop();
  }

  Widget _title(IconData icon, String text) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 10),
    child: Row(
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accounts = ref.watch(accountsOverviewProvider).value?.accounts ?? [];
    // With accounts in several currencies, two "Efectivo" are told apart
    // by their code (MM-157).
    final severalCurrencies =
        accounts.map((a) => a.currency).toSet().length > 1;
    final categories = byUse(
      ref.watch(categoriesProvider).value ?? const [],
      ref.watch(categoryUsesProvider).value ?? const {},
    );
    final shownCategories = visibleCategories(
      categories,
      _query.categoryId,
      expanded: _allCategories,
    );
    final hiddenCategories =
        categories.length -
        visibleCategories(
          categories,
          _query.categoryId,
          expanded: false,
        ).length;
    final period = ref.watch(currentPeriodProvider).value;
    final (thisPeriod, lastPeriod) = switch (period?.kind) {
      PeriodKind.weekly => (l10n.movementsThisWeek, l10n.movementsLastWeek),
      PeriodKind.semiMonthly => (
        l10n.movementsThisHalf,
        l10n.movementsLastHalf,
      ),
      _ => (l10n.movementsThisPeriod, l10n.movementsLastPeriod),
    };
    final dates = [
      (MovementsDates.all, l10n.movementsDatesAll),
      // A period that is a calendar month is already "Este mes".
      if (period != null && !period.isCalendarMonth) ...[
        (MovementsDates.thisPeriod, thisPeriod),
        (MovementsDates.lastPeriod, lastPeriod),
      ],
      (MovementsDates.thisMonth, l10n.movementsThisMonth),
      (MovementsDates.lastMonth, l10n.movementsLastMonth),
      (MovementsDates.range, l10n.movementsRange),
    ];
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.movementsFilters,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    TextButton(
                      key: const Key('filters_clear'),
                      onPressed: () => setState(
                        () => _query = MovementsQuery(search: _query.search),
                      ),
                      child: Text(
                        l10n.movementsClear,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                    ),
                  ],
                ),
                _title(Icons.calendar_today_outlined, l10n.movementsDates),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final (value, label) in dates)
                      MovementsPill(
                        key: Key('filters_dates_${value.name}'),
                        label:
                            value == MovementsDates.range &&
                                _query.dates == MovementsDates.range
                            ? movementsDatesLabel(context, l10n, _query)
                            : label,
                        icon: value == MovementsDates.range
                            ? Icons.date_range
                            : null,
                        selected: _query.dates == value,
                        onTap: () => _dates(value),
                      ),
                  ],
                ),
                _title(Icons.sell_outlined, l10n.movementsCategory),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    MovementsPill(
                      key: const Key('filters_category_all'),
                      label: l10n.movementsAllCategories,
                      selected: _query.categoryId == null,
                      onTap: () =>
                          setState(() => _query = _query.withCategory(null)),
                    ),
                    for (final category in shownCategories)
                      MovementsPill(
                        key: Key('filters_category_${category.id}'),
                        label: l10n.category(category.name),
                        selected: _query.categoryId == category.id,
                        onTap: () => setState(
                          () => _query = _query.withCategory(category.id),
                        ),
                      ),
                    if (_allCategories || hiddenCategories > 0)
                      MovementsPill(
                        key: const Key('filters_category_more'),
                        label: _allCategories
                            ? l10n.categoriesFewer
                            : l10n.categoriesMore(hiddenCategories),
                        icon: _allCategories
                            ? Icons.expand_less
                            : Icons.more_horiz,
                        selected: false,
                        onTap: () =>
                            setState(() => _allCategories = !_allCategories),
                      ),
                  ],
                ),
                if (accounts.length > 1) ...[
                  _title(Icons.credit_card, l10n.movementsAccount),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      MovementsPill(
                        key: const Key('filters_account_all'),
                        label: l10n.movementsAllAccounts,
                        selected: _query.accountId == null,
                        onTap: () =>
                            setState(() => _query = _query.withAccount(null)),
                      ),
                      for (final account in accounts)
                        MovementsPill(
                          key: Key('filters_account_${account.id}'),
                          label: severalCurrencies
                              ? '${account.name} · ${account.currency}'
                              : account.name,
                          selected: _query.accountId == account.id,
                          onTap: () => setState(
                            () => _query = _query.withAccount(account.id),
                          ),
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            child: PrimaryButton(
              label: l10n.movementsShow,
              buttonKey: const Key('filters_apply'),
              onPressed: _apply,
            ),
          ),
        ],
      ),
    );
  }
}
