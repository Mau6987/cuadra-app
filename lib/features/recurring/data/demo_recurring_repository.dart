import 'dart:typed_data';

import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

/// [RecurringRepository] in memory for the demo mode, over the demo
/// accounts and categories. A payment moves the rule to its next due date.
class DemoRecurringRepository implements RecurringRepository {
  DemoRecurringRepository({DateTime Function()? now})
    : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  final payments = <String>[];

  /// The ones marked as paid outside the app.
  final skipped = <String>[];

  /// The account each payment came from.
  final paidFrom = <String>[];
  int _next = 0;

  late final List<Map<String, dynamic>> rows = [
    _row('r1', 'demo-bnb', 'c-salary', 'income', '8000.00', 'BOB', 'Sueldo'),
    _row('r2', 'demo-cash', 'c-home', 'expense', '2500.00', 'BOB', 'Alquiler'),
    _row('r3', 'demo-usd', 'c-subs', 'expense', '15.00', 'USD', 'Streaming'),
  ];

  Map<String, dynamic> _row(
    String id,
    String? account,
    String category,
    String type,
    String amount,
    String currency,
    String description, {
    String frequency = 'monthly',
  }) {
    final today = _now();
    return {
      'id': id,
      'account_id': account,
      'category_id': category,
      'type': type,
      'amount': amount,
      'currency': currency,
      'description': description,
      'frequency': frequency,
      'next_due_on': DateTime(
        today.year,
        today.month + 1,
      ).toIso8601String().substring(0, 10),
      'auto_post': false,
    };
  }

  static const _types = {'c-salary': 'income', 'c-freelance': 'income'};

  static const _currencies = {
    'demo-cash': 'BOB',
    'demo-bnb': 'BOB',
    'demo-usd': 'USD',
  };

  @override
  Future<List<RecurringRule>> rules(CurrencyCatalog catalog) async => [
    for (final row in rows)
      RecurringRule.fromJson(
        row,
        decimals: catalog.decimalsOf(row['currency'] as String),
      ),
  ];

  @override
  Future<void> create(RecurringDraft draft) async => rows.add(
    _row(
      'demo-${_next++}',
      draft.accountId,
      draft.categoryId,
      _types[draft.categoryId] ?? 'expense',
      draft.amount.toApi(),
      draft.amount.currency,
      draft.description.trim(),
      frequency: draft.frequency.name,
    ),
  );

  @override
  Future<void> update(RecurringRule rule, RecurringDraft draft) async {
    final row = _find(rule.id);
    final changes = draft.toUpdateJson(rule);
    row.addAll(changes);
    if (changes.containsKey('account_id')) {
      row['currency'] = _currencies[draft.accountId] ?? row['currency'];
    }
  }

  @override
  Future<void> delete(String id) async => rows.remove(_find(id));

  @override
  Future<void> pay(
    String id, {
    required String accountId,
    required String idempotencyKey,
  }) async {
    payments.add(id);
    paidFrom.add(accountId);
    _advance(_find(id));
  }

  @override
  Future<void> skip(String id) async {
    final row = _find(id);
    skipped.add(id);
    _advance(row);
  }

  final receipts = <String, Uint8List>{};

  @override
  Future<Uint8List> receipt(String id) async {
    final bytes = receipts[id];
    if (bytes == null) throw const ApiException(ApiException.notFound);
    return bytes;
  }

  @override
  Future<void> attachReceipt(String id, Uint8List photo) async {
    _find(id)['has_receipt'] = true;
    receipts[id] = photo;
  }

  @override
  Future<void> removeReceipt(String id) async {
    _find(id)['has_receipt'] = false;
    receipts.remove(id);
  }

  void _advance(Map<String, dynamic> row) {
    final pending = row['pending_dates'] as List<String>?;
    if (pending != null && pending.length > 1) {
      row['pending_dates'] = pending.sublist(1);
      row['next_due_on'] = pending[1];
      return;
    }
    row.remove('pending_dates');
    final due = DateTime.parse(row['next_due_on'] as String);
    row['next_due_on'] = DateTime(
      due.year,
      due.month + 1,
      due.day,
    ).toIso8601String().substring(0, 10);
  }

  Map<String, dynamic> _find(String id) =>
      rows.where((r) => r['id'] == id).firstOrNull ??
      (throw const ApiException(ApiException.notFound));
}
