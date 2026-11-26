import 'dart:typed_data';

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/core/api/idempotency.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

/// The fixed incomes and expenses with what labels them: the catalog,
/// the accounts and the categories.
@immutable
class RecurringOverview {
  const RecurringOverview({
    required this.catalog,
    required this.accounts,
    required this.categories,
    required this.rules,
  });

  final CurrencyCatalog catalog;
  final List<Account> accounts;
  final List<TransactionCategory> categories;
  final List<RecurringRule> rules;

  /// The rules of [type], one group per currency, the main one first.
  /// Never a total that adds currencies.
  List<(String, List<RecurringRule>)> byCurrency(CategoryType type) {
    final ofType = rules.where((r) => r.type == type).toList();
    final codes = ofType.map((r) => r.currency).toSet();
    final ordered = [
      ...catalog.pickerOrder.map((c) => c.code).where(codes.contains),
      ...codes.where((c) => catalog.pickerOrder.every((p) => p.code != c)),
    ];
    return [
      for (final code in ordered)
        (code, ofType.where((r) => r.currency == code).toList()),
    ];
  }

  RecurringRule? byId(String id) => rules.where((r) => r.id == id).firstOrNull;

  Account? accountOf(String id) =>
      accounts.where((a) => a.id == id).firstOrNull;

  TransactionCategory? categoryOf(String id) =>
      categories.where((c) => c.id == id).firstOrNull;
}

final FutureProviderFamily<Uint8List, String> recurringReceiptProvider =
    FutureProvider.autoDispose.family<Uint8List, String>(
      (ref, id) => ref.read(recurringRepositoryProvider).receipt(id),
    );

final FutureProvider<RecurringOverview> recurringOverviewProvider =
    FutureProvider.autoDispose<RecurringOverview>((ref) async {
      final accounts = await ref.watch(accountsOverviewProvider.future);
      final categories = await ref.watch(categoriesProvider.future);
      return RecurringOverview(
        catalog: accounts.catalog,
        accounts: accounts.accounts,
        categories: categories,
        rules: await ref
            .watch(recurringRepositoryProvider)
            .rules(accounts.catalog),
      );
    }, retry: (retryCount, error) => null);

/// The writes of the fixed incomes and expenses. Each one asks the list
/// and the Map again: Safe to Spend counts the pending ones (spec 003,
/// RF-11), and a payment moves a balance.
class RecurringActions extends Notifier<void> {
  @override
  void build() {}

  RecurringRepository get _repository => ref.read(recurringRepositoryProvider);

  Future<void> create(RecurringDraft draft) => _then(_repository.create(draft));

  Future<void> edit(RecurringRule rule, RecurringDraft draft) =>
      _then(_repository.update(rule, draft));

  Future<void> delete(String id) => _then(_repository.delete(id));

  /// Pays it with [accountId], picked when paying (BUG-027).
  Future<void> pay(String id, {required String accountId}) => _then(
    _repository.pay(
      id,
      accountId: accountId,
      idempotencyKey: ref.read(idempotencyKeyProvider)(),
    ),
    balances: true,
  );

  /// Paid outside the app: moves to the next due date, no movement and no
  /// balance changes (spec 003, RF-22).
  Future<void> skip(String id) => _then(_repository.skip(id));

  Future<void> attachReceipt(String id, Uint8List photo) =>
      _then(_repository.attachReceipt(id, photo));

  Future<void> removeReceipt(String id) => _then(_repository.removeReceipt(id));

  Future<void> _then(Future<void> write, {bool balances = false}) async {
    await write;
    ref.invalidate(recurringOverviewProvider);
    if (balances) ref.invalidate(accountsOverviewProvider);
    refreshMap(ref);
  }
}

final NotifierProvider<RecurringActions, void> recurringActionsProvider =
    NotifierProvider<RecurringActions, void>(RecurringActions.new);
