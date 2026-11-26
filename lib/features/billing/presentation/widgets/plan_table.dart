import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';

/// The mockup's comparison: a column per plan with its price, a row per
/// limit, the chosen plan highlighted. The columns share the width and
/// the text wraps, so large text (200 %) grows the rows instead of cutting.
class PlanTable extends StatelessWidget {
  const PlanTable({
    required this.plans,
    required this.yearly,
    required this.currency,
    required this.symbolOf,
    required this.selected,
    required this.current,
    required this.onSelect,
    super.key,
  });

  final List<Plan> plans;
  final bool yearly;

  /// The currency of the prices shown (the main one).
  final String currency;
  final String Function(String code) symbolOf;
  final String selected;

  /// The code of the user's plan.
  final String current;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final rows = comparisonRows(plans);

    /// The amount and its unit ("Bs 29" and "al mes"), on two lines so the
    /// four plans fit side by side.
    (String, String) price(Plan plan) {
      final p = plan.priceIn(currency);
      if (p == null) return (l10n.plansFree, l10n.plansPerMonth);
      final useYear = yearly && p.yearly != null;
      final money = useYear ? p.yearly! : p.monthly;
      final text = MoneyFormat.withSymbol(
        money,
        symbolOf(money.currency),
        dropZeroDecimals: true,
      );
      return (text, useYear ? l10n.plansPerYear : l10n.plansPerMonth);
    }

    String cell(Plan plan, String key) {
      final f = plan.feature(key);
      if (f == null || !f.enabled) return l10n.plansNotIncluded;
      if (f.isSwitch) return l10n.plansIncluded;
      return f.limit?.toString() ?? l10n.plansUnlimited;
    }

    Widget header(Plan plan) {
      final on = plan.code == selected;
      return Semantics(
        button: true,
        selected: on,
        identifier: 'plan_${plan.code}',
        child: InkWell(
          key: Key('plan_${plan.code}'),
          borderRadius: BorderRadius.circular(16),
          onTap: () => onSelect(plan.code),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 8, 2, 10),
            child: Column(
              children: [
                // A long name shrinks instead of breaking mid-word.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    l10n.plan(plan.code, plan.name),
                    maxLines: 1,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: on ? scheme.primary : null,
                    ),
                  ),
                ),
                if (!plan.isFree) ...[
                  const SizedBox(height: 2),
                  Text(
                    price(plan).$1,
                    key: Key('plan_${plan.code}_price'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    price(plan).$2,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: colors.mutedText),
                  ),
                ],
                if (plan.code == current) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.plansCurrent,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: scheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    }

    BoxDecoration? highlight(Plan plan) => plan.code == selected
        ? BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          )
        : null;

    TableRow featureRow(
      String label,
      String Function(Plan plan) value,
      String key,
    ) => TableRow(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(6, 10, 4, 10),
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
        for (final plan in plans)
          TableCell(
            // The chosen column is one band, without gaps.
            verticalAlignment: TableCellVerticalAlignment.intrinsicHeight,
            child: Container(
              decoration: plan.code == selected
                  ? BoxDecoration(color: scheme.primary.withValues(alpha: 0.1))
                  : null,
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
              alignment: Alignment.center,
              child: Text(
                value(plan),
                key: Key('plan_${plan.code}_$key'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: Table(
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        columnWidths: const {0: FlexColumnWidth(1.7)},
        children: [
          TableRow(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 6, right: 8),
                child: Text(
                  l10n.plansFeature,
                  style: TextStyle(fontSize: 12, color: colors.mutedText),
                ),
              ),
              for (final plan in plans)
                TableCell(
                  verticalAlignment: TableCellVerticalAlignment.intrinsicHeight,
                  child: DecoratedBox(
                    decoration: highlight(plan) ?? const BoxDecoration(),
                    child: header(plan),
                  ),
                ),
            ],
          ),
          // BUG-042: cash has no limit in any plan (only cards do).
          featureRow(l10n.plansCash, (_) => l10n.plansUnlimited, 'cash'),
          for (final (key, description) in rows)
            featureRow(
              l10n.feature(key, description),
              (plan) => cell(plan, key),
              key,
            ),
        ],
      ),
    );
  }
}
