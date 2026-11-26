import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// How many categories fit in the row before "Más".
const _inRow = 4;

/// The mockup's row of categories: the first four of the type and "Más"
/// with the rest. The one picked shows filled, even if it came from "Más".
class CategoryStrip extends StatelessWidget {
  const CategoryStrip({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
    required this.selectedColor,
    super.key,
  });

  final List<TransactionCategory> categories;
  final String? selectedId;
  final ValueChanged<String> onSelected;

  /// Coral for an expense, green for an income, as the kind's segment.
  final Color selectedColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final picked = categories.where((c) => c.id == selectedId).firstOrNull;
    final row = categories.take(_inRow).toList();
    if (picked != null && !row.contains(picked)) row[row.length - 1] = picked;
    return Semantics(
      container: true,
      label: l10n.quickAddCategory,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final category in row)
            Expanded(
              child: _Tile(
                key: Key('category_${category.id}'),
                label: l10n.category(category.name),
                icon: categoryIcon(category.icon),
                color: categoryColor(context, category.color),
                selected: category.id == selectedId,
                selectedColor: selectedColor,
                onTap: () => onSelected(category.id),
              ),
            ),
          if (categories.length > _inRow)
            Expanded(
              child: _Tile(
                key: const Key('category_more'),
                label: l10n.quickAddMoreCategories,
                icon: Icons.more_horiz,
                color: context.moneyMapColors.mutedText,
                selected: false,
                selectedColor: selectedColor,
                onTap: () async {
                  final id = await _pickFromAll(context, categories);
                  if (id != null) onSelected(id);
                },
              ),
            ),
        ],
      ),
    );
  }
}

Future<String?> _pickFromAll(
  BuildContext context,
  List<TransactionCategory> categories,
) => showModalBottomSheet<String>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  builder: (context) => SafeArea(
    child: ListView(
      shrinkWrap: true,
      children: [
        for (final category in categories)
          ListTile(
            key: Key('category_option_${category.id}'),
            leading: Icon(
              categoryIcon(category.icon),
              color: categoryColor(context, category.color),
            ),
            title: Text(AppLocalizations.of(context).category(category.name)),
            onTap: () => Navigator.of(context).pop(category.id),
          ),
      ],
    ),
  ),
);

class _Tile extends StatelessWidget {
  const _Tile({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
    super.key,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final key = this.key;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      // The key's name, so Maestro finds the category by id.
      identifier: key is ValueKey<String> ? key.value : null,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Column(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: selected
                      ? selectedColor
                      : color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  icon,
                  size: 22,
                  color: selected ? Colors.white : color,
                ),
              ),
              const SizedBox(height: 6),
              // One line that shrinks to fit: "Suscripciones" broke as
              // "Suscripcion / es" in two lines (MM-181).
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  // The default ink, not the muted one: on the blue end
                  // of the background the muted label could not be read.
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
