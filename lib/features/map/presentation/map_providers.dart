import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// No automatic retries: a failure shows its error and the user retries
/// (spec 003, RF-15; spec 004, RF-15).
Duration? _userRetries(int retryCount, Object error) => null;

/// The Map's currencies, the main one first (spec 004, RF-3). Empty when the
/// user has no accounts yet.
final FutureProvider<List<MapCurrency>> mapCurrenciesProvider =
    FutureProvider.autoDispose<List<MapCurrency>>((ref) async {
      final repository = ref.watch(mapRepositoryProvider);
      final balances = repository.balances();
      final catalog = repository.currencies();
      await Future.wait([balances, catalog]);
      return mapCurrencies(await balances, await catalog);
    }, retry: _userRetries);

/// What [selectedMapCurrencyProvider] holds when the "Todas" tab is on.
const allMapCurrencies = '*';

/// The currency the user picked in the Map's tabs; `null` is the main one
/// and [allMapCurrencies] the "Todas" view.
class SelectedMapCurrency extends Notifier<String?> {
  @override
  String? build() => null;

  /// The "Todas" view: every currency's Map, one below the other.
  void selectAll() => state = allMapCurrencies;

  // A plain setter would hide that it rebuilds the Map.
  // ignore: use_setters_to_change_properties
  void select(String code) => state = code;
}

final selectedMapCurrencyProvider =
    NotifierProvider<SelectedMapCurrency, String?>(SelectedMapCurrency.new);

/// Safe to Spend and the month of one currency, asked together. Never adds
/// another currency in (spec 003, RF-11).
final FutureProviderFamily<MapOverview, MapCurrency> mapOverviewProvider =
    FutureProvider.autoDispose.family<MapOverview, MapCurrency>((
      ref,
      currency,
    ) async {
      final repository = ref.watch(mapRepositoryProvider);
      final safeToSpend = repository.safeToSpend(currency);
      final position = repository.position(currency);
      await Future.wait([safeToSpend, position]);
      return MapOverview(
        currency: currency,
        safeToSpend: await safeToSpend,
        position: await position,
      );
    }, retry: _userRetries);

/// The calendar month the Map shows instead of the current period, or
/// null (BUG-025). Picked on the month chip.
class MapMonth extends Notifier<DateTime?> {
  @override
  DateTime? build() => null;

  /// Shows [month], from the 1st.
  void open(DateTime month) {
    state = DateTime(month.year, month.month);
  }

  void backToNow() => state = null;
}

final NotifierProvider<MapMonth, DateTime?> mapMonthProvider =
    NotifierProvider<MapMonth, DateTime?>(MapMonth.new);

/// The month's income, expenses, saved and balance in one currency, from
/// `GET /v1/reports/position?period=AAAA-MM` (BUG-025).
final FutureProviderFamily<FinancialPosition, (MapCurrency, String)>
mapMonthPositionProvider = FutureProvider.autoDispose
    .family<FinancialPosition, (MapCurrency, String)>(
      (ref, key) =>
          ref.watch(mapRepositoryProvider).position(key.$1, period: key.$2),
      retry: _userRetries,
    );

/// The avatar's initials. Without them the avatar shows an icon.
final FutureProvider<MapProfile> mapProfileProvider =
    FutureProvider.autoDispose<MapProfile>(
      (ref) => ref.watch(mapRepositoryProvider).profile(),
      retry: _userRetries,
    );

/// "Mis cuentas" of one currency, for the empty Map.
final FutureProviderFamily<List<MapAccount>, MapCurrency> mapAccountsProvider =
    FutureProvider.autoDispose.family<List<MapAccount>, MapCurrency>(
      (ref, currency) => ref.watch(mapRepositoryProvider).accounts(currency),
      retry: _userRetries,
    );

/// What is left to set up, for "Completa tu mapa".
final FutureProvider<MapSetup> mapSetupProvider =
    FutureProvider.autoDispose<MapSetup>(
      (ref) => ref.watch(mapRepositoryProvider).setup(),
      retry: _userRetries,
    );

/// The month's Money Flow of one currency, for its card in the Map.
final FutureProviderFamily<MoneyFlowSummary, MapCurrency> mapMoneyFlowProvider =
    FutureProvider.autoDispose.family<MoneyFlowSummary, MapCurrency>(
      (ref, currency) => ref.watch(mapRepositoryProvider).moneyFlow(currency),
      retry: _userRetries,
    );

/// The Forecast of one currency, for the card "En 30 días" of the Map.
final FutureProviderFamily<Forecast, MapCurrency> mapForecastProvider =
    FutureProvider.autoDispose.family<Forecast, MapCurrency>(
      (ref, currency) => ref.watch(mapRepositoryProvider).forecast(currency),
      retry: _userRetries,
    );
