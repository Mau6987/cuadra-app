import 'dart:typed_data';

import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

/// [MovementsRepository] in memory for the demo mode, over the demo
/// accounts and categories. Pages of [pageSize] to show "Ver más".
class DemoMovementsRepository implements MovementsRepository {
  DemoMovementsRepository({this.pageSize = movementsPageSize});

  final int pageSize;

  final List<Map<String, dynamic>> rows = [
    _row(
      'm1',
      'expense',
      'demo-cash',
      'c-food',
      '35.50',
      'BOB',
      '2026-10-18',
      'Almuerzo',
    ),
    _row(
      'm2',
      'expense',
      'demo-usd',
      'c-subs',
      '15.00',
      'USD',
      '2026-10-18',
      'Netflix',
    ),
    _row(
      'm3',
      'income',
      'demo-bnb',
      'c-salary',
      '6000.00',
      'BOB',
      '2026-10-17',
      'Sueldo',
    ),
    _row(
      'm4',
      'expense',
      'demo-bnb',
      'c-home',
      '1500.00',
      'BOB',
      '2026-10-05',
      'Alquiler',
    ),
    {
      ..._row(
        'm5',
        'transfer',
        'demo-bnb',
        null,
        '300.00',
        'BOB',
        '2026-10-04',
        'Al efectivo',
      ),
      'transfer_account_id': 'demo-cash',
    },
  ];

  static Map<String, dynamic> _row(
    String id,
    String kind,
    String account,
    String? category,
    String amount,
    String currency,
    String day,
    String description,
  ) => {
    'id': id,
    'kind': kind,
    'account_id': account,
    'category_id': category,
    'transfer_account_id': null,
    'amount': amount,
    'currency': currency,
    'occurred_on': day,
    'description': description,
    'source': 'manual',
  };

  @override
  Future<MovementsPage> page(
    CurrencyCatalog catalog, {
    MovementsQuery query = const MovementsQuery(),
    String? cursor,
  }) async {
    final account = query.accountId;
    final text = query.search.trim().toLowerCase();
    final shown = rows.where((r) {
      final day = DateTime.parse(r['occurred_on'] as String);
      return (account == null ||
              r['account_id'] == account ||
              r['transfer_account_id'] == account) &&
          (query.categoryId == null || r['category_id'] == query.categoryId) &&
          (query.from == null || !day.isBefore(query.from!)) &&
          (query.to == null || !day.isAfter(query.to!)) &&
          (text.isEmpty ||
              (r['description'] as String).toLowerCase().contains(text));
    }).toList();
    final start = cursor == null ? 0 : int.parse(cursor);
    final end = (start + pageSize).clamp(0, shown.length);
    return MovementsPage(
      items: [
        for (final row in shown.sublist(start, end)) _movement(row, catalog),
      ],
      nextCursor: end < shown.length ? '$end' : null,
    );
  }

  @override
  Future<Movement> update(
    String id,
    MovementChanges changes,
    CurrencyCatalog catalog,
  ) async {
    final row = _find(id)..addAll(changes.toJson());
    return _movement(row, catalog);
  }

  @override
  Future<void> delete(String id) async => rows.remove(_find(id));

  /// The photos of the receipts, by movement.
  final receipts = <String, Uint8List>{};

  @override
  Future<Uint8List> receipt(String id) async =>
      receipts[id] ?? (throw const ApiException(ApiException.notFound));

  @override
  Future<void> attachReceipt(String id, Uint8List photo) async {
    if (_find(id)['kind'] != 'expense') {
      throw const ApiException(ApiException.notFound);
    }
    receipts[id] = photo;
    rows[rows.indexOf(_find(id))] = {..._find(id), 'has_receipt': true};
  }

  @override
  Future<void> removeReceipt(String id) async {
    if (receipts.remove(id) == null) {
      throw const ApiException(ApiException.notFound);
    }
    rows[rows.indexOf(_find(id))] = {..._find(id), 'has_receipt': false};
  }

  Map<String, dynamic> _find(String id) => rows.firstWhere(
    (r) => r['id'] == id,
    orElse: () => throw const ApiException(ApiException.notFound),
  );

  Movement _movement(Map<String, dynamic> row, CurrencyCatalog catalog) =>
      Movement.fromJson(
        row,
        decimals: catalog.decimalsOf(row['currency'] as String),
      );
}
