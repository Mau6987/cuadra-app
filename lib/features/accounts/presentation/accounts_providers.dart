import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

/// The accounts with the catalog that labels their amounts.
@immutable
class AccountsOverview {
  const AccountsOverview({required this.catalog, required this.accounts});

  final CurrencyCatalog catalog;
  final List<Account> accounts;

  /// One group per currency with accounts, the main one first and then in
  /// the catalog's order. Never a total that adds currencies (RF-17).
  List<(CurrencyInfo, List<Account>)> get byCurrency {
    final codes = accounts.map((a) => a.currency).toSet();
    final ordered = [
      ...catalog.pickerOrder.where((c) => codes.contains(c.code)),
      // A currency taken out of the catalog keeps working (casos límite).
      for (final code in codes)
        if (catalog.pickerOrder.every((c) => c.code != code))
          catalog[code] ??
              CurrencyInfo(code: code, name: code, symbol: code, decimals: 2),
    ];
    return [
      for (final currency in ordered)
        (currency, accounts.where((a) => a.currency == currency.code).toList()),
    ];
  }

  Account? byId(String id) => accounts.where((a) => a.id == id).firstOrNull;
}

final FutureProvider<AccountsOverview> accountsOverviewProvider =
    FutureProvider.autoDispose<AccountsOverview>((ref) async {
      final repository = ref.watch(accountsRepositoryProvider);
      final catalog = await repository.currencies();
      return AccountsOverview(
        catalog: catalog,
        accounts: await repository.accounts(catalog),
      );
    }, retry: _userRetries);

/// The banks to pick for a card, by the currency of its country.
final FutureProviderFamily<List<Institution>, String> institutionsProvider =
    FutureProvider.autoDispose.family<List<Institution>, String>(
      (ref, currency) =>
          ref.watch(accountsRepositoryProvider).institutionsFor(currency),
      retry: _userRetries,
    );
