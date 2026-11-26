import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/status/presentation/not_found_screen.dart';

void main() {
  testWidgets('MM-182 a missing screen says so and offers the Map', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('es'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: NotFoundScreen(),
      ),
    );

    expect(find.text('ERROR 404'), findsOneWidget);
    expect(find.text('Esta pantalla no existe'), findsOneWidget);
    expect(find.byKey(const Key('not_found_home')), findsOneWidget);
  });
}
