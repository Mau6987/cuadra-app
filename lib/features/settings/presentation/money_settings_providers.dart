import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';
import 'package:moneymap_app/features/settings/data/money_settings_repository.dart';

/// "Moneda y ahorro": the catalog with Mis monedas, the currencies that
/// have active accounts and the planned savings.
@immutable
class MoneySettings {
  const MoneySettings({
    required this.catalog,
    required this.currenciesInUse,
    this.plannedSavings,
  });

  final CurrencyCatalog catalog;

  /// The currencies with active accounts: they cannot leave Mis monedas
  /// (spec 002, RF-14).
  final Set<String> currenciesInUse;

  /// Null when never set.
  final Money? plannedSavings;

  CurrencyInfo? get main => catalog.main;

  /// Mis monedas, the main one first.
  List<CurrencyInfo> get mine => [
    for (final c in catalog.pickerOrder)
      if (c.isMine || c.isMain) c,
  ];

  /// The active currencies that are not in Mis monedas yet.
  List<CurrencyInfo> get others => [
    for (final c in catalog.pickerOrder)
      if (!c.isMine && !c.isMain) c,
  ];
}

final FutureProvider<MoneySettings> moneySettingsProvider =
    FutureProvider.autoDispose<MoneySettings>((ref) async {
      final overview = await ref.watch(accountsOverviewProvider.future);
      return MoneySettings(
        catalog: overview.catalog,
        currenciesInUse: {for (final a in overview.accounts) a.currency},
        plannedSavings: await ref
            .watch(moneySettingsRepositoryProvider)
            .plannedSavings(overview.catalog),
      );
    }, retry: (retryCount, error) => null);

/// The writes of "Moneda y ahorro". Each one asks the catalog and the Map
/// again: the main currency is what the Map opens on, and the planned
/// savings come out of Safe to Spend (spec 003, RF-2).
class MoneySettingsActions extends Notifier<void> {
  @override
  void build() {}

  MoneySettingsRepository get _repository =>
      ref.read(moneySettingsRepositoryProvider);

  Future<void> setMain(String code) => _then(_repository.setMainCurrency(code));

  Future<void> setPlannedSavings(Money amount) =>
      _then(_repository.setPlannedSavings(amount));

  Future<void> add(String code) => _then(_repository.addCurrency(code));

  Future<void> remove(String code) => _then(_repository.removeCurrency(code));

  Future<void> _then(Future<void> write) async {
    await write;
    ref
      ..invalidate(accountsOverviewProvider)
      ..invalidate(moneySettingsProvider);
    refreshMap(ref);
  }
}

final NotifierProvider<MoneySettingsActions, void>
moneySettingsActionsProvider = NotifierProvider<MoneySettingsActions, void>(
  MoneySettingsActions.new,
);
