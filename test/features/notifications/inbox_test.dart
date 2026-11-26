import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/notifications/data/inbox_repository.dart';
import 'package:moneymap_app/features/notifications/data/notification_settings_repository.dart';
import 'package:moneymap_app/features/notifications/domain/inbox.dart';
import 'package:moneymap_app/features/notifications/presentation/inbox_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo notices, with a "mark as read" that the API may refuse.
class _Inbox extends DemoInboxRepository {
  bool failNext = false;
  int marked = 0;

  @override
  Future<void> markAllRead() {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    marked++;
    return super.markAllRead();
  }
}

/// Empty from the start.
class _EmptyInbox implements InboxRepository {
  @override
  Future<Inbox> page({DateTime? before, int limit = 30}) async =>
      const Inbox(items: [], unread: 0);

  @override
  Future<void> markAllRead() async {}
}

InboxItem _item(Map<String, String> data) => InboxItem(
  id: 'n1',
  type: 'goal.milestone',
  title: '',
  body: '',
  data: data,
  createdAt: DateTime.utc(2026, 10, 23),
  readAt: null,
);

void main() {
  test('reads a page and marks everything read', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/me/notifications': (
        200,
        {
          'items': [
            {
              'id': 'n1',
              'type': 'goal.milestone',
              'title': 'Fondo va por la mitad',
              'body': 'Ya juntaste Bs 2.500.',
              'data': {'screen': 'goal', 'goal_id': 'g1', 'count': 2},
              'created_at': '2026-10-23T15:00:00Z',
              'read_at': null,
            },
          ],
          'unread': 3,
        },
      ),
      'POST /v1/me/notifications/read': (204, null),
    });
    final repository = DioInboxRepository(stubDio(adapter));

    final inbox = await repository.page(before: DateTime.utc(2026, 10, 24));
    await repository.markAllRead();

    expect(inbox.unread, 3);
    expect(inbox.items.single.unread, isTrue);
    // Only the text values: the deep link and its ids.
    expect(inbox.items.single.data, {'screen': 'goal', 'goal_id': 'g1'});
    final get = adapter.requests.first;
    expect(get.queryParameters, {
      'limit': 30,
      'before': '2026-10-24T00:00:00.000Z',
    });
    expect(adapter.requests.last.path, '/v1/me/notifications/read');
  });

  test('each notice opens its screen, a new one opens nothing', () {
    expect(
      noticeRoute(_item({'screen': 'goal', 'goal_id': 'g1'})),
      AppRoutes.goal('g1'),
    );
    expect(
      noticeRoute(_item({'screen': 'budgets', 'budget_id': 'b1'})),
      AppRoutes.budget('b1'),
    );
    expect(noticeRoute(_item({'screen': 'money_story'})), AppRoutes.moneyStory);
    expect(
      noticeRoute(_item({'screen': 'recurring'})),
      AppRoutes.recurringExpenses,
    );
    expect(noticeRoute(_item({'screen': 'brand_new'})), isNull);
  });

  group('screen', () {
    late _Inbox inbox;
    late AppHarness app;

    setUp(() {
      inbox = _Inbox();
      app = AppHarness(
        extraOverrides: [
          inboxRepositoryProvider.overrideWithValue(inbox),
          notificationSettingsRepositoryProvider.overrideWithValue(
            DemoNotificationSettingsRepository(),
          ),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('shows the notices, the unread ones marked', (tester) async {
      await app.pump(tester, location: AppRoutes.notices);

      expect(find.text('2 sin leer'), findsOneWidget);
      expect(find.text('Comida llegó al 80 %'), findsOneWidget);
      expect(find.byKey(const Key('inbox_dot_n1')), findsOneWidget);
      expect(find.byKey(const Key('inbox_dot_n3')), findsNothing);
    });

    testWidgets('marks everything read', (tester) async {
      await app.pump(tester, location: AppRoutes.notices);
      await tapVisible(tester, find.byKey(const Key('inbox_mark_read')));
      // Tapping scrolled the button to the top; with longer dates ("Ayer"
      // after midnight) the count ends up just above the screen.
      await tester.ensureVisible(
        find.byKey(const Key('inbox_unread'), skipOffstage: false),
      );
      await tester.pumpAndSettle();

      expect(find.text('Todo leído'), findsOneWidget);
      expect(find.byKey(const Key('inbox_dot_n1')), findsNothing);
      expect(inbox.marked, 1);
    });

    testWidgets('a refused mark puts the notices back', (tester) async {
      inbox.failNext = true;
      await app.pump(tester, location: AppRoutes.notices);
      await tapVisible(tester, find.byKey(const Key('inbox_mark_read')));

      expect(find.text('2 sin leer'), findsOneWidget);
      expect(find.text('Sin conexión'), findsOneWidget);
    });

    testWidgets('opens the notification settings', (tester) async {
      await app.pump(tester, location: AppRoutes.notices);
      await tapVisible(tester, find.byKey(const Key('inbox_settings')));

      expect(find.byKey(const Key('notice_goal.milestone')), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.notices, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('says so when there are no notices yet', (tester) async {
    final app = AppHarness(
      extraOverrides: [
        inboxRepositoryProvider.overrideWithValue(_EmptyInbox()),
      ],
    );
    addTearDown(app.dispose);
    await app.pump(tester, location: AppRoutes.notices);

    expect(find.byKey(const Key('inbox_empty')), findsOneWidget);
    expect(find.byKey(const Key('inbox_mark_read')), findsNothing);
  });
}
