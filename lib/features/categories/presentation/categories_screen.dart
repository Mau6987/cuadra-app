import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/categories/presentation/widgets/category_sheet.dart';

/// "Categorías" (mockup "Categorías"): expenses and incomes apart, the
/// expenses in Necesidades and Estilo de vida, each with its icon and
/// color (spec 007, RF-13, RF-14 and RF-16).
class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  CategoryType _type = CategoryType.expense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(categoriesProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.settingsCategories,
              backKey: const Key('categories_back'),
              action: GlassIconButton(
                key: const Key('categories_new'),
                icon: Icons.add,
                tooltip: l10n.categoriesNew,
                onPressed: () => showCategorySheet(context, type: _type),
              ),
            ),
            const SizedBox(height: 14),
            SegmentedChoice<CategoryType>(
              options: [
                SegmentOption(CategoryType.expense, l10n.categoriesExpenses),
                SegmentOption(CategoryType.income, l10n.categoriesIncomes),
              ],
              selected: _type,
              onChanged: (type) => setState(() => _type = type),
            ),
            const SizedBox(height: 14),
            ...switch (categories) {
              AsyncData(:final value) => _groups(l10n, value),
              AsyncError(:final error) => [
                RetryCard(
                  message: accountErrorText(l10n, error),
                  retryKey: const Key('categories_retry'),
                  onRetry: () => ref.invalidate(categoriesProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _groups(AppLocalizations l10n, List<TransactionCategory> all) {
    final shown = all.where((c) => c.type == _type).toList();
    final groups = _type == CategoryType.income
        ? [(l10n.categoriesIncomes, shown)]
        : [
            (
              l10n.mapFlowNeeds,
              shown.where((c) => c.moneyFlowGroup != 'lifestyle').toList(),
            ),
            (
              l10n.mapFlowLifestyle,
              shown.where((c) => c.moneyFlowGroup == 'lifestyle').toList(),
            ),
          ];
    return [
      for (final (title, items) in groups)
        if (items.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: context.moneyMapColors.mutedText,
                      ),
                    ),
                  ),
                  for (final category in items)
                    ListTile(
                      key: Key('category_${category.id}'),
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: categoryColor(
                          context,
                          category.color,
                        ).withValues(alpha: 0.16),
                        child: Icon(
                          categoryIcon(category.icon),
                          color: categoryColor(context, category.color),
                        ),
                      ),
                      title: Text(
                        l10n.category(category.name),
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => showCategorySheet(
                        context,
                        type: category.type,
                        category: category,
                      ),
                    ),
                ],
              ),
            ),
          ),
    ];
  }
}
