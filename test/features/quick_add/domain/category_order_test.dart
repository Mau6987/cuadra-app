import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/quick_add/domain/category_order.dart';

TransactionCategory _category(String id) => TransactionCategory(
  id: id,
  name: id,
  type: CategoryType.expense,
  icon: '',
  color: '',
);

void main() {
  final categories = [
    for (final id in ['food', 'transport', 'home', 'health', 'fun', 'clothes'])
      _category(id),
  ];

  test('MM-176 the most used go first; ties keep the order of the API', () {
    final uses = countUses(['clothes', 'clothes', 'health', null]);

    expect(byUse(categories, uses).map((c) => c.id), [
      'clothes',
      'health',
      'food',
      'transport',
      'home',
      'fun',
    ]);
  });

  test('without history the order of the API stays', () {
    expect(byUse(categories, const {}).map((c) => c.id), [
      for (final c in categories) c.id,
    ]);
  });

  test('MM-179 four show before "Más", plus the picked one if lower', () {
    expect(
      visibleCategories(categories, null, expanded: false).map((c) => c.id),
      ['food', 'transport', 'home', 'health'],
    );
    expect(
      visibleCategories(
        categories,
        'clothes',
        expanded: false,
      ).map((c) => c.id),
      ['food', 'transport', 'home', 'health', 'clothes'],
    );
    expect(visibleCategories(categories, 'home', expanded: true), categories);
  });
}
