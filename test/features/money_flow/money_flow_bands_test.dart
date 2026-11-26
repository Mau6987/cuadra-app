import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_bands.dart';

void main() {
  Future<List<String>> pump(
    WidgetTester tester, {
    double textScale = 1,
    List<String>? taps,
  }) async {
    final tapped = taps ?? <String>[];
    MoneyFlowItem item(String id, String amount, double share) => MoneyFlowItem(
      key: Key(id),
      title: id,
      amount: Money.fromApi(amount, 'BOB'),
      share: share,
      color: Colors.indigo,
      icon: Icons.circle_outlined,
      onTap: () => tapped.add(id),
    );
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: AppTheme.light(),
          locale: const Locale('es', 'BO'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
            child: Scaffold(
              body: SingleChildScrollView(
                child: MoneyFlowBands(
                  label: 'Bs',
                  income: Colors.black,
                  items: [
                    item('needs', '900.00', 0.9),
                    item('lifestyle', '100.00', 0.1),
                    item('goals', '0.00', 0),
                    item('available', '0.00', 0),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    return tapped;
  }

  testWidgets('a band is as tall as its share, never thinner than its node', (
    tester,
  ) async {
    await pump(tester);

    final needs = tester.getSize(find.byKey(const Key('needs'))).height;
    final goals = tester.getSize(find.byKey(const Key('goals'))).height;
    final available = tester.getSize(find.byKey(const Key('available')));
    expect(needs, greaterThan(goals * 2));
    expect(goals, greaterThanOrEqualTo(48));
    expect(available.height, goals);
  });

  testWidgets('a tap on a node runs its action', (tester) async {
    final taps = await pump(tester);

    await tester.tap(find.byKey(const Key('goals')));

    expect(taps, ['goals']);
  });

  testWidgets('fits at 200 % text', (tester) async {
    await pump(tester, textScale: 2);

    expect(tester.takeException(), isNull);
  });
}
