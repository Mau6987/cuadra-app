import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../helpers/app_harness.dart';

/// The demo answers, recording each currency asked; the next one can fail
/// or come back with a changed JSON.
class _Forecasts implements ForecastRepository {
  final asked = <String>[];
  bool failNext = false;
  Map<String, dynamic>? answer;

  @override
  Future<Forecast> forecast(String currency, {required int decimals}) async {
    asked.add(currency);
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    final json = answer;
    if (json != null) return Forecast.fromJson(json, decimals: decimals);
    return await const DemoForecastRepository().forecast(
      currency,
      decimals: decimals,
    );
  }
}

/// What the big number says.
String? valueOf(WidgetTester tester) => tester
    .widget<Text>(
      find.descendant(
        of: find.byKey(const Key('forecast_value')),
        matching: find.byType(Text),
      ),
    )
    .data;

void main() {
  late _Forecasts forecasts;
  late AppHarness app;

  setUp(() {
    forecasts = _Forecasts();
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        forecastRepositoryProvider.overrideWithValue(forecasts),
      ],
    );
  });
  tearDown(() => app.dispose());

  Future<void> open(WidgetTester tester, {String? currency}) => app.pump(
    tester,
    location: currency == null
        ? AppRoutes.forecast
        : '${AppRoutes.forecast}?currency=$currency',
  );

  testWidgets('RF-1 the balance in 30 days of the main currency', (
    tester,
  ) async {
    await open(tester);

    expect(forecasts.asked, ['BOB']);
    expect(find.text('Al 20 nov tendrás'), findsOneWidget);
    expect(valueOf(tester), 'Bs 3.000');
    expect(find.text('+Bs 500 vs hoy'), findsOneWidget);
    final footnote = find.text(
      'Estimación con tus promedios · no es una recomendación',
    );
    await tester.scrollUntilVisible(footnote, 100);
    expect(footnote, findsOneWidget);
  });

  testWidgets('RF-1 60 and 90 days show what the API projects', (tester) async {
    await open(tester);

    await tapVisible(tester, find.text('60 d'));
    expect(find.text('Al 20 dic tendrás'), findsOneWidget);
    expect(valueOf(tester), 'Bs 3.500');

    await tapVisible(tester, find.text('90 d'));
    expect(find.text('Al 19 ene tendrás'), findsOneWidget);
    expect(find.text('+Bs 1.500 vs hoy'), findsOneWidget);
  });

  testWidgets('opens in the currency the Map showed', (tester) async {
    await open(tester, currency: 'USD');

    expect(forecasts.asked, ['USD']);
    expect(valueOf(tester), r'$ 520');
  });

  testWidgets('RF-5 shows the assumptions a month each', (tester) async {
    await open(tester);

    await tester.scrollUntilVisible(
      find.byKey(const Key('forecast_assumptions')),
      100,
    );
    expect(find.text('Tienes hoy'), findsOneWidget);
    expect(find.text('Bs 2.500'), findsOneWidget);
    expect(find.text('+Bs 3.000'), findsOneWidget);
    expect(find.text('−Bs 700'), findsOneWidget);
    expect(find.text('−Bs 300'), findsOneWidget);
    expect(find.text('−Bs 1.500'), findsOneWidget);
    expect(find.text('Promedio de tus últimos 3 meses'), findsOneWidget);
  });

  testWidgets('RF-4 and RF-6 say when it goes negative and if data is short', (
    tester,
  ) async {
    forecasts.answer = {
      'currency': 'BOB',
      'balance': '500.00',
      'points': [
        {'days': 30, 'on': '2026-11-20', 'balance': '100.00'},
        {'days': 60, 'on': '2026-12-20', 'balance': '-300.00'},
        {'days': 90, 'on': '2027-01-19', 'balance': '-700.00'},
      ],
      'goes_negative_on': '2026-12-05',
      'limited_history': true,
      'assumptions': {
        'recurring_income': '0.00',
        'recurring_expenses': '0.00',
        'goal_contributions': '0.00',
        'variable_spending': '400.00',
        'history_months': 0,
      },
    };
    await open(tester);

    expect(find.text('Bs −400 vs hoy'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const Key('forecast_limited')),
      100,
    );
    expect(
      find.text('A este ritmo, tu saldo bajaría de cero cerca del 5 dic.'),
      findsOneWidget,
    );
    expect(find.text('Lo que va del mes, llevado a 30 días'), findsOneWidget);
  });

  testWidgets('a failure shows a retry that asks again', (tester) async {
    forecasts.failNext = true;
    await open(tester);

    expect(find.byKey(const Key('forecast_retry')), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('forecast_retry')));

    expect(forecasts.asked, ['BOB', 'BOB']);
    expect(find.byKey(const Key('forecast_value')), findsOneWidget);
  });

  testWidgets('private mode hides the amounts', (tester) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));
    await open(tester);

    expect(find.textContaining('3.000'), findsNothing);
    expect(find.text('Bs 3.000'), findsNothing);
  });

  testWidgets('fits a small phone with large text', (tester) async {
    await app.pump(tester, location: AppRoutes.forecast, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
