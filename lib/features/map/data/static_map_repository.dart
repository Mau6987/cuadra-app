import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// [MapRepository] with the mockup's numbers ("10 · Map" and "11 · Safe to
/// Spend", or "10d · Map · sin datos" when [empty]), answered in the API's
/// own JSON so the parsing is the real one.
///
/// Stands in while the backend has no Safe to Spend nor position endpoint;
/// it never adds, converts or computes anything.
class StaticMapRepository implements MapRepository {
  const StaticMapRepository({this.empty = mapEmptyDemo});

  /// Before the first movement: only Bs, with two accounts in zero.
  final bool empty;

  static const List<Map<String, Object>> _balances = [
    {
      'currency': 'BOB',
      'is_main_currency': true,
      'total': '6200.00',
      'cash_total': '900.00',
      'card_total': '5300.00',
      'accounts': 4,
    },
    {
      'currency': 'USD',
      'is_main_currency': false,
      'total': '470.00',
      'cash_total': '0.00',
      'card_total': '470.00',
      'accounts': 2,
    },
    {
      'currency': 'EUR',
      'is_main_currency': false,
      'total': '40.00',
      'cash_total': '0.00',
      'card_total': '40.00',
      'accounts': 1,
    },
  ];

  static const List<Map<String, Object>> _currencies = [
    {
      'code': 'BOB',
      'name': 'Boliviano',
      'symbol': 'Bs',
      'decimals': 2,
      'is_mine': true,
    },
    {
      'code': 'USD',
      'name': 'Dólar estadounidense',
      'symbol': r'$',
      'decimals': 2,
      'is_mine': true,
    },
    {
      'code': 'EUR',
      'name': 'Euro',
      'symbol': '€',
      'decimals': 2,
      'is_mine': true,
    },
  ];

  /// Name, type, currency, balance, bank short name and last four. The
  /// balances add up to each currency's total in [_balances]; in the empty
  /// Map only the first two are listed, in zero.
  static const List<(String, String, String, String, String?, String?)>
  _accounts = [
    ('Efectivo', 'cash', 'BOB', '900.00', null, null),
    ('Banco Nacional de Bolivia', 'card', 'BOB', '3350.00', 'BNB', '4821'),
    ('Banco Unión', 'card', 'BOB', '1950.00', 'BU', '0712'),
    ('Banco Nacional de Bolivia', 'card', 'USD', '300.00', 'BNB', '3390'),
    ('Wise', 'card', 'USD', '170.00', 'Wise', '5521'),
    ('Revolut', 'card', 'EUR', '40.00', 'RV', '7781'),
  ];

  /// Income, needs, lifestyle, goals and available; the four add up.
  static const _moneyFlow = {
    'BOB': ('12000.00', '3800.00', '2500.00', '1500.00', '4200.00'),
    'USD': ('800.00', '200.00', '130.00', '120.00', '350.00'),
    'EUR': ('80.00', '15.00', '10.00', '15.00', '40.00'),
  };

  static const _emptyMonth = {
    'balance': '0.00',
    'income': '0.00',
    'expenses': '0.00',
    'saved': '0.00',
  };

  static const _period = {
    'period_starts_on': '2026-10-01',
    'period_ends_on': '2026-10-31',
  };

  static const _safeToSpend = {
    'BOB': {
      'safe_to_spend': '4200.00',
      'current_balance': '6200.00',
      'pending_recurring': '1200.00',
      'planned_savings': '500.00',
      'goal_contributions': '300.00',
    },
    'USD': {
      'safe_to_spend': '350.00',
      'current_balance': '470.00',
      'pending_recurring': '120.00',
      'planned_savings': '0.00',
      'goal_contributions': '0.00',
    },
    'EUR': {
      'safe_to_spend': '40.00',
      'current_balance': '40.00',
      'pending_recurring': '0.00',
      'planned_savings': '0.00',
      'goal_contributions': '0.00',
    },
  };

  static const _position = {
    'BOB': {
      'balance': '6200.00',
      'income': '12000.00',
      'expenses': '6300.00',
      'saved': '1500.00',
    },
    'USD': {
      'balance': '470.00',
      'income': '800.00',
      'expenses': '330.00',
      'saved': '120.00',
    },
    'EUR': {
      'balance': '40.00',
      'income': '80.00',
      'expenses': '25.00',
      'saved': '15.00',
    },
  };

  @override
  Future<List<CurrencyBalance>> balances() async => [
    for (final row in empty ? _balances.take(1) : _balances)
      CurrencyBalance.fromJson(row),
  ];

  @override
  Future<List<CatalogCurrency>> currencies() async => [
    for (final row in _currencies) CatalogCurrency.fromJson(row),
  ];

  @override
  Future<SafeToSpend> safeToSpend(MapCurrency currency) async =>
      SafeToSpend.fromJson({
        'currency': currency.code,
        ..._period,
        ...?_safeToSpend[currency.code],
      }, decimals: currency.decimals);

  @override
  Future<FinancialPosition> position(
    MapCurrency currency, {
    String? period,
  }) async => FinancialPosition.fromJson({
    'currency': currency.code,
    'period': '2026-10',
    ...?(empty ? _emptyMonth : _position[currency.code]),
  }, decimals: currency.decimals);

  @override
  Future<MapProfile> profile() async =>
      MapProfile.fromJson(const {'first_name': 'Ana', 'last_name': 'López'});

  @override
  Future<List<MapAccount>> accounts(MapCurrency currency) async => [
    for (final (i, (name, type, code, balance, bank, last4))
        in (empty ? _accounts.take(2) : _accounts).indexed)
      if (code == currency.code)
        MapAccount.fromJson({
          'id': 'account-$i',
          'name': name,
          'type': type,
          'currency': code,
          'current_balance': empty ? '0.00' : balance,
          'is_default': i == 0,
          'institution_short_name': bank,
          'last4': last4,
        }, decimals: currency.decimals),
  ];

  @override
  Future<MapSetup> setup() async => MapSetup.fromJson({
    'completed': true,
    'main_currency': 'BOB',
    'accounts': empty ? 2 : 7,
    'income_rules': empty ? 0 : 1,
    'expense_rules': empty ? 0 : 3,
  });

  @override
  Future<MoneyFlowSummary> moneyFlow(MapCurrency currency) async {
    final (income, needs, lifestyle, goals, available) = empty
        ? ('0.00', '0.00', '0.00', '0.00', '0.00')
        : _moneyFlow[currency.code] ?? ('0.00', '0.00', '0.00', '0.00', '0.00');
    return MoneyFlowSummary.fromJson({
      'currency': currency.code,
      'period': '2026-10',
      'income': income,
      'needs': needs,
      'lifestyle': lifestyle,
      'goals': goals,
      'available': available,
    }, decimals: currency.decimals);
  }

  @override
  Future<Forecast> forecast(MapCurrency currency) =>
      const DemoForecastRepository().forecast(
        currency.code,
        decimals: currency.decimals,
      );
}
