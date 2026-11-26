import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// [MapRepository] that answers with the JSON the API would send. Starts
/// with the PRD §6.10 case in BOB and a smaller USD.
class FakeMapRepository implements MapRepository {
  List<Map<String, Object>> balanceRows = [
    {'currency': 'BOB', 'is_main_currency': true, 'accounts': 2},
    {'currency': 'USD', 'is_main_currency': false, 'accounts': 1},
  ];

  List<Map<String, Object>> currencyRows = [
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
  ];

  Map<String, Map<String, Object?>> safeToSpendRows = {
    'BOB': {
      'safe_to_spend': '1000.00',
      'current_balance': '2500.00',
      'pending_recurring': '700.00',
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
  };

  Map<String, Map<String, Object>> positionRows = {
    'BOB': {
      'balance': '2500.00',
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
  };

  List<Map<String, Object?>> accountRows = [
    {
      'id': 'a1',
      'name': 'Efectivo',
      'type': 'cash',
      'currency': 'BOB',
      'current_balance': '0.00',
      'is_default': true,
    },
    {
      'id': 'a2',
      'name': 'Banco Nacional de Bolivia',
      'type': 'card',
      'currency': 'BOB',
      'current_balance': '0.00',
      'institution_short_name': 'BNB',
      'last4': '4821',
    },
  ];

  Map<String, Object> onboardingRow = {
    'completed': true,
    'main_currency': 'BOB',
    'accounts': 2,
    'income_rules': 0,
    'expense_rules': 0,
  };

  Map<String, Map<String, Object>> moneyFlowRows = {
    'BOB': {
      'income': '12000.00',
      'needs': '5000.00',
      'lifestyle': '4000.00',
      'goals': '3500.00',
      'available': '-500.00',
    },
  };

  /// `GET /v1/forecast` of PRD §6.18: Bs 2.500 today, Bs 3.000 in 30 days.
  Map<String, Map<String, Object?>> forecastRows = {
    'BOB': {
      'balance': '2500.00',
      'points': [
        {'days': 30, 'on': '2026-11-20', 'balance': '3000.00'},
        {'days': 60, 'on': '2026-12-20', 'balance': '3500.00'},
        {'days': 90, 'on': '2027-01-19', 'balance': '4000.00'},
      ],
      'goes_negative_on': null,
      'limited_history': false,
      'assumptions': {
        'recurring_income': '3000.00',
        'recurring_expenses': '700.00',
        'goal_contributions': '300.00',
        'variable_spending': '1500.00',
        'history_months': 3,
      },
    },
  };

  /// The next call throws this `code`, once.
  String? failNext;
  int calls = 0;

  void _maybeFail() {
    calls++;
    final code = failNext;
    if (code == null) return;
    failNext = null;
    throw ApiException(code);
  }

  @override
  Future<List<CurrencyBalance>> balances() async {
    _maybeFail();
    return [for (final row in balanceRows) CurrencyBalance.fromJson(row)];
  }

  @override
  Future<List<CatalogCurrency>> currencies() async => [
    for (final row in currencyRows) CatalogCurrency.fromJson(row),
  ];

  @override
  Future<SafeToSpend> safeToSpend(MapCurrency currency) async {
    _maybeFail();
    return SafeToSpend.fromJson({
      'currency': currency.code,
      'period_starts_on': '2026-10-01',
      'period_ends_on': '2026-10-31',
      ...?safeToSpendRows[currency.code],
    }, decimals: currency.decimals);
  }

  /// The months asked for, `AAAA-MM` (BUG-025).
  final periods = <String>[];

  @override
  Future<FinancialPosition> position(
    MapCurrency currency, {
    String? period,
  }) async {
    if (period != null) periods.add(period);
    return _position(currency);
  }

  FinancialPosition _position(MapCurrency currency) =>
      FinancialPosition.fromJson({
        'currency': currency.code,
        ...?positionRows[currency.code],
      }, decimals: currency.decimals);

  @override
  Future<MapProfile> profile() async =>
      MapProfile.fromJson(const {'first_name': 'Ana', 'last_name': 'Quispe'});

  @override
  Future<List<MapAccount>> accounts(MapCurrency currency) async => [
    for (final row in accountRows)
      if (row['currency'] == currency.code)
        MapAccount.fromJson(row, decimals: currency.decimals),
  ];

  @override
  Future<MapSetup> setup() async => MapSetup.fromJson(onboardingRow);

  @override
  Future<MoneyFlowSummary> moneyFlow(MapCurrency currency) async {
    final row = moneyFlowRows[currency.code];
    if (row == null) throw const ApiException(ApiException.notFound);
    return MoneyFlowSummary.fromJson({
      'currency': currency.code,
      ...row,
    }, decimals: currency.decimals);
  }

  @override
  Future<Forecast> forecast(MapCurrency currency) async {
    final row = forecastRows[currency.code];
    if (row == null) throw const ApiException(ApiException.notFound);
    return Forecast.fromJson({
      'currency': currency.code,
      ...row,
    }, decimals: currency.decimals);
  }
}
