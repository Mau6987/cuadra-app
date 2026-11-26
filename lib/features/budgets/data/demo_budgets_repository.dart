import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/budgets/data/budgets_repository.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';

/// [BudgetsRepository] in memory for the demo mode, with the mockup's
/// budgets over the demo categories. It keeps the API's rules the app
/// relies on: one budget per category and currency, and the plan's limit.
class DemoBudgetsRepository implements BudgetsRepository {
  DemoBudgetsRepository({this.limit = 3, DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final int limit;
  final DateTime Function() _now;
  int _next = 0;

  /// Id, category, name, currency, limit, spent, pace and projection.
  final List<(String, String, String, String, String, String, String?, String)>
  rows = [
    (
      'b1',
      'c-food',
      'Comida',
      'BOB',
      '2000.00',
      '1200.00',
      'too_fast',
      '3000.00',
    ),
    (
      'b2',
      'c-transport',
      'Transporte',
      'BOB',
      '800.00',
      '256.00',
      'on_track',
      '640.00',
    ),
    ('b3', 'c-fun', 'Ocio', 'USD', '150.00', '60.00', 'a_bit_fast', '160.00'),
  ];

  @override
  Future<List<Budget>> budgets(CurrencyCatalog catalog) async => [
    for (final row in rows) _budget(row, catalog.decimalsOf(row.$4)),
  ];

  @override
  Future<Budget> create(BudgetDraft draft) async {
    if (rows.length >= limit) throw const ApiException(ApiException.planLimit);
    final taken = rows.any(
      (r) => r.$2 == draft.categoryId && r.$4 == draft.amount.currency,
    );
    if (taken) throw const ApiException(ApiException.budgetExists);
    final row = (
      'demo-${_next++}',
      draft.categoryId,
      _names[draft.categoryId] ?? draft.categoryId,
      draft.amount.currency,
      draft.amount.toApi(),
      '0.00',
      null,
      '0.00',
    );
    rows.add(row);
    return _budget(row, draft.amount.decimals);
  }

  @override
  Future<Budget> update(String id, Money amount) async {
    final i = rows.indexWhere((r) => r.$1 == id);
    if (i < 0) throw const ApiException(ApiException.notFound);
    final r = rows[i];
    rows[i] = (r.$1, r.$2, r.$3, r.$4, amount.toApi(), r.$6, r.$7, r.$8);
    return _budget(rows[i], amount.decimals);
  }

  @override
  Future<void> delete(String id) async {
    final before = rows.length;
    rows.removeWhere((r) => r.$1 == id);
    if (rows.length == before) throw const ApiException(ApiException.notFound);
  }

  static const _names = {
    'c-food': 'Comida',
    'c-transport': 'Transporte',
    'c-home': 'Vivienda',
    'c-fun': 'Ocio',
    'c-subs': 'Suscripciones',
  };

  Budget _budget(
    (String, String, String, String, String, String, String?, String) row,
    int decimals,
  ) {
    final (id, category, name, currency, amount, spent, pace, projected) = row;
    final limit = Decimal.parse(amount);
    final used = Decimal.parse(spent);
    final percent = ((used * Decimal.fromInt(100)) / limit)
        .toDecimal(scaleOnInfinitePrecision: 4)
        .floor()
        .toBigInt()
        .toInt();
    final today = _now();
    String day(DateTime d) => d.toIso8601String().substring(0, 10);
    return Budget.fromJson({
      'id': id,
      'category_id': category,
      'category_name': name,
      'currency': currency,
      'amount': amount,
      'spent': spent,
      'remaining': (limit - used).toStringAsFixed(decimals),
      'percent_used': percent,
      'pace': {'status': pace, 'projected_total': projected},
      'period_starts_on': day(DateTime(today.year, today.month)),
      'period_ends_on': day(DateTime(today.year, today.month + 1, 0)),
    }, decimals: decimals);
  }
}
