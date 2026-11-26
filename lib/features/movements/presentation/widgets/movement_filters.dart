import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movements_filter_sheet.dart';

/// The days the history shows, as the mockup's pill: "Todo", "Oct" or
/// "1 oct – 15 oct".
String movementsDatesLabel(
  BuildContext context,
  AppLocalizations l10n,
  MovementsQuery query,
) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  String month(DateTime d) {
    final text = DateFormat('MMM', locale).format(d).replaceAll('.', '');
    return '${text[0].toUpperCase()}${text.substring(1)}';
  }

  final day = DateFormat('d MMM', locale);
  return switch (query.dates) {
    MovementsDates.all => l10n.movementsDatesAll,
    MovementsDates.thisMonth || MovementsDates.lastMonth => month(query.from!),
    MovementsDates.thisPeriod ||
    MovementsDates.lastPeriod ||
    MovementsDates.range =>
      '${day.format(query.from!).replaceAll('.', '')} – '
          '${day.format(query.to!).replaceAll('.', '')}',
  };
}

/// The pill at the top right of "Movimientos": the days shown; opens the
/// filters on "Fecha".
class MovementsDatesPill extends ConsumerWidget {
  const MovementsDatesPill({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final query = ref.watch(movementsQueryProvider);
    return GlassCard(
      key: const Key('movements_dates'),
      radius: 19,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      onTap: () => showMovementsFilters(context),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.calendar_today_outlined, size: 15),
          const SizedBox(width: 6),
          Text(
            movementsDatesLabel(context, l10n, query),
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// "Buscar" over the descriptions and the button of the filters, with
/// how many are on.
class MovementsSearchBar extends ConsumerStatefulWidget {
  const MovementsSearchBar({super.key});

  @override
  ConsumerState<MovementsSearchBar> createState() => _MovementsSearchBarState();
}

class _MovementsSearchBarState extends ConsumerState<MovementsSearchBar> {
  late final _controller = TextEditingController(
    text: ref.read(movementsQueryProvider).search,
  );
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  /// Asks the API once the user stops typing, not on every letter.
  void _changed(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      ref
          .read(movementsQueryProvider.notifier)
          .apply(ref.read(movementsQueryProvider).withSearch(text));
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final active = ref.watch(movementsQueryProvider).activeFilters;
    return Row(
      children: [
        Expanded(
          child: GlassCard(
            radius: 24,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.search, size: 18, color: colors.mutedText),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    key: const Key('movements_search'),
                    controller: _controller,
                    onChanged: _changed,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: l10n.movementsSearch,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Badge(
          isLabelVisible: active > 0,
          label: Text('$active'),
          child: GlassIconButton(
            key: const Key('movements_filters'),
            icon: Icons.tune,
            tooltip: l10n.movementsFilters,
            onPressed: () => showMovementsFilters(context),
          ),
        ),
      ],
    );
  }
}

/// "Todo · Gastos · Ingresos": a view of what is loaded.
class MovementsKindChips extends ConsumerWidget {
  const MovementsKindChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final goals = ref.watch(movementsGoalsFilterProvider);
    // "Metas" is its own list: on, no kind of the history is selected.
    final kind = goals ? null : ref.watch(movementsKindFilterProvider);
    final kindFilter = ref.read(movementsKindFilterProvider.notifier);
    final goalsFilter = ref.read(movementsGoalsFilterProvider.notifier);
    void select(MovementKind? value) {
      goalsFilter.hide();
      kindFilter.select(value);
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        MovementsPill(
          key: const Key('movements_kind_all'),
          label: l10n.movementsAll,
          selected: !goals && kind == null,
          onTap: () => select(null),
        ),
        MovementsPill(
          key: const Key('movements_kind_expense'),
          label: l10n.movementsExpenses,
          icon: Icons.north_east,
          selected: kind == MovementKind.expense,
          onTap: () => select(MovementKind.expense),
        ),
        MovementsPill(
          key: const Key('movements_kind_income'),
          label: l10n.movementsIncomes,
          icon: Icons.south_west,
          selected: kind == MovementKind.income,
          onTap: () => select(MovementKind.income),
        ),
        // REQ-056: only the transfers between accounts.
        MovementsPill(
          key: const Key('movements_kind_transfer'),
          label: l10n.movementsTransfers,
          icon: Icons.swap_horiz,
          selected: kind == MovementKind.transfer,
          onTap: () => select(MovementKind.transfer),
        ),
        // REQ-056: the goals' contributions and withdrawals.
        MovementsPill(
          key: const Key('movements_kind_goals'),
          label: l10n.movementsGoals,
          icon: Icons.savings_outlined,
          selected: goals,
          onTap: () {
            kindFilter.select(null);
            goalsFilter.show();
          },
        ),
      ],
    );
  }
}

/// The mockup's `.chip`: ink when selected, glass when not.
class MovementsPill extends StatelessWidget {
  const MovementsPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final foreground = selected ? colors.onSegmentSelected : null;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? colors.segmentSelected : colors.cardFill,
        shape: StadiumBorder(side: BorderSide(color: colors.cardBorder)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 14, color: foreground),
                  const SizedBox(width: 6),
                ],
                // At 200 % text a long label wraps instead of overflowing.
                Flexible(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 13,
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

/// Today, for the date presets of the filters.
DateTime movementsToday(WidgetRef ref) =>
    DateUtils.dateOnly(ref.read(clockProvider)());
