import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';

/// What the picker answers: a category, or none ("Sin categoría").
typedef CategoryChoice = ({TransactionCategory? category});

/// The expense categories, optional for Can I Afford It? (spec 005, RF-10).
/// Null when closed without choosing.
Future<CategoryChoice?> pickExpenseCategory(
  BuildContext context, {
  TransactionCategory? selected,
}) => showModalBottomSheet<CategoryChoice>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => FractionallySizedBox(
    heightFactor: 0.7,
    child: _CategoryPicker(selected: selected),
  ),
);

class _CategoryPicker extends ConsumerWidget {
  const _CategoryPicker({this.selected});

  final TransactionCategory? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(categoriesProvider);
    Widget tile(TransactionCategory? category) => ListTile(
      key: Key('afford_category_${category?.id ?? 'none'}'),
      leading: category == null
          ? const Icon(Icons.block_outlined)
          : Icon(
              categoryIcon(category.icon),
              color: categoryColor(context, category.color),
            ),
      title: Text(l10n.categoryOrNull(category?.name) ?? l10n.affordNoCategory),
      trailing: category?.id == selected?.id ? const Icon(Icons.check) : null,
      onTap: () => Navigator.of(context).pop((category: category)),
    );
    return switch (categories) {
      AsyncData(:final value) => ListView(
        children: [
          tile(null),
          for (final category in value)
            if (category.type == CategoryType.expense) tile(category),
        ],
      ),
      AsyncError(:final error) => Padding(
        padding: const EdgeInsets.all(16),
        child: RetryCard(
          message: accountErrorText(l10n, error),
          onRetry: () => ref.invalidate(categoriesProvider),
        ),
      ),
      _ => const LoadingBlock(),
    };
  }
}
