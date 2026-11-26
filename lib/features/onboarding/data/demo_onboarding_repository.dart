import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';

/// Fake [OnboardingRepository] for demo mode, with a small copy of the
/// catalog. A new account starts the onboarding; a login goes to the Map,
/// except with `nuevo@demo.com` (see [startSession]).
///
/// The summary adds up the fake data so the result screen has numbers; the
/// real app always gets them from the API.
class DemoOnboardingRepository implements OnboardingRepository {
  DemoOnboardingRepository({this.latency = const Duration(milliseconds: 500)});

  final Duration latency;

  String? _mainCurrency;
  Decimal _balance = Decimal.zero;
  Decimal _income = Decimal.zero;
  Decimal _committed = Decimal.zero;
  var _accounts = 0;

  /// Each account's opening balance, to correct it (BUG-036).
  final _openings = <String, Decimal>{};
  var _completed = false;

  static const _countries = [
    Country(code: 'BO', name: 'Bolivia', currency: 'BOB'),
    Country(code: 'AR', name: 'Argentina', currency: 'ARS'),
    Country(code: 'PE', name: 'Perú', currency: 'PEN'),
    Country(code: 'CL', name: 'Chile', currency: 'CLP'),
    Country(code: 'CO', name: 'Colombia', currency: 'COP'),
    Country(code: 'MX', name: 'México', currency: 'MXN'),
    Country(code: 'PY', name: 'Paraguay', currency: 'PYG'),
    Country(code: 'US', name: 'Estados Unidos', currency: 'USD'),
  ];

  static const _currencies = [
    CurrencyOption(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
    CurrencyOption(code: 'USD', name: 'Dólar', symbol: r'$', decimals: 2),
    CurrencyOption(code: 'EUR', name: 'Euro', symbol: '€', decimals: 2),
    CurrencyOption(
      code: 'ARS',
      name: 'Peso argentino',
      symbol: r'$',
      decimals: 2,
    ),
    CurrencyOption(code: 'BRL', name: 'Real', symbol: r'R$', decimals: 2),
    CurrencyOption(code: 'PEN', name: 'Sol', symbol: 'S/', decimals: 2),
    CurrencyOption(
      code: 'CLP',
      name: 'Peso chileno',
      symbol: r'$',
      decimals: 0,
    ),
    CurrencyOption(
      code: 'COP',
      name: 'Peso colombiano',
      symbol: r'$',
      decimals: 2,
    ),
    CurrencyOption(
      code: 'MXN',
      name: 'Peso mexicano',
      symbol: r'$',
      decimals: 2,
    ),
    CurrencyOption(code: 'PYG', name: 'Guaraní', symbol: '₲', decimals: 0),
  ];

  static const _bolivianBanks = [
    Institution(
      code: 'bo.union',
      name: 'Banco Unión',
      shortName: 'Banco Unión',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.bnb',
      name: 'Banco Nacional de Bolivia',
      shortName: 'BNB',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.bmsc',
      name: 'Banco Mercantil Santa Cruz',
      shortName: 'Mercantil',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.bcp',
      name: 'Banco de Crédito de Bolivia',
      shortName: 'BCP',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.bisa',
      name: 'Banco BISA',
      shortName: 'BISA',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.economico',
      name: 'Banco Económico',
      shortName: 'Económico',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.ganadero',
      name: 'Banco Ganadero',
      shortName: 'Ganadero',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.sol',
      name: 'Banco Solidario',
      shortName: 'BancoSol',
      kind: 'microfinance',
    ),
  ];

  static const _categories = [
    Category(
      id: 'c-salary',
      name: 'Salario',
      type: 'income',
      icon: 'payments',
      color: '#16A34A',
      templateKey: CategoryKeys.salary,
    ),
    Category(
      id: 'c-freelance',
      name: 'Trabajo independiente',
      type: 'income',
      icon: 'work',
      color: '#059669',
      templateKey: CategoryKeys.freelance,
    ),
    Category(
      id: 'c-family',
      name: 'Mesada familiar',
      type: 'income',
      icon: 'family_restroom',
      color: '#0891B2',
      templateKey: CategoryKeys.familySupport,
    ),
    Category(
      id: 'c-other-income',
      name: 'Otros ingresos',
      type: 'income',
      icon: 'add_card',
      color: '#64748B',
      templateKey: CategoryKeys.otherIncome,
    ),
    Category(
      id: 'c-housing',
      name: 'Vivienda y alquiler',
      type: 'expense',
      icon: 'home',
      color: '#7C3AED',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.housing,
    ),
    Category(
      id: 'c-utilities',
      name: 'Servicios básicos',
      type: 'expense',
      icon: 'bolt',
      color: '#6D28D9',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.utilities,
    ),
    Category(
      id: 'c-transport',
      name: 'Transporte',
      type: 'expense',
      icon: 'directions_bus',
      color: '#2563EB',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.transport,
    ),
    Category(
      id: 'c-other-expense',
      name: 'Otros gastos',
      type: 'expense',
      icon: 'more_horiz',
      color: '#64748B',
      moneyFlowGroup: 'lifestyle',
      templateKey: CategoryKeys.otherExpense,
    ),
  ];

  Future<void> _wait() => Future<void>.delayed(latency);

  /// A new session: a new account starts from zero, a returning user has
  /// already finished.
  void startSession({required bool isNew}) {
    _mainCurrency = isNew ? null : 'BOB';
    _balance = Decimal.zero;
    _income = Decimal.zero;
    _committed = Decimal.zero;
    _accounts = isNew ? 0 : 1;
    _completed = !isNew;
  }

  @override
  Future<OnboardingStatus> status() async {
    await _wait();
    return OnboardingStatus(
      completed: _completed,
      mainCurrency: _mainCurrency,
      accounts: _accounts,
    );
  }

  @override
  Future<List<Country>> countries() async => _countries;

  @override
  Future<List<Institution>> institutions(String countryCode) async =>
      countryCode == 'BO' ? _bolivianBanks : const [];

  @override
  Future<List<CurrencyOption>> currencies() async => _currencies;

  @override
  Future<void> saveMainCurrency(String currency) async {
    await _wait();
    _mainCurrency = currency;
  }

  @override
  Future<List<Category>> categories({String? type}) async => [
    for (final category in _categories)
      if (type == null || category.type == type) category,
  ];

  @override
  Future<String> createAccount(NewAccount account) async {
    await _wait();
    _balance += account.openingBalance.amount;
    _accounts++;
    final id = 'demo-account-$_accounts';
    _openings[id] = account.openingBalance.amount;
    return id;
  }

  @override
  Future<void> updateOpeningBalance(
    String accountId,
    Money openingBalance,
  ) async {
    await _wait();
    final before = _openings[accountId] ?? Decimal.zero;
    _balance += openingBalance.amount - before;
    _openings[accountId] = openingBalance.amount;
  }

  @override
  Future<void> createRecurringRule(NewRecurringRule rule) async {
    await _wait();
    final category = _categories
        .where((c) => c.id == rule.categoryId)
        .firstOrNull;
    if (category == null) throw const ApiException(ApiException.notFound);
    if (category.type == 'income') {
      _income += rule.amount.amount;
    } else {
      _committed += rule.amount.amount;
    }
  }

  @override
  Future<OnboardingSummary> complete({required int decimals}) async {
    await _wait();
    _completed = true;
    final currency = _mainCurrency ?? 'BOB';
    Money money(Decimal amount) => Money(amount, currency, decimals: decimals);
    return OnboardingSummary(
      income: money(_income),
      committed: money(_committed),
      balance: money(_balance),
      safeToSpend: money(_balance - _committed),
    );
  }
}
