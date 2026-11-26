import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

import '../helpers/app_harness.dart';

void main() {
  late AppHarness app;

  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  testWidgets('the login sits on the glass ground, never on black', (
    tester,
  ) async {
    await app.pump(tester);

    expect(find.byType(GlassBackground), findsWidgets);
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    final context = tester.element(find.byType(Scaffold).first);
    // The scaffold is clear on purpose: the ground shows through it.
    expect(
      scaffold.backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      Colors.transparent,
    );
  });

  testWidgets('the Map sits on the glass ground too', (tester) async {
    await app.pump(tester, location: AppRoutes.home);

    expect(find.byType(GlassBackground), findsWidgets);
  });
}
