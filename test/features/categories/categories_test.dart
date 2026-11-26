import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

void main() {
  test('RF-13 RF-16 an expense goes with its group, an income without', () {
    const expense = CategoryDraft(
      name: ' Mascotas ',
      type: CategoryType.expense,
      icon: 'spa',
      color: '#E2A93C',
      moneyFlowGroup: 'lifestyle',
    );
    const income = CategoryDraft(
      name: 'Mesada',
      type: CategoryType.income,
      icon: 'family_restroom',
      color: '#2E8A62',
      moneyFlowGroup: 'lifestyle',
    );

    expect(expense.toJson(), {
      'name': 'Mascotas',
      'type': 'expense',
      'money_flow_group': 'lifestyle',
      'icon': 'spa',
      'color': '#E2A93C',
    });
    expect(income.toJson()['money_flow_group'], isNull);
  });

  test('RF-17 deletes with DELETE /v1/categories/{id}', () async {
    final adapter = RoutedStubAdapter({
      'DELETE /v1/categories/c1': (204, null),
    });

    await DioCategoriesRepository(stubDio(adapter)).delete('c1');

    expect(adapter.requests.single.method, 'DELETE');
  });

  group('screen', () {
    late DemoCategoriesRepository categories;
    late AppHarness app;

    setUp(() {
      categories = DemoCategoriesRepository();
      app = AppHarness(
        extraOverrides: [
          categoriesRepositoryProvider.overrideWithValue(categories),
        ],
      );
    });
    tearDown(() => app.dispose());

    Future<void> open(WidgetTester tester) =>
        app.pump(tester, location: AppRoutes.settingsCategories);

    testWidgets('RF-13 RF-14 expenses by group, incomes apart', (tester) async {
      await open(tester);

      expect(find.text('Necesidades'), findsOneWidget);
      expect(find.text('Estilo de vida'), findsOneWidget);
      expect(find.text('Comida'), findsOneWidget);
      expect(find.text('Salario'), findsNothing);

      await tapVisible(tester, find.text('Ingresos'));

      expect(find.text('Salario'), findsOneWidget);
      expect(find.text('Comida'), findsNothing);
    });

    testWidgets('RF-16 creates a category and lists it', (tester) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('categories_new')));

      await tester.enterText(
        find.byKey(const Key('category_name')),
        'Mascotas',
      );
      await tapVisible(tester, find.text('Estilo de vida').last);
      await tapVisible(tester, find.byKey(const Key('category_save')));

      final saved = categories.rows.last;
      expect(saved.name, 'Mascotas');
      expect(saved.moneyFlowGroup, 'lifestyle');
      expect(find.text('Mascotas'), findsOneWidget);
    });

    testWidgets('RF-16 a repeated name is explained and the sheet stays', (
      tester,
    ) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('categories_new')));

      await tester.enterText(find.byKey(const Key('category_name')), 'comida');
      await tapVisible(tester, find.byKey(const Key('category_save')));

      expect(
        find.text('Ya tienes una categoría con ese nombre'),
        findsOneWidget,
      );
    });

    testWidgets('RF-17 deleting asks first and says movements stay', (
      tester,
    ) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('category_c-fun')));
      await tapVisible(tester, find.byKey(const Key('category_delete')));

      expect(find.textContaining('"Sin categoría"'), findsOneWidget);
      await tapVisible(
        tester,
        find.byKey(const Key('category_delete_confirm')),
      );

      expect(categories.rows.any((c) => c.id == 'c-fun'), isFalse);
      expect(find.text('Ocio'), findsNothing);
    });

    testWidgets('BUG-009 moving a category to Estilo de vida is saved', (
      tester,
    ) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('category_c-food')));
      // Back and forth, as QA did: what is selected when saving counts.
      await tapVisible(tester, find.text('Estilo de vida').last);
      await tapVisible(tester, find.text('Necesidades').last);
      await tapVisible(tester, find.text('Estilo de vida').last);
      await tapVisible(tester, find.byKey(const Key('category_save')));

      final saved = categories.rows.firstWhere((c) => c.id == 'c-food');
      expect(saved.moneyFlowGroup, 'lifestyle');
    });

    for (final name in ['zapatos 👟', '🐶']) {
      testWidgets('BUG-010 and BUG-011 "$name" is not a category name', (
        tester,
      ) async {
        await open(tester);
        await tapVisible(tester, find.byKey(const Key('categories_new')));
        await tester.enterText(find.byKey(const Key('category_name')), name);
        await tester.pump();

        expect(isEnabled(tester, const Key('category_save')), isFalse);
      });
    }

    testWidgets('BUG-008 the preview takes the chosen color', (tester) async {
      await open(tester);
      await tapVisible(tester, find.byKey(const Key('categories_new')));
      await tapVisible(tester, find.byKey(const Key('category_color_#7C3AED')));

      final icon = tester.widget<Icon>(
        find.descendant(
          of: find.byKey(const Key('category_preview')),
          matching: find.byType(Icon),
        ),
      );
      expect(icon.color, const Color(0xFF7C3AED));
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(
        tester,
        location: AppRoutes.settingsCategories,
        textScale: 2,
      );

      expect(tester.takeException(), isNull);
    });
  });
}
