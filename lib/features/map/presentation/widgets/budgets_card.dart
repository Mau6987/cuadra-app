import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_providers.dart';
import 'package:moneymap_app/features/budgets/presentation/widgets/budget_card.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/widgets/map_section_card.dart';

/// "Presupuestos" of the mockup "10 · Map": how much of each budget of
/// [currency] is used, with a mark at how much of the month went by
/// (backend spec 009). Without budgets in that currency it invites to
/// create the first: it is the way into the budgets. Hidden while it loads
/// or if it fails: the Map does not depend on it.
class BudgetsCard extends ConsumerWidget {
  const BudgetsCard({required this.currency, super.key});

  final MapCurrency currency;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(budgetsOverviewProvider).value;
    final budgets = overview?.ofCurrency(currency.code) ?? const [];
    if (overview == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    if (budgets.isEmpty) {
      return MapSectionCard(
        key: const Key('map_budgets_empty'),
        icon: Icons.speed,
        title: l10n.mapBudgetsTitle,
        onTap: () => context.push(AppRoutes.budgetsNew),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(l10n.mapBudgetsEmpty),
        ),
      );
    }
    final today = ref.watch(clockProvider)();
    return MapSectionCard(
      key: const Key('map_budgets'),
      icon: Icons.speed,
      title: l10n.mapBudgetsTitle,
      onTap: () => context.push(AppRoutes.budgets),
      child: Column(
        children: [
          for (final (i, budget) in budgets.indexed) ...[
            if (i > 0) const SizedBox(height: 12),
            _BudgetRow(
              budget: budget,
              category: overview.categoryOf(budget),
              elapsed: budget.monthElapsed(today),
            ),
          ],
        ],
      ),
    );
  }
}

class _BudgetRow extends StatelessWidget {
  const _BudgetRow({
    required this.budget,
    required this.category,
    required this.elapsed,
  });

  final Budget budget;
  final TransactionCategory? category;
  final double elapsed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: l10n.mapBudgetSemantics(
        l10n.category(budget.categoryName),
        budget.percentUsed,
      ),
      excludeSemantics: true,
      child: Row(
        children: [
          BudgetCategoryIcon(category: category),
          const SizedBox(width: 12),
          Expanded(
            child: BudgetBar(
              share: budget.usedShare,
              elapsed: elapsed,
              // The category's color, as the mockup's Map draws it.
              color: category == null
                  ? budgetPaceColor(context, budget)
                  : categoryColor(context, category!.color),
              height: 10,
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 44,
            child: FittedBox(
              alignment: Alignment.centerRight,
              fit: BoxFit.scaleDown,
              child: Text(
                l10n.mapPercent(budget.percentUsed),
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
