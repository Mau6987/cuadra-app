import 'package:moneymap_app/features/categories/domain/category.dart';

/// [categories] with the most used in [uses] first (MM-176): a tie, or a
/// category never used, keeps the order of the API. Quick Add shows the
/// first four and "Más" with the rest.
List<TransactionCategory> byUse(
  List<TransactionCategory> categories,
  Map<String, int> uses,
) {
  final indexed =
      [for (var i = 0; i < categories.length; i++) (i, categories[i])]
        ..sort((a, b) {
          final byCount = (uses[b.$2.id] ?? 0).compareTo(uses[a.$2.id] ?? 0);
          return byCount != 0 ? byCount : a.$1.compareTo(b.$1);
        });
  return [for (final (_, category) in indexed) category];
}

/// How many times each category shows in [categoryIds].
Map<String, int> countUses(Iterable<String?> categoryIds) {
  final uses = <String, int>{};
  for (final id in categoryIds) {
    if (id != null) uses[id] = (uses[id] ?? 0) + 1;
  }
  return uses;
}

/// How many categories a picker shows before "Más" (MM-176, MM-179).
const topCategories = 4;

/// The ones seen without opening "Más": the first [topCategories] of
/// [ordered] and, if [selectedId] is further down, that one too, so the
/// pick always shows marked. [expanded] shows them all.
List<TransactionCategory> visibleCategories(
  List<TransactionCategory> ordered,
  String? selectedId, {
  required bool expanded,
}) {
  if (expanded) return ordered;
  final top = ordered.take(topCategories).toList();
  final selected = ordered.where((c) => c.id == selectedId).firstOrNull;
  return selected != null && !top.contains(selected) ? [...top, selected] : top;
}
