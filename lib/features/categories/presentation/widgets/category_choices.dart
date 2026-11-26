import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/quick_add/domain/category_order.dart';
import 'package:moneymap_app/features/quick_add/presentation/category_uses_provider.dart';

/// The chips to pick a category in a form (MM-179): the four most used,
/// the picked one if it is further down, and "Más (n)" with the rest, so
/// the form does not open with every category at once.
class CategoryChoices extends ConsumerStatefulWidget {
  const CategoryChoices({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    required this.keyPrefix,
    super.key,
  });

  final List<TransactionCategory> categories;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  /// Each chip's key is `<keyPrefix>_<id>`; "Más" is `<keyPrefix>_more`.
  final String keyPrefix;

  @override
  ConsumerState<CategoryChoices> createState() => _CategoryChoicesState();
}

class _CategoryChoicesState extends ConsumerState<CategoryChoices> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ordered = byUse(
      widget.categories,
      ref.watch(categoryUsesProvider).value ?? const {},
    );
    final shown = visibleCategories(
      ordered,
      widget.selectedId,
      expanded: _expanded,
    );
    final hidden =
        ordered.length -
        visibleCategories(ordered, widget.selectedId, expanded: false).length;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final category in shown)
          ChoiceChip(
            key: Key('${widget.keyPrefix}_${category.id}'),
            avatar: Icon(
              categoryIcon(category.icon),
              size: 18,
              color: categoryColor(context, category.color),
            ),
            label: Text(l10n.category(category.name)),
            selected: category.id == widget.selectedId,
            onSelected: (_) => widget.onSelected(category.id),
          ),
        if (_expanded || hidden > 0)
          ActionChip(
            key: Key('${widget.keyPrefix}_more'),
            avatar: Icon(_expanded ? Icons.expand_less : Icons.more_horiz),
            label: Text(
              _expanded ? l10n.categoriesFewer : l10n.categoriesMore(hidden),
            ),
            onPressed: () => setState(() => _expanded = !_expanded),
          ),
      ],
    );
  }
}
