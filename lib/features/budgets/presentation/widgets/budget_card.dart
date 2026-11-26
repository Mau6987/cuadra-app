import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// The words of a pace ("En ritmo", "Un poco rápido", "Muy rápido").
String budgetPaceLabel(AppLocalizations l10n, BudgetPace pace) =>
    switch (pace) {
      BudgetPace.onTrack => l10n.budgetsPaceOnTrack,
      BudgetPace.aBitFast => l10n.budgetsPaceABitFast,
      BudgetPace.tooFast => l10n.budgetsPaceTooFast,
    };

/// The color of a pace; an overspent budget is always the danger one.
Color budgetPaceColor(BuildContext context, Budget budget) {
  final colors = context.moneyMapColors;
  if (budget.isOverspent) return colors.danger;
  return switch (budget.pace) {
    BudgetPace.tooFast => colors.danger,
    BudgetPace.aBitFast => colors.warning,
    BudgetPace.onTrack || null => colors.success,
  };
}

/// The pace as a chip (mockup "Presupuestos"); nothing in the first days
/// of the month, when the API gives none (RF-7).
class BudgetPaceChip extends StatelessWidget {
  const BudgetPaceChip({required this.budget, super.key});

  final Budget budget;

  @override
  Widget build(BuildContext context) {
    final pace = budget.pace;
    if (pace == null && !budget.isOverspent) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final color = budgetPaceColor(context, budget);
    final text = budget.isOverspent
        ? l10n.budgetsOverspent
        : budgetPaceLabel(l10n, pace!);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: Color.lerp(
            color,
            Theme.of(context).colorScheme.onSurface,
            .45,
          ),
        ),
      ),
    );
  }
}

/// The bar of a budget with a mark at how much of the month went by.
class BudgetBar extends StatelessWidget {
  const BudgetBar({
    required this.share,
    required this.elapsed,
    required this.color,
    this.height = 9,
    super.key,
  });

  /// From 0 to 1.
  final double share;
  final double elapsed;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return SizedBox(
      height: height + 8,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: height,
                decoration: BoxDecoration(
                  color: colors.fieldFill,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
              Container(
                height: height,
                width: width * share,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
              Positioned(
                left: (width * elapsed - 1.5).clamp(0, width - 3),
                child: Container(
                  width: 3,
                  height: height + 8,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onSurface,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// The icon of a budget's category in its color, or a neutral one when the
/// categories could not be read.
class BudgetCategoryIcon extends StatelessWidget {
  const BudgetCategoryIcon({required this.category, this.size = 32, super.key});

  final TransactionCategory? category;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = category == null
        ? Theme.of(context).colorScheme.primary
        : categoryColor(context, category!.color);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.31),
      ),
      child: Icon(
        category == null ? Icons.speed : categoryIcon(category!.icon),
        size: size / 2,
        color: color,
      ),
    );
  }
}

/// One budget of the list (mockup "Presupuestos"): category, "spent /
/// limit", the bar with the month's mark, the pace and the projection.
class BudgetCard extends ConsumerWidget {
  const BudgetCard({
    required this.budget,
    required this.category,
    required this.label,
    super.key,
  });

  final Budget budget;
  final TransactionCategory? category;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final today = ref.watch(clockProvider)();
    return GlassCard(
      key: Key('budget_${budget.id}'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      onTap: () => context.push(AppRoutes.budget(budget.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              BudgetCategoryIcon(category: category),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.category(budget.categoryName),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Flexible(
                // Tight: the amount sits on the right even when it is short.
                fit: FlexFit.tight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MoneyText(
                        budget.spent,
                        symbol: label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(' / ', style: TextStyle(color: colors.mutedText)),
                      MoneyText(
                        budget.amount,
                        symbol: label,
                        style: TextStyle(fontSize: 12, color: colors.mutedText),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Semantics(
            label: l10n.mapBudgetSemantics(
              l10n.category(budget.categoryName),
              budget.percentUsed,
            ),
            excludeSemantics: true,
            child: BudgetBar(
              share: budget.usedShare,
              elapsed: budget.monthElapsed(today),
              color: budgetPaceColor(context, budget),
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              BudgetPaceChip(budget: budget),
              if (budget.pace != null)
                Text.rich(
                  TextSpan(
                    text: '${l10n.budgetsProjection} ',
                    children: [
                      WidgetSpan(
                        alignment: PlaceholderAlignment.baseline,
                        baseline: TextBaseline.alphabetic,
                        child: MoneyText(
                          budget.projected,
                          symbol: label,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: colors.mutedText,
                          ),
                        ),
                      ),
                    ],
                  ),
                  style: TextStyle(fontSize: 11, color: colors.mutedText),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
