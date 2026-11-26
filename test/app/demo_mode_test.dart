import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';

void main() {
  testWidgets('demo mode shows the DEMO ribbon', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: demoOverrides(),
        child: const MoneyMapApp(showDemoBanner: true),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Banner), findsOneWidget);
  });

  testWidgets('the regular app has no ribbon', (tester) async {
    await tester.pumpWidget(
      ProviderScope(overrides: demoOverrides(), child: const MoneyMapApp()),
    );
    await tester.pumpAndSettle();

    expect(find.byType(Banner), findsNothing);
  });
}
