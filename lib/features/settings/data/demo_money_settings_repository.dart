import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/settings/data/money_settings_repository.dart';

/// [MoneySettingsRepository] over the demo accounts' catalog: it keeps the
/// API's rules the screen relies on (the main currency and one with
/// accounts cannot leave Mis monedas).
class DemoMoneySettingsRepository implements MoneySettingsRepository {
  DemoMoneySettingsRepository(this.accounts);

  final DemoAccountsRepository accounts;
  Decimal? savings = Decimal.parse('500');

  @override
  Future<Money?> plannedSavings(CurrencyCatalog catalog) async {
    final main = catalog.main;
    final value = savings;
    if (main == null || value == null) return null;
    return Money(value, main.code, decimals: main.decimals);
  }

  @override
  Future<void> setMainCurrency(String code) async {
    if (accounts.catalog.every((c) => c.code != code || !c.isMine)) {
      throw const ApiException(ApiException.currencyUnavailable);
    }
    _update((c) => _copy(c, isMain: c.code == code));
  }

  @override
  Future<void> setPlannedSavings(Money amount) async => savings = amount.amount;

  @override
  Future<void> addCurrency(String code) async {
    if (accounts.catalog.every((c) => c.code != code)) {
      throw const ApiException(ApiException.currencyUnavailable);
    }
    _update((c) => c.code == code ? _copy(c, isMine: true) : c);
  }

  @override
  Future<void> removeCurrency(String code) async {
    final currency = accounts.catalog.where((c) => c.code == code).first;
    if (currency.isMain || accounts.currenciesInUse.contains(code)) {
      throw const ApiException(ApiException.currencyInUse);
    }
    _update((c) => c.code == code ? _copy(c, isMine: false) : c);
  }

  void _update(CurrencyInfo Function(CurrencyInfo) change) =>
      accounts.catalog = [for (final c in accounts.catalog) change(c)];

  static CurrencyInfo _copy(CurrencyInfo c, {bool? isMine, bool? isMain}) =>
      CurrencyInfo(
        code: c.code,
        name: c.name,
        symbol: c.symbol,
        decimals: c.decimals,
        isMine: isMine ?? c.isMine,
        isMain: isMain ?? c.isMain,
        isActive: c.isActive,
      );
}
