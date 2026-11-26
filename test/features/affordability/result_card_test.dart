import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/affordability/data/demo_affordability_repository.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';
import 'package:moneymap_app/features/affordability/presentation/widgets/affordability_result_card.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

void main() {
  /// The card with the demo's answer for a purchase of [price] bolivianos.
  Future<ProviderContainer> pumpCard(
    WidgetTester tester,
    String price, {
    bool private = false,
    AffordabilityResult? answer,
  }) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    if (private) {
      container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(privateMode: true));
    }
    final result =
        answer ??
        await const DemoAffordabilityRepository().check(
          Money(Decimal.parse(price), 'BOB'),
        );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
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
          home: Scaffold(
            body: SingleChildScrollView(
              child: AffordabilityResultCard(result: result, symbol: 'Bs'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('RF-12 when it fits shows what would be left', (tester) async {
    await pumpCard(tester, '800');

    expect(find.text('Sí te alcanza'), findsOneWidget);
    expect(find.text('Te quedarían Bs 6.060 después de todo'), findsOneWidget);
    expect(find.byKey(const Key('afford_curve')), findsNothing);
  });

  testWidgets('RF-12 shows what is available and where it comes from', (
    tester,
  ) async {
    await pumpCard(tester, '800');

    expect(find.text('Disponible para esta compra'), findsOneWidget);
    expect(find.text('Bs 6.860'), findsOneWidget);
    expect(find.text('Saldo hoy'), findsOneWidget);
    expect(find.text('Bs 6.000'), findsOneWidget);
    expect(find.text('Por pagar'), findsOneWidget);
    expect(find.text('−Bs 1.500'), findsOneWidget);
    expect(find.text('Ahorro planificado'), findsOneWidget);
    expect(find.text('−Bs 0'), findsNWidgets(2));
    expect(find.text('Metas'), findsNWidgets(2));
    expect(find.text('−Bs 300'), findsOneWidget);
    expect(find.text('−Bs 500'), findsOneWidget);
    expect(find.text('Safe to Spend'), findsOneWidget);
    expect(find.text('Bs 4.200'), findsOneWidget);
    expect(find.text('Ingresos que faltan'), findsOneWidget);
    expect(find.text('+Bs 3.000'), findsNWidgets(2));
    expect(find.text('Gasto variable restante'), findsOneWidget);
    expect(find.text('−Bs 340'), findsOneWidget);
  });

  testWidgets('RF-13 when it does not fit says how much is missing', (
    tester,
  ) async {
    await pumpCard(tester, '7000');

    expect(find.text('Todavía no te alcanza'), findsOneWidget);
    expect(find.text('Te faltan Bs 140'), findsOneWidget);
  });

  testWidgets('RF-14 estimates the month from the monthly surplus', (
    tester,
  ) async {
    await pumpCard(tester, '7000');

    expect(find.text('Podrías comprarlo en noviembre 2026'), findsOneWidget);
  });

  testWidgets('RF-15 shows the assumptions and never decides', (tester) async {
    await pumpCard(tester, '7000');

    expect(find.text('Al mes'), findsOneWidget);
    expect(find.text('Te sobran'), findsOneWidget);
    expect(find.text('Bs 1.200'), findsOneWidget);
    expect(find.text('Es una estimación, no un consejo.'), findsOneWidget);
    for (final banned in ['te recomiendo', 'deberías', 'no puedes']) {
      expect(
        find.byWidgetPredicate(
          (w) => w is Text && (w.data ?? '').toLowerCase().contains(banned),
        ),
        findsNothing,
      );
    }
  });

  testWidgets('RF-17 private mode hides the amounts', (tester) async {
    await pumpCard(tester, '7000', private: true);

    expect(find.textContaining('Bs '), findsNothing);
    expect(find.text('Te faltan •••'), findsOneWidget);
    expect(find.text('•••'), findsWidgets);
  });

  testWidgets('RF-13 shows the goals as information, never as payment', (
    tester,
  ) async {
    await pumpCard(tester, '7000');

    expect(find.text('Si lo pagaras con tus metas:'), findsOneWidget);
    expect(find.text('Fondo de emergencia'), findsOneWidget);
    expect(find.text('Bs 140'), findsOneWidget);
    expect(find.text('Se atrasa 1 mes'), findsOneWidget);
    expect(find.text('Todavía no te alcanza'), findsOneWidget);
  });

  testWidgets('RF-14 draws the savings curve to the estimated month', (
    tester,
  ) async {
    final now = DateTime.now();
    await pumpCard(
      tester,
      '0',
      answer: AffordabilityResult(
        verdict: AffordabilityVerdict.notYet,
        amount: Money(Decimal.parse('5000'), 'BOB'),
        safeToSpend: Money(Decimal.parse('500'), 'BOB'),
        breakdown: AffordabilityBreakdown(
          currentBalance: Money(Decimal.parse('1000'), 'BOB'),
          pendingRecurring: Money(Decimal.parse('300'), 'BOB'),
          plannedSavings: Money(Decimal.parse('0'), 'BOB'),
          goalContributions: Money(Decimal.parse('200'), 'BOB'),
        ),
        incomeInPeriod: Money(Decimal.parse('3000'), 'BOB'),
        remainingVariableSpending: Money(Decimal.parse('340'), 'BOB'),
        available: Money(Decimal.parse('3160'), 'BOB'),
        availableAfter: Money(Decimal.parse('-1840'), 'BOB'),
        goalImpacts: const [],
        estimatedOn: DateTime(now.year, now.month + 3),
        projection: [
          AffordabilityProjectionPoint(
            on: DateTime(now.year, now.month),
            balance: Money(Decimal.parse('1000'), 'BOB'),
          ),
          AffordabilityProjectionPoint(
            on: DateTime(now.year, now.month + 1),
            balance: Money(Decimal.parse('2500'), 'BOB'),
          ),
          AffordabilityProjectionPoint(
            on: DateTime(now.year, now.month + 2),
            balance: Money(Decimal.parse('4000'), 'BOB'),
          ),
          AffordabilityProjectionPoint(
            on: DateTime(now.year, now.month + 3),
            balance: Money(Decimal.parse('5000'), 'BOB'),
          ),
        ],
        periodStartsOn: DateTime(now.year, now.month),
        periodEndsOn: DateTime(now.year, now.month + 1, 0),
        monthlyIncome: Money(Decimal.parse('3000'), 'BOB'),
        monthlyExpenses: Money(Decimal.parse('1300'), 'BOB'),
        monthlyGoals: Money(Decimal.parse('500'), 'BOB'),
        monthlyPlannedSavings: Money(Decimal.parse('0'), 'BOB'),
        monthlySurplus: Money(Decimal.parse('1200'), 'BOB'),
        limitedHistory: false,
      ),
    );

    expect(find.byKey(const Key('afford_curve')), findsOneWidget);
    expect(find.text('Tu ahorro'), findsOneWidget);
    expect(find.text('Precio'), findsOneWidget);
    expect(find.text('Hoy'), findsOneWidget);
  });
}
