import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';

/// [GoalsRepository] in memory for the demo mode, with the mockup's goals.
/// It keeps the API's rules that the app relies on: two active goals, the
/// goal achieved when the saved amount reaches the target.
class DemoGoalsRepository implements GoalsRepository {
  DemoGoalsRepository({this.activeLimit});

  final int? activeLimit;
  final contributions = <(String, Money)>[];

  /// The account of each contribution; a withdrawal is a negative one.
  final accounts = <String>[];

  final List<Map<String, dynamic>> rows = [
    _row(
      'g1',
      'Fondo de emergencia',
      '5000.00',
      '2500.00',
      'BOB',
      1,
      date: '2027-03-01',
      estimated: '2027-03-01',
      suggested: '313.00',
    ),
    _row('g2', 'Laptop nueva', '1200.00', '450.00', 'USD', 2),
  ];

  static Map<String, dynamic> _row(
    String id,
    String name,
    String target,
    String saved,
    String currency,
    int priority, {
    String? date,
    String? estimated,
    String? suggested,
  }) => {
    'id': id,
    'name': name,
    'target_amount': target,
    'current_amount': saved,
    'currency': currency,
    'target_date': date,
    'priority': priority,
    'status': 'active',
    'progress_percent': _percent(saved, target),
    'estimated_completion': estimated,
    'suggested_contribution': suggested,
    'period_type': 'semi_monthly',
  };

  static int _percent(String saved, String target) {
    final value = Decimal.parse(saved) * Decimal.fromInt(100);
    final ratio = (value / Decimal.parse(target)).toDecimal(
      scaleOnInfinitePrecision: 4,
    );
    return ratio.floor().toBigInt().toInt().clamp(0, 100);
  }

  @override
  Future<List<Goal>> goals(CurrencyCatalog catalog) async => [
    for (final row in [
      ...rows,
    ]..sort((a, b) => (a['priority'] as int).compareTo(b['priority'] as int)))
      Goal.fromJson(
        row,
        decimals: catalog.decimalsOf(row['currency'] as String),
      ),
  ];

  @override
  Future<Goal> create(GoalDraft draft) async {
    final limit = activeLimit;
    final active = rows.where((r) => r['status'] == 'active').length;
    if (limit != null && active >= limit) {
      throw const ApiException(ApiException.planLimit);
    }
    final row = _row(
      'g${rows.length + 1}',
      draft.name,
      draft.target.toApi(),
      Money(Decimal.zero, draft.target.currency).toApi(),
      draft.target.currency,
      draft.priority,
      date: draft.targetDate?.toIso8601String().substring(0, 10),
    );
    rows.add(row);
    return Goal.fromJson(row, decimals: draft.target.decimals);
  }

  @override
  Future<Goal> update(String id, GoalDraft draft) async {
    final row = _find(id)
      ..addAll(draft.toJson(withCurrency: false))
      ..['target_date'] = draft.targetDate?.toIso8601String().substring(0, 10);
    _settle(row);
    return Goal.fromJson(row, decimals: draft.target.decimals);
  }

  @override
  Future<void> delete(String id) async {
    final row = _find(id);
    if (Decimal.parse(row['current_amount'] as String) > Decimal.zero) {
      throw const ApiException(ApiException.goalHasSaved);
    }
    rows.remove(row);
  }

  @override
  Future<Goal> withdraw(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  }) {
    final saved = Decimal.parse(_find(id)['current_amount'] as String);
    if (amount.amount > saved) {
      throw const ApiException(ApiException.goalInsufficient);
    }
    return contribute(
      id,
      Money(-amount.amount, amount.currency, decimals: amount.decimals),
      accountId: accountId,
      on: on,
      idempotencyKey: idempotencyKey,
    );
  }

  @override
  Future<Goal> contribute(
    String id,
    Money amount, {
    required String accountId,
    required DateTime on,
    required String idempotencyKey,
  }) async {
    final row = _find(id);
    // BUG-049: como la API, un aporte no pasa lo que le falta a la meta.
    final left =
        Decimal.parse(row['target_amount'] as String) -
        Decimal.parse(row['current_amount'] as String);
    if (amount.amount > left) {
      throw const ApiException(ApiException.contributionExceedsRemaining);
    }
    contributions.add((idempotencyKey, amount));
    accounts.add(accountId);
    row['current_amount'] =
        (Decimal.parse(row['current_amount'] as String) + amount.amount)
            .toStringAsFixed(amount.decimals);
    _settle(row);
    return Goal.fromJson(row, decimals: amount.decimals);
  }

  void _settle(Map<String, dynamic> row) {
    final percent = _percent(
      row['current_amount'] as String,
      row['target_amount'] as String,
    );
    row['progress_percent'] = percent;
    if (percent >= 100) {
      row['status'] = 'achieved';
    } else if (row['status'] == 'achieved') {
      // BUG-051: a withdrawal below the target reopens the goal.
      row['status'] = 'active';
    }
  }

  Map<String, dynamic> _find(String id) => rows.firstWhere(
    (r) => r['id'] == id,
    orElse: () => throw const ApiException(ApiException.notFound),
  );
}
