import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';
import 'package:moneymap_app/features/money_flow/presentation/money_flow_providers.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_chart.dart';

/// The categories of Necesidades or Estilo de vida, from the largest, as
/// the mockup's grid of cells with each category's icon (RF-7). The
/// movements of deleted categories go together as "Sin categoría".
class MoneyFlowCategories extends ConsumerWidget {
  const MoneyFlowCategories({
    required this.group,
    required this.query,
    required this.label,
    super.key,
  });

  final MoneyFlowGroup group;
  final MoneyFlowKey query;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final key = (group, query);
    final color = moneyFlowColor(context, group);
    // The icons come from the catalog; a category it lacks keeps a tag.
    final catalog = {
      for (final c
          in ref.watch(categoriesProvider).value ??
              const <TransactionCategory>[])
        c.id: c,
    };
    return switch (ref.watch(moneyFlowCategoriesProvider(key))) {
      AsyncData(:final value) => GlassCard(
        key: const Key('money_flow_categories'),
        radius: 26,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    group == MoneyFlowGroup.needs
                        ? l10n.moneyFlowNeeds
                        : l10n.moneyFlowLifestyle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            if (value.isEmpty)
              Text(l10n.moneyFlowNoCategories)
            else
              LayoutBuilder(
                builder: (context, constraints) {
                  // Four per row as in the mockup; two when text is large.
                  final big = MediaQuery.textScalerOf(context).scale(1) > 1.3;
                  final perRow = big ? 2 : 4;
                  final width =
                      (constraints.maxWidth - 8 * (perRow - 1)) / perRow;
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final item in value)
                        SizedBox(
                          width: width,
                          child: _Cell(
                            name:
                                l10n.categoryOrNull(item.name) ??
                                l10n.movementsNoCategory,
                            icon: categoryIcon(
                              catalog[item.categoryId]?.icon ?? '',
                            ),
                            color: catalog[item.categoryId] == null
                                ? color
                                : categoryColor(
                                    context,
                                    catalog[item.categoryId]!.color,
                                  ),
                            amount: MoneyText(
                              item.amount,
                              symbol: label,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
          ],
        ),
      ),
      AsyncError(:final error) => RetryCard(
        message: accountErrorText(l10n, error),
        onRetry: () => ref.invalidate(moneyFlowCategoriesProvider(key)),
      ),
      _ => const LoadingBlock(),
    };
  }
}

/// The mockup's `.cell`: the icon, the amount and the name.
class _Cell extends StatelessWidget {
  const _Cell({
    required this.name,
    required this.icon,
    required this.color,
    required this.amount,
  });

  final String name;
  final IconData icon;
  final Color color;
  final Widget amount;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Container(
      constraints: const BoxConstraints(minHeight: 72),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      decoration: BoxDecoration(
        color: colors.fieldFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.cardBorder),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(height: 6),
          FittedBox(fit: BoxFit.scaleDown, child: amount),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: colors.mutedText,
            ),
          ),
        ],
      ),
    );
  }
}
