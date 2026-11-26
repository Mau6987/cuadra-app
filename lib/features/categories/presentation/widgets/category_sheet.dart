import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';

/// The icons and colors offered for a category.
const _icons = [
  'shopping_cart',
  'restaurant',
  'home',
  'directions_bus',
  'bolt',
  'medical_services',
  'school',
  'movie',
  'subscriptions',
  'shopping_bag',
  'flight',
  'spa',
  'redeem',
  'payments',
  'work',
  'storefront',
  'family_restroom',
  'more_horiz',
];
const _colors = [
  '#3E4BD2',
  '#7C3AED',
  '#2E8A62',
  '#0E7C86',
  '#D25A42',
  '#E2A93C',
  '#6B7280',
];

/// "Nueva categoría", or the edit of [category] with "Borrar" (spec 007,
/// RF-16 and RF-17).
Future<void> showCategorySheet(
  BuildContext context, {
  required CategoryType type,
  TransactionCategory? category,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: _CategorySheet(type: type, category: category),
  ),
);

class _CategorySheet extends ConsumerStatefulWidget {
  const _CategorySheet({required this.type, this.category});

  final CategoryType type;
  final TransactionCategory? category;

  @override
  ConsumerState<_CategorySheet> createState() => _CategorySheetState();
}

class _CategorySheetState extends ConsumerState<_CategorySheet> {
  late String _name = widget.category?.name ?? '';
  late CategoryType _type = widget.category?.type ?? widget.type;
  late String _group = widget.category?.moneyFlowGroup ?? 'needs';
  late String _icon = widget.category?.icon ?? _icons.first;
  late String _color = widget.category?.color ?? _colors.first;
  bool _busy = false;
  String? _errorCode;

  CategoriesRepository get _repository =>
      ref.read(categoriesRepositoryProvider);

  Future<void> _run(Future<void> Function() write) async {
    setState(() {
      _busy = true;
      _errorCode = null;
    });
    try {
      await write();
      ref.invalidate(categoriesProvider);
      if (mounted) Navigator.of(context).pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _errorCode = error.code;
        });
      }
    }
  }

  Future<void> _save() {
    final draft = CategoryDraft(
      name: _name,
      type: _type,
      icon: _icon,
      color: _color,
      moneyFlowGroup: _type == CategoryType.expense ? _group : null,
    );
    final category = widget.category;
    return _run(
      () => category == null
          ? _repository.create(draft)
          : _repository.update(category.id, draft),
    );
  }

  /// RF-17: its movements stay, as "Sin categoría".
  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.categoriesDeleteTitle(widget.category!.name)),
        content: Text(l10n.categoriesDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('category_delete_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.categoriesDelete),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await _run(() => _repository.delete(widget.category!.id));
    }
  }

  /// BUG-010 and BUG-011: letters or digits, and no emojis (the category
  /// already has its icon). Null while it is fine or still empty.
  String? _nameError(AppLocalizations l10n) {
    final name = _name.trim();
    if (name.isEmpty) return null;
    if (!NameRules.hasText(name)) return l10n.nameNeedsText;
    if (NameRules.hasEmoji(name)) return l10n.categoriesErrorEmoji;
    return null;
  }

  String _error(AppLocalizations l10n) => switch (_errorCode) {
    ApiException.categoryNameTaken => l10n.categoriesErrorNameTaken,
    ApiException.categoryTypeInUse => l10n.categoriesErrorTypeInUse,
    ApiException.categoryInUse => l10n.categoriesErrorInUse,
    ApiException.network => l10n.errorNetwork,
    _ => l10n.errorUnknown,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final editing = widget.category != null;
    final nameError = _nameError(l10n);
    // BUG-008: the chosen color shows on the icons and in the preview.
    final tint = categoryColor(context, _color);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              editing ? l10n.categoriesEdit : l10n.categoriesNew,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.categoriesName,
              child: TextFormField(
                key: const Key('category_name'),
                initialValue: _name,
                maxLength: 60,
                onChanged: (v) => setState(() => _name = v),
                decoration: InputDecoration(
                  counterText: '',
                  errorText: nameError,
                  errorMaxLines: 2,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // BUG-008: how the category will look, with its icon and color.
            Row(
              key: const Key('category_preview'),
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: tint.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(categoryIcon(_icon), color: tint, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _name.trim().isEmpty ? l10n.categoriesName : _name.trim(),
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SegmentedChoice<CategoryType>(
              options: [
                SegmentOption(CategoryType.expense, l10n.categoriesExpense),
                SegmentOption(CategoryType.income, l10n.categoriesIncome),
              ],
              selected: _type,
              onChanged: (type) => setState(() => _type = type),
            ),
            // RF-13: an expense is a need or a lifestyle.
            if (_type == CategoryType.expense) ...[
              const SizedBox(height: 12),
              SegmentedChoice<String>(
                options: [
                  SegmentOption('needs', l10n.mapFlowNeeds),
                  SegmentOption('lifestyle', l10n.mapFlowLifestyle),
                ],
                selected: _group,
                onChanged: (group) => setState(() => _group = group),
              ),
            ],
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.categoriesIcon,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final icon in _icons)
                    ChoiceChip(
                      key: Key('category_icon_$icon'),
                      label: Icon(
                        categoryIcon(icon),
                        size: 20,
                        color: icon == _icon ? tint : null,
                      ),
                      selected: icon == _icon,
                      selectedColor: tint.withValues(alpha: 0.18),
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _icon = icon),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.categoriesColor,
              child: Wrap(
                spacing: 10,
                children: [
                  for (final color in _colors)
                    InkWell(
                      key: Key('category_color_$color'),
                      customBorder: const CircleBorder(),
                      onTap: () => setState(() => _color = color),
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: categoryColor(context, color),
                        child: color == _color
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.white,
                              )
                            : null,
                      ),
                    ),
                ],
              ),
            ),
            if (_errorCode != null) ...[
              const SizedBox(height: 12),
              InlineMessage(_error(l10n)),
            ],
            const SizedBox(height: 16),
            PrimaryButton(
              label: l10n.profileSave,
              buttonKey: const Key('category_save'),
              busy: _busy,
              onPressed: _name.trim().isNotEmpty && nameError == null && !_busy
                  ? _save
                  : null,
            ),
            if (editing)
              TextButton(
                key: const Key('category_delete'),
                onPressed: _busy ? null : _delete,
                child: Text(
                  l10n.categoriesDelete,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
