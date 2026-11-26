import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/preferences/data/preferences_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/locale_provider.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  test('RF-13 sends the preferences with the API names', () async {
    final adapter = RoutedStubAdapter({
      'PATCH /v1/me/preferences': (
        200,
        {
          'theme': 'dark',
          'accent_color': '#7C3AED',
          'hide_amounts': true,
          'week_starts_on': 0,
        },
      ),
    });

    final saved = await DioPreferencesRepository(stubDio(adapter)).save(
      const UserPreferences(
        theme: AppThemePreference.dark,
        accentColor: '#7C3AED',
        privateMode: true,
        weekStart: 0,
      ),
    );

    expect(adapter.sentTo('PATCH /v1/me/preferences'), {
      'theme': 'dark',
      'accent_color': '#7C3AED',
      'hide_amounts': true,
      'week_starts_on': 0,
      'agenda_view': 'list',
      'agenda_reminder_minutes': 15,
    });
    expect(saved.privateMode, isTrue);
  });

  group('screen', () {
    late AppHarness app;

    setUp(() => app = AppHarness());
    tearDown(() => app.dispose());

    Future<void> open(WidgetTester tester) =>
        app.pump(tester, location: AppRoutes.settingsPersonalization);

    /// Opens the language list and taps [name].
    Future<void> pickLanguage(WidgetTester tester, String name) async {
      await tapVisible(tester, find.byKey(const Key('settings_language')));
      await tapVisible(tester, find.text(name).last);
    }

    testWidgets('offers the ten languages, each in its own name', (
      tester,
    ) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('settings_language')));

      for (final name in [
        'Sistema',
        'Español',
        'English',
        'Português',
        'Français',
        'Italiano',
        'Deutsch',
        'Nederlands',
        'Polski',
        'Svenska',
        'Română',
      ]) {
        expect(find.text(name), findsWidgets, reason: name);
      }
    });

    testWidgets('a language that is no longer offered falls back to Spanish', (
      tester,
    ) async {
      app.dispose();
      app = AppHarness(
        extraOverrides: [
          enabledLanguagesProvider.overrideWithValue(const ['es']),
        ],
      );
      app.localeStorage.languageCode = 'en';

      await open(tester);

      expect(app.container.read(localeProvider), 'es');
      expect(
        find.text('Por ahora MoneyMap está solo en español.'),
        findsOneWidget,
      );
    });

    testWidgets('RF-13 the theme and the accent apply and are saved', (
      tester,
    ) async {
      await open(tester);

      await tapVisible(tester, find.text('Oscuro'));
      await tapVisible(
        tester,
        find.byKey(const Key('personalization_accent_#7C3AED')),
      );

      expect(app.container.read(themeModeProvider), ThemeMode.dark);
      expect(app.preferences.saved.theme, AppThemePreference.dark);
      expect(app.preferences.saved.accentColor, '#7C3AED');
    });

    testWidgets('RF-14 a failed save goes back and says so', (tester) async {
      await open(tester);
      app.preferences.failNext = true;

      await tapVisible(tester, find.text('Oscuro'));

      expect(app.container.read(themeModeProvider), ThemeMode.system);
      expect(
        find.text('No pudimos guardar el cambio. Intenta de nuevo'),
        findsOneWidget,
      );
    });

    testWidgets('RF-15 RF-16 private mode and the first day of the week', (
      tester,
    ) async {
      await open(tester);

      await tapVisible(
        tester,
        find.byKey(const Key('personalization_private')),
      );
      await tapVisible(tester, find.text('Domingo'));

      expect(app.preferences.saved.privateMode, isTrue);
      expect(app.preferences.saved.weekStart, 0);
    });

    testWidgets('explains what the first day of the week is', (tester) async {
      await open(tester);

      expect(find.text('La semana empieza el'), findsOneWidget);
      expect(
        find.text(
          'Define con qué día arranca tu semana. '
          'Se usa en calendarios y resúmenes semanales.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('RF-19 the language applies at once and stays in the phone', (
      tester,
    ) async {
      await open(tester);

      expect(find.text('Idioma'), findsOneWidget);

      await pickLanguage(tester, 'English');

      expect(app.container.read(appLocaleProvider), const Locale('en'));
      expect(app.localeStorage.languageCode, 'en');
    });

    testWidgets('RF-19 a language saved in the phone is used on open', (
      tester,
    ) async {
      app.localeStorage.languageCode = 'en';

      await open(tester);

      expect(app.container.read(localeProvider), 'en');
      expect(app.container.read(appLocaleProvider), const Locale('en'));
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('Idioma'), findsNothing);
    });

    testWidgets('BUG-013 without a choice the app is in Spanish', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await open(tester);

      expect(app.container.read(appLocaleProvider), const Locale('es'));
      expect(find.text('Idioma'), findsOneWidget);
    });

    testWidgets('BUG-013 "Sistema" is saved and follows the phone', (
      tester,
    ) async {
      await open(tester);

      await pickLanguage(tester, 'Sistema');

      expect(app.container.read(appLocaleProvider), isNull);
      expect(app.localeStorage.languageCode, 'system');
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.settingsPersonalization,
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
    });
  });
}
