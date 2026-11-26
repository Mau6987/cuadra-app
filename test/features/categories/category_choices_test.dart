import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/widgets/category_choices.dart';
import 'package:moneymap_app/features/quick_add/presentation/category_uses_provider.dart';

void main() {
  final categories = [
    for (final id in ['food', 'transport', 'home', 'health', 'fun', 'clothes'])
      TransactionCategory(
        id: id,
        name: id,
        type: CategoryType.expense,
        icon: '',
        color: '',
      ),
  ];

  Future<List<String>> pump(
    WidgetTester tester, {
    Map<String, int> uses = const {},
    ValueChanged<String>? onSelected,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [categoryUsesProvider.overrideWith((ref) async => uses)],
        child: MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: CategoryChoices(
              categories: categories,
              selectedId: null,
              onSelected: onSelected ?? (_) {},
              keyPrefix: 'cat',
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return [
      for (final c in categories)
        if (find.byKey(Key('cat_${c.id}')).evaluate().isNotEmpty) c.id,
    ];
  }

  testWidgets('MM-179 shows the four most used and "Más" with the rest', (
    tester,
  ) async {
    final shown = await pump(tester, uses: {'clothes': 3, 'fun': 1});

    expect(shown.toSet(), {'clothes', 'fun', 'food', 'transport'});
    expect(find.text('Más (2)'), findsOneWidget);

    await tester.tap(find.byKey(const Key('cat_more')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('cat_home')), findsOneWidget);
    expect(find.byKey(const Key('cat_health')), findsOneWidget);
    expect(find.text('Menos'), findsOneWidget);
  });

  testWidgets('picking one reports its id', (tester) async {
    String? picked;
    await pump(tester, onSelected: (id) => picked = id);

    await tester.tap(find.byKey(const Key('cat_home')));

    expect(picked, 'home');
  });
}
