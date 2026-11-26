import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/notifications/data/notification_settings_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo notices, with one change that the API refuses.
class _Settings extends DemoNotificationSettingsRepository {
  bool failNext = false;

  @override
  Future<void> set(String type, {required bool enabled}) {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return super.set(type, enabled: enabled);
  }
}

void main() {
  test('RF-11 RF-12 reads the items and sends only the one changed', () async {
    final adapter = RoutedStubAdapter({
      'GET /v1/me/notification-settings': (
        200,
        {
          'items': [
            {
              'type': 'goal.milestone',
              'description': 'Te falta poco para el próximo hito de una meta',
              'enabled': true,
              'can_disable': true,
            },
          ],
        },
      ),
      'PUT /v1/me/notification-settings': (200, {'items': <Object>[]}),
    });
    final repository = DioNotificationSettingsRepository(stubDio(adapter));

    final items = await repository.settings();
    await repository.set('goal.milestone', enabled: false);

    expect(items.single.canDisable, isTrue);
    expect(adapter.sentTo('PUT /v1/me/notification-settings'), {
      'items': [
        {'type': 'goal.milestone', 'enabled': false},
      ],
    });
  });

  group('screen', () {
    late _Settings settings;
    late AppHarness app;

    setUp(() {
      settings = _Settings();
      app = AppHarness(
        extraOverrides: [
          notificationSettingsRepositoryProvider.overrideWithValue(settings),
        ],
      );
    });
    tearDown(() => app.dispose());

    Switch switchOf(WidgetTester tester, String type) => tester.widget<Switch>(
      find.descendant(
        of: find.byKey(Key('notice_$type')),
        matching: find.byType(Switch),
      ),
    );

    testWidgets('shows each notice with its name and the API sentence', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.settingsNotifications);

      expect(find.text('Hitos de metas'), findsOneWidget);
      expect(
        find.text('Te falta poco para el próximo hito de una meta'),
        findsOneWidget,
      );
      expect(find.text('Presupuesto al 80 %'), findsOneWidget);
    });

    testWidgets('turns a notice off', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsNotifications);
      await tapVisible(tester, find.byKey(const Key('notice_goal.milestone')));

      expect(switchOf(tester, 'goal.milestone').value, isFalse);
      expect(
        settings.rows.singleWhere((r) => r.type == 'goal.milestone').enabled,
        isFalse,
      );
    });

    testWidgets('security notices are always on', (tester) async {
      await app.pump(tester, location: AppRoutes.settingsNotifications);
      await tester.scrollUntilVisible(
        find.byKey(const Key('notice_security.new_login')),
        100,
      );

      expect(find.textContaining('Siempre activo'), findsOneWidget);
      expect(switchOf(tester, 'security.new_login').onChanged, isNull);
    });

    testWidgets('a refused change puts the switch back', (tester) async {
      settings.failNext = true;
      await app.pump(tester, location: AppRoutes.settingsNotifications);
      await tapVisible(tester, find.byKey(const Key('notice_goal.achieved')));

      expect(switchOf(tester, 'goal.achieved').value, isTrue);
      expect(find.text('Sin conexión'), findsOneWidget);
    });

    testWidgets('Ajustes opens it', (tester) async {
      await app.pump(tester, location: AppRoutes.settings);
      await tapVisible(tester, find.byKey(const Key('settings_notifications')));

      expect(find.byKey(const Key('notice_goal.milestone')), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.settingsNotifications,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });
}
