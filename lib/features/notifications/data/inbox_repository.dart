import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/notifications/domain/inbox.dart';

/// The notices the user got (screen "Avisos"). Every method throws
/// [ApiException] when the call fails.
abstract interface class InboxRepository {
  /// `GET /v1/me/notifications`, newest first; [before] is the
  /// `created_at` of the last one of the page before.
  Future<Inbox> page({DateTime? before, int limit});

  /// `POST /v1/me/notifications/read`: every unread one becomes read.
  Future<void> markAllRead();
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioInboxRepository implements InboxRepository {
  DioInboxRepository(this._dio);

  final Dio _dio;

  @override
  Future<Inbox> page({DateTime? before, int limit = 30}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/v1/me/notifications',
        queryParameters: {
          'limit': limit,
          if (before != null) 'before': before.toUtc().toIso8601String(),
        },
      );
      return Inbox.fromJson(response.data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<void> markAllRead() async {
    try {
      await _dio.post<void>('/v1/me/notifications/read');
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The demo's notices, in memory: two unread and two from last month.
class DemoInboxRepository implements InboxRepository {
  DemoInboxRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  final DateTime Function() _now;
  DateTime? _readAt;

  List<InboxItem> get _items {
    final now = _now();
    DateTime ago(int days) => now.subtract(Duration(days: days, hours: 2));
    return [
      InboxItem(
        id: 'n1',
        type: 'budget.threshold',
        title: 'Comida llegó al 80 %',
        body: 'Llevas Bs 2.480 de Bs 3.100 y faltan 8 días.',
        data: const {'screen': 'budgets', 'budget_id': 'b1'},
        createdAt: ago(0),
        readAt: _readAt,
      ),
      InboxItem(
        id: 'n2',
        type: 'goal.milestone',
        title: 'Fondo de emergencia va por la mitad',
        body: 'Ya juntaste Bs 2.500 de Bs 5.000.',
        data: const {'screen': 'goal', 'goal_id': 'g1'},
        createdAt: ago(2),
        readAt: _readAt,
      ),
      InboxItem(
        id: 'n3',
        type: 'money_story.ready',
        title: 'Tu Money Story del mes está lista',
        body: 'Mira cómo te fue el mes pasado.',
        data: const {'screen': 'money_story'},
        createdAt: ago(22),
        readAt: ago(21),
      ),
      InboxItem(
        id: 'n4',
        type: 'recurring.due_soon',
        title: 'Netflix vence en 3 días',
        body: 'Bs 70 desde tu cuenta Banco Unión.',
        data: const {'screen': 'recurring', 'type': 'expense'},
        createdAt: ago(25),
        readAt: ago(24),
      ),
    ];
  }

  @override
  Future<Inbox> page({DateTime? before, int limit = 30}) async {
    final all = _items;
    final items = [
      for (final item in all)
        if (before == null || item.createdAt.isBefore(before)) item,
    ].take(limit).toList();
    return Inbox(items: items, unread: all.where((i) => i.unread).length);
  }

  @override
  Future<void> markAllRead() async => _readAt ??= _now();
}

final inboxRepositoryProvider = Provider<InboxRepository>(
  (ref) => DioInboxRepository(ref.watch(dioProvider)),
);
