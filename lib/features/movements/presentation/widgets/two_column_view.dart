import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/movements/domain/goal_movement.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_row.dart';

/// Single item representation for either the Ingresos or Egresos column.
class _ColumnEntry {
  const _ColumnEntry({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isIncome,
    this.icon,
    this.iconColor,
    this.onTap,
  });

  final String id;
  final String title;
  final String subtitle;
  final Money amount;
  final bool isIncome;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;
}

/// Displays movements in two columns: Ingresos (left) and Egresos (right).
/// Transfers appear in both columns (egreso origin, ingreso destination).
/// Goal contributions appear in both (egreso from account, ingreso to goal).
class TwoColumnMovementsView extends StatelessWidget {
  const TwoColumnMovementsView({
    required this.movements,
    required this.goalMovements,
    required this.lookup,
    required this.today,
    super.key,
  });

  final List<Movement> movements;
  final List<GoalMovement> goalMovements;
  final MovementLookup lookup;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;

    // Collect all unique days from both lists
    final daysSet = <DateTime>{};
    for (final m in movements) {
      daysSet.add(DateUtils.dateOnly(m.occurredOn));
    }
    for (final gm in goalMovements) {
      daysSet.add(DateUtils.dateOnly(gm.occurredOn));
    }
    final days = daysSet.toList()..sort((a, b) => b.compareTo(a));

    if (days.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Text(
          l10n.movementsEmpty,
          key: const Key('movements_empty_two_col'),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final day in days) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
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
          _DayTwoColumnCard(
            day: day,
            movements: movements
                .where((m) => DateUtils.dateOnly(m.occurredOn) == day)
                .toList(),
            goalMovements: goalMovements
                .where((gm) => DateUtils.dateOnly(gm.occurredOn) == day)
                .toList(),
            lookup: lookup,
          ),
        ],
      ],
    );
  }

  String _dayLabel(BuildContext context, DateTime day, DateTime today) {
    final l10n = AppLocalizations.of(context);
    final difference = today.difference(day).inDays;
    if (difference == 0) return l10n.movementsToday;
    if (difference == 1) return l10n.movementsYesterday;
    return MaterialLocalizations.of(context).formatMediumDate(day);
  }
}

class _DayTwoColumnCard extends StatelessWidget {
  const _DayTwoColumnCard({
    required this.day,
    required this.movements,
    required this.goalMovements,
    required this.lookup,
  });

  final DateTime day;
  final List<Movement> movements;
  final List<GoalMovement> goalMovements;
  final MovementLookup lookup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;

    final incomes = <_ColumnEntry>[];
    final expenses = <_ColumnEntry>[];

    // Process standard movements
    for (final m in movements) {
      final category = lookup.category(m.categoryId);
      final categoryName =
          l10n.categoryOrNull(category?.name) ?? l10n.movementsNoCategory;
      final color = category == null
          ? colors.mutedText
          : categoryColor(context, category.color);
      final icon = categoryIcon(category?.icon ?? '');

      if (m.kind == MovementKind.income) {
        incomes.add(
          _ColumnEntry(
            id: 'in_${m.id}',
            title: m.description.isNotEmpty ? m.description : categoryName,
            subtitle: lookup.accountName(m.accountId),
            amount: m.amount,
            isIncome: true,
            icon: icon,
            iconColor: color,
            onTap: () => context.push(AppRoutes.movement(m.id)),
          ),
        );
      } else if (m.kind == MovementKind.expense) {
        expenses.add(
          _ColumnEntry(
            id: 'ex_${m.id}',
            title: m.description.isNotEmpty ? m.description : categoryName,
            subtitle: lookup.accountName(m.accountId),
            amount: m.amount,
            isIncome: false,
            icon: icon,
            iconColor: color,
            onTap: () => context.push(AppRoutes.movement(m.id)),
          ),
        );
      } else if (m.kind == MovementKind.transfer) {
        // Appears in BOTH columns!
        // In Egresos: Outflow from origin account
        expenses.add(
          _ColumnEntry(
            id: 'tr_out_${m.id}',
            title: l10n.movementsTransfer,
            subtitle: '${lookup.accountName(m.accountId)} →',
            amount: m.amount,
            isIncome: false,
            icon: Icons.swap_horiz,
            iconColor: colors.mutedText,
          ),
        );
        // In Ingresos: Inflow to destination account
        incomes.add(
          _ColumnEntry(
            id: 'tr_in_${m.id}',
            title: l10n.movementsTransfer,
            subtitle: '→ ${lookup.accountName(m.transferAccountId)}',
            amount: m.amount,
            isIncome: true,
            icon: Icons.swap_horiz,
            iconColor: colors.mutedText,
          ),
        );
      }
    }

    // Process goal movements
    for (final gm in goalMovements) {
      final primaryColor = Theme.of(context).colorScheme.primary;
      if (gm.isContribution) {
        // Contribution: Outflow from account (Egreso) + Inflow to goal
        expenses.add(
          _ColumnEntry(
            id: 'goal_out_${gm.id}',
            title: l10n.movementsGoalContribution(gm.goalName),
            subtitle: lookup.accountName(gm.accountId),
            amount: gm.amount,
            isIncome: false,
            icon: Icons.savings_outlined,
            iconColor: primaryColor,
          ),
        );
        incomes.add(
          _ColumnEntry(
            id: 'goal_in_${gm.id}',
            title: gm.goalName,
            subtitle: l10n.movementsGoalContribution(gm.goalName),
            amount: gm.amount,
            isIncome: true,
            icon: Icons.savings_outlined,
            iconColor: primaryColor,
          ),
        );
      } else {
        // Withdrawal: Outflow from goal (Egreso) + Inflow to account (Ingreso)!
        expenses.add(
          _ColumnEntry(
            id: 'goal_out_${gm.id}',
            title: gm.goalName,
            subtitle: l10n.movementsGoalWithdrawal(gm.goalName),
            amount: gm.amount,
            isIncome: false,
            icon: Icons.savings_outlined,
            iconColor: primaryColor,
          ),
        );
        incomes.add(
          _ColumnEntry(
            id: 'goal_in_${gm.id}',
            title: l10n.movementsGoalWithdrawal(gm.goalName),
            subtitle: lookup.accountName(gm.accountId),
            amount: gm.amount,
            isIncome: true,
            icon: Icons.savings_outlined,
            iconColor: primaryColor,
          ),
        );
      }
    }

    return GlassCard(
      key: Key('two_column_day_${day.toIso8601String().substring(0, 10)}'),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column: Ingresos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ColumnHeader(
                  title: l10n.movementsIncomes,
                  color: colors.onSuccessContainer,
                  count: incomes.length,
                ),
                const SizedBox(height: 8),
                if (incomes.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      '—',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.mutedText, fontSize: 13),
                    ),
                  )
                else
                  for (final item in incomes)
                    _ItemCell(item: item, lookup: lookup),
              ],
            ),
          ),
          Container(
            width: 1,
            color: colors.cardBorder,
            margin: const EdgeInsets.symmetric(horizontal: 8),
          ),
          // Right Column: Egresos
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _ColumnHeader(
                  title: l10n.movementsExpenses,
                  color: colors.danger,
                  count: expenses.length,
                ),
                const SizedBox(height: 8),
                if (expenses.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      '—',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.mutedText, fontSize: 13),
                    ),
                  )
                else
                  for (final item in expenses)
                    _ItemCell(item: item, lookup: lookup),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ColumnHeader extends StatelessWidget {
  const _ColumnHeader({
    required this.title,
    required this.color,
    required this.count,
  });

  final String title;
  final Color color;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: color,
            ),
          ),
          if (count > 0) ...[
            const SizedBox(width: 4),
            Text(
              '($count)',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemCell extends StatelessWidget {
  const _ItemCell({required this.item, required this.lookup});

  final _ColumnEntry item;
  final MovementLookup lookup;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final color = item.isIncome ? colors.onSuccessContainer : colors.danger;

    return InkWell(
      key: Key('col_item_${item.id}'),
      borderRadius: BorderRadius.circular(10),
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 2),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                if (item.icon != null) ...[
                  Icon(
                    item.icon,
                    size: 14,
                    color: item.iconColor ?? colors.mutedText,
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            if (item.subtitle.isNotEmpty)
              Text(
                item.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 10, color: colors.mutedText),
              ),
            const SizedBox(height: 2),
            MoneyText(
              item.amount,
              symbol: lookup.label(item.amount.currency),
              prefix: item.isIncome ? '+' : '−',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
