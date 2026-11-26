import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/money_story/data/demo_money_story_repository.dart';
import 'package:moneymap_app/features/money_story/data/money_story_repository.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

import '../../helpers/app_harness.dart';

/// The demo story, with one load that can fail.
class _Stories extends DemoMoneyStoryRepository {
  _Stories({super.empty});

  bool failNext = false;

  @override
  Future<MoneyStoryMonth> latest(CurrencyCatalog catalog) {
    if (failNext) {
      failNext = false;
      throw const ApiException(ApiException.network);
    }
    return super.latest(catalog);
  }
}

void main() {
  late _Stories stories;
  late AppHarness app;

  void setUpWith({bool empty = false}) {
    stories = _Stories(empty: empty);
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        moneyStoryRepositoryProvider.overrideWithValue(stories),
      ],
    );
    addTearDown(app.dispose);
  }

  Future<void> open(WidgetTester tester, {double textScale = 1}) =>
      app.pump(tester, location: AppRoutes.moneyStory, textScale: textScale);

  testWidgets('RF-1 shows the month with income, expenses and savings', (
    tester,
  ) async {
    setUpWith();
    await open(tester);

    expect(find.text('Septiembre 2026'), findsOneWidget);
    expect(find.text('27 %'), findsOneWidget);
    expect(find.text('Bs 12.000'), findsOneWidget);
    expect(find.text('Bs 8.760'), findsOneWidget);
    expect(find.text('Bs 3.240'), findsOneWidget);
  });

  testWidgets('RF-2 compares with the month before', (tester) async {
    setUpWith();
    await open(tester);

    expect(find.text('VS. AGOSTO'), findsOneWidget);
    expect(find.text('= igual'), findsOneWidget);
    expect(find.text('↓ Bs 240'), findsOneWidget);
    expect(find.text('↑ Bs 240'), findsOneWidget);
    expect(
      find.text('Mayor gasto en el mes anterior · Comida'),
      findsOneWidget,
    );
  });

  testWidgets('RF-4 RF-5 writes the sentences from the ARB, never judging', (
    tester,
  ) async {
    setUpWith();
    await open(tester);
    await tester.scrollUntilVisible(
      find.byKey(const Key('story_highlights')),
      200,
      scrollable: find.byType(Scrollable).first,
    );

    expect(
      find.text('En septiembre entraron Bs 12.000 y salieron Bs 8.760.'),
      findsOneWidget,
    );
    expect(
      find.text('Ahorraste Bs 3.240: el 27 % de lo que entró.'),
      findsOneWidget,
    );
    expect(find.text('Ahorraste Bs 240 más que en agosto.'), findsOneWidget);
    expect(find.textContaining('malgast'), findsNothing);
  });

  testWidgets('RF-3 RF-6 another currency, its first month, not added', (
    tester,
  ) async {
    setUpWith();
    await open(tester);

    await tapVisible(tester, find.text('USD'));

    expect(find.byKey(const Key('story_first_month')), findsOneWidget);
    expect(find.byKey(const Key('story_comparison')), findsNothing);
    expect(find.text(r'$ 800'), findsOneWidget);
    expect(find.text('Bs 12.000'), findsNothing);
  });

  testWidgets('private mode hides every amount', (tester) async {
    setUpWith();
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));
    await open(tester);

    expect(find.textContaining('Bs '), findsNothing);
    expect(find.text('—'), findsOneWidget);
  });

  testWidgets('before the first closed month it says when it comes', (
    tester,
  ) async {
    setUpWith(empty: true);
    await open(tester);

    expect(find.byKey(const Key('story_empty')), findsOneWidget);
  });

  testWidgets('a failed load offers to retry', (tester) async {
    setUpWith();
    stories.failNext = true;
    await open(tester);
    expect(find.text('Sin conexión'), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('story_retry')));

    expect(find.text('Septiembre 2026'), findsOneWidget);
  });

  testWidgets('renders without overflow at 200 % text', (tester) async {
    setUpWith();
    await open(tester, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
