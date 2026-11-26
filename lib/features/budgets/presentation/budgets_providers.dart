import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/budgets/data/budgets_repository.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// The budgets with the catalog that labels their amounts and the
/// categories that give them their icon and color.
@immutable
class BudgetsOverview {
  const BudgetsOverview({
    required this.catalog,
    required this.budgets,
    this.categories = const [],
  });

  final CurrencyCatalog catalog;
  final List<Budget> budgets;

  /// Empty when they could not be read: the budgets show without icons.
  final List<TransactionCategory> categories;

  /// One group per currency with budgets, the main one first. Never a
  /// total that adds currencies (RF-4).
  List<(String, List<Budget>)> get byCurrency {
    final codes = budgets.map((b) => b.currency).toSet();
    final ordered = [
      ...catalog.pickerOrder.map((c) => c.code).where(codes.contains),
      ...codes.where((c) => catalog.pickerOrder.every((p) => p.code != c)),
    ];
    return [
      for (final code in ordered)
        (code, budgets.where((b) => b.currency == code).toList()),
    ];
  }

  List<Budget> ofCurrency(String code) =>
      budgets.where((b) => b.currency == code).toList();

  Budget? byId(String id) => budgets.where((b) => b.id == id).firstOrNull;

  TransactionCategory? categoryOf(Budget budget) =>
      categories.where((c) => c.id == budget.categoryId).firstOrNull;

  /// The expense categories that have no budget yet in [currency] (one per
  /// category and currency).
  List<TransactionCategory> freeCategories(String currency) => [
    for (final category in categories)
      if (category.type == CategoryType.expense &&
          budgets.every(
            (b) => b.categoryId != category.id || b.currency != currency,
          ))
        category,
  ];
}

final FutureProvider<BudgetsOverview> budgetsOverviewProvider =
    FutureProvider.autoDispose<BudgetsOverview>((ref) async {
      final catalog = (await ref.watch(accountsOverviewProvider.future))
          .catalog;
      // Both at once; without categories the budgets still show.
      final categories = ref
          .watch(categoriesRepositoryProvider)
          .categories()
          .then<List<TransactionCategory>>(
            (found) => found,
            onError: (Object _) => const <TransactionCategory>[],
          );
      final budgets = await ref
          .watch(budgetsRepositoryProvider)
          .budgets(catalog);
      return BudgetsOverview(
        catalog: catalog,
        budgets: budgets,
        categories: await categories,
      );
    }, retry: (retryCount, error) => null);

/// The writes of the budgets screens. A budget does not change Safe to
/// Spend, so only the budgets are asked again (the Map card reads them).
class BudgetActions extends Notifier<void> {
  @override
  void build() {}

  BudgetsRepository get _repository => ref.read(budgetsRepositoryProvider);

  Future<void> create(BudgetDraft draft) => _then(_repository.create(draft));

  Future<void> edit(String id, Money amount) =>
      _then(_repository.update(id, amount));

  Future<void> delete(String id) => _then(_repository.delete(id));

  Future<void> _then(Future<void> write) async {
    await write;
    ref.invalidate(budgetsOverviewProvider);
  }
}

final NotifierProvider<BudgetActions, void> budgetActionsProvider =
    NotifierProvider<BudgetActions, void>(BudgetActions.new);
