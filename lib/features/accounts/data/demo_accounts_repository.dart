import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';

/// [AccountsRepository] in memory for the demo mode: starts with the
/// mockup's cash and card in Bs and a card in USD, and keeps what is added.
class DemoAccountsRepository implements AccountsRepository {
  DemoAccountsRepository();

  static const _catalog = [
    CurrencyInfo(
      code: 'BOB',
      name: 'Boliviano',
      symbol: 'Bs',
      decimals: 2,
      isMine: true,
      isMain: true,
    ),
    CurrencyInfo(
      code: 'USD',
      name: 'Dólar estadounidense',
      symbol: r'$',
      decimals: 2,
      isMine: true,
    ),
    CurrencyInfo(code: 'EUR', name: 'Euro', symbol: '€', decimals: 2),
    CurrencyInfo(code: 'CLP', name: 'Peso chileno', symbol: r'$', decimals: 0),
  ];

  /// The catalog as Mis monedas and the main currency leave it; the demo
  /// settings change it.
  late List<CurrencyInfo> catalog = List.of(_catalog);

  /// The currencies with active accounts: they cannot leave Mis monedas.
  Set<String> get currenciesInUse => {
    for (final row in _rows) row['currency'] as String,
  };

  static const _banks = [
    Institution(
      code: 'bo.bnb',
      name: 'Banco Nacional de Bolivia',
      shortName: 'BNB',
    ),
    Institution(code: 'bo.union', name: 'Banco Unión', shortName: 'BU'),
  ];

  final List<Map<String, dynamic>> _rows = [
    _row('demo-cash', 'Efectivo', 'cash', 'BOB', '900.00', isDefault: true),
    _row(
      'demo-bnb',
      'Tarjeta BNB',
      'card',
      'BOB',
      '3350.00',
      bank: 'bo.bnb',
      last4: '4821',
    ),
    _row(
      'demo-usd',
      'Tarjeta USD',
      'card',
      'USD',
      '300.00',
      bank: 'bo.bnb',
      last4: '3390',
    ),
  ];

  /// Accounts with movements: their currency is locked (RF-15).
  final Set<String> used = {'demo-cash', 'demo-bnb', 'demo-usd'};

  static Map<String, dynamic> _row(
    String id,
    String name,
    String type,
    String currency,
    String balance, {
    bool isDefault = false,
    String? bank,
    String? last4,
  }) => {
    'id': id,
    'name': name,
    'type': type,
    'currency': currency,
    'current_balance': balance,
    'is_default': isDefault,
    'institution_code': bank,
    'last4': last4,
  };

  @override
  Future<CurrencyCatalog> currencies() async => CurrencyCatalog(catalog);

  @override
  Future<List<Account>> accounts(CurrencyCatalog catalog) async => [
    for (final row in _rows)
      Account.fromJson(
        row,
        decimals: catalog.decimalsOf(row['currency'] as String),
      ),
  ];

  @override
  Future<Account> create(AccountDraft draft, CurrencyCatalog catalog) async {
    final taken = _rows.any(
      (r) => (r['name'] as String).toLowerCase() == draft.name.toLowerCase(),
    );
    if (taken) throw const ApiException(ApiException.accountNameTaken);
    final row = _row(
      'demo-${_rows.length}',
      draft.name,
      draft.type.name,
      draft.openingBalance.currency,
      draft.openingBalance.toApi(),
      bank: draft.institutionCode,
      last4: draft.last4,
    );
    _rows.add(row);
    return Account.fromJson(row, decimals: draft.openingBalance.decimals);
  }

  @override
  Future<Account> update(
    String id, {
    required CurrencyCatalog catalog,
    String? name,
    String? currency,
  }) async {
    final row = _rows.firstWhere(
      (r) => r['id'] == id,
      orElse: () => throw const ApiException(ApiException.notFound),
    );
    if (currency != null && currency != row['currency'] && used.contains(id)) {
      throw const ApiException(ApiException.accountCurrencyLocked);
    }
    row
      ..['name'] = name ?? row['name']
      ..['currency'] = currency ?? row['currency'];
    return Account.fromJson(
      row,
      decimals: catalog.decimalsOf(row['currency'] as String),
    );
  }

  @override
  Future<List<Institution>> institutionsFor(String currency) async =>
      currency == 'BOB' ? _banks : const [];
}
