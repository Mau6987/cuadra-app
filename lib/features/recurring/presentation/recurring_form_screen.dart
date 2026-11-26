import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/categories/presentation/widgets/category_choices.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_error_text.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_providers.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_screen.dart';
import 'package:moneymap_app/features/recurring/presentation/widgets/recurring_receipt_section.dart';

/// A new fixed income or expense of [type], or the edit of [ruleId]
/// (backend spec 002, RF-21, RF-30 and RF-31): what it is, its category,
/// the account it goes to, the amount in that account's currency and how
/// often it repeats.
class RecurringFormScreen extends ConsumerStatefulWidget {
  const RecurringFormScreen({required this.type, this.ruleId, super.key});

  final CategoryType type;
  final String? ruleId;

  @override
  ConsumerState<RecurringFormScreen> createState() =>
      _RecurringFormScreenState();
}

class _RecurringFormScreenState extends ConsumerState<RecurringFormScreen> {
  bool _filled = false;
  String _description = '';
  String _amount = '';
  String? _categoryId;

  /// Its currency; the account is picked when it is paid (BUG-027).
  String? _currency;
  RecurringFrequency _frequency = RecurringFrequency.monthly;
  DateTime? _start;
  bool _submitted = false;
  bool _saving = false;
  String? _errorCode;

  bool get _editing => widget.ruleId != null;

  @override
  void initState() {
    super.initState();
    // BUG-058: the Map keeps the categories loaded; one deleted elsewhere
    // (the web) must not be offered here, so they are asked again.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.invalidate(categoriesProvider);
      }),
    );
  }

  void _fill(RecurringOverview overview) {
    if (_filled) return;
    _filled = true;
    final rule = _editing ? overview.byId(widget.ruleId!) : null;
    if (rule == null) {
      _currency = _currencies(overview).firstOrNull;
      return;
    }
    _description = rule.description;
    _amount = MoneyFormat.number(rule.amount);
    _categoryId = rule.categoryId;
    _currency = rule.currency;
    _frequency = rule.frequency;
  }

  /// Empty, or only symbols or emojis ("-", "🐶"): not a name (BUG-003).
  String? _descriptionError(AppLocalizations l10n) {
    final description = _description.trim();
    if (description.isEmpty) return l10n.recurringErrorDescription;
    if (!NameRules.hasText(description)) return l10n.nameNeedsText;
    return null;
  }

  Future<void> _save(RecurringOverview overview) async {
    final currency = _currency;
    setState(() => _submitted = true);
    if (currency == null || _categoryId == null) return;
    final decimals = overview.catalog.decimalsOf(currency);
    final amount = parseRecurringAmount(_amount, decimals: decimals);
    final l10n = AppLocalizations.of(context);
    if (amount == null || _descriptionError(l10n) != null) return;
    // BUG-012: the same one twice (name, amount, how often and currency)
    // would count twice in "Comprometido"; another amount or frequency is
    // a different one and goes.
    final duplicate = overview.rules.any(
      (r) =>
          r.id != widget.ruleId &&
          r.type == widget.type &&
          r.currency == currency &&
          r.frequency == _frequency &&
          r.amount.amount == amount &&
          r.description.trim().toLowerCase() ==
              _description.trim().toLowerCase(),
    );
    if (duplicate) {
      setState(() => _errorCode = ApiException.recurringDuplicate);
      return;
    }
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    final draft = RecurringDraft(
      accountId: _editing ? overview.byId(widget.ruleId!)?.accountId : null,
      categoryId: _categoryId!,
      amount: Money(amount, currency, decimals: decimals),
      description: _description,
      frequency: _frequency,
      startDate: _start,
    );
    final actions = ref.read(recurringActionsProvider.notifier);
    try {
      await (_editing
          ? actions.edit(overview.byId(widget.ruleId!)!, draft)
          : actions.create(draft));
      if (mounted) context.pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorCode = error.code;
        });
      }
    }
  }

  /// RF-31: asks first; the movements it registered stay.
  Future<void> _delete(RecurringRule rule) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.recurringDeleteTitle(rule.description)),
        content: Text(l10n.recurringDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('recurring_delete_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.movementDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(recurringActionsProvider.notifier).delete(rule.id);
      router.pop();
    } on ApiException catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text(recurringErrorText(l10n, error))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(recurringOverviewProvider);
    if (overview case AsyncData(:final value)) _fill(value);
    final income = widget.type == CategoryType.income;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: _editing
                    ? l10n.recurringEditTitle
                    : income
                    ? l10n.recurringNewIncome
                    : l10n.recurringNewExpense,
                backKey: const Key('recurring_form_back'),
              ),
              const SizedBox(height: 16),
              ...switch (overview) {
                AsyncData(:final value)
                    when _editing && value.byId(widget.ruleId!) == null =>
                  [Text(l10n.recurringNotFound, textAlign: TextAlign.center)],
                AsyncData(:final value) when value.accounts.isEmpty => [
                  Text(l10n.quickAddNoAccounts, textAlign: TextAlign.center),
                ],
                AsyncData(:final value) => _fields(context, value),
                AsyncError(:final error) => [
                  RetryCard(
                    message: recurringErrorText(l10n, error),
                    onRetry: () => ref.invalidate(recurringOverviewProvider),
                  ),
                ],
                _ => const [LoadingBlock()],
              },
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _fields(BuildContext context, RecurringOverview overview) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final currency = _currency;
    final decimals = currency == null
        ? 2
        : overview.catalog.decimalsOf(currency);
    final amountValid =
        parseRecurringAmount(_amount, decimals: decimals) != null;
    final categories = overview.categories
        .where((c) => c.type == widget.type)
        .toList();
    final today = ref.watch(clockProvider)();
    final rule = _editing ? overview.byId(widget.ruleId!) : null;
    return [
      GlassCard(
        radius: 26,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: l10n.recurringDescription,
              child: TextFormField(
                key: const Key('recurring_form_description'),
                initialValue: _description,
                maxLength: 120,
                onChanged: (v) => setState(() => _description = v),
                decoration: InputDecoration(
                  counterText: '',
                  hintText: widget.type == CategoryType.income
                      ? l10n.recurringIncomeHint
                      : l10n.recurringExpenseHint,
                  errorText: _submitted ? _descriptionError(l10n) : null,
                ),
              ),
            ),
            const SizedBox(height: 14),
            // BUG-027: no account here; it is picked when it is paid. Only
            // the currency, which does not change on an edit.
            LabeledField(
              label: l10n.recurringCurrency,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final code in _currencies(overview))
                    ChoiceChip(
                      key: Key('recurring_form_currency_$code'),
                      label: Text(code),
                      selected: code == _currency,
                      onSelected: _editing
                          ? null
                          : (_) => setState(() => _currency = code),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.recurringAmount,
              child: AmountField(
                fieldKey: const Key('recurring_form_amount'),
                value: _amount,
                symbol: currency == null
                    ? ''
                    : overview.catalog.labelOf(currency),
                decimals: decimals,
                label: l10n.recurringAmount,
                onChanged: (v) => setState(() => _amount = v),
                errorText: _submitted && !amountValid
                    ? l10n.onboardingAmountZero
                    : null,
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.recurringFrequency,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final f in RecurringFrequency.values)
                    ChoiceChip(
                      key: Key('recurring_form_frequency_${f.name}'),
                      label: Text(recurringFrequencyLabel(l10n, f)),
                      selected: f == _frequency,
                      onSelected: (_) => setState(() => _frequency = f),
                    ),
                ],
              ),
            ),
            if (!_editing) ...[
              const SizedBox(height: 14),
              LabeledField(
                label: l10n.recurringStart,
                child: OutlinedButton.icon(
                  key: const Key('recurring_form_start'),
                  icon: const Icon(Icons.calendar_today_outlined, size: 16),
                  label: Text(
                    _start == null
                        ? l10n.quickAddToday
                        : MaterialLocalizations.of(context)
                              .formatMediumDate(_start!),
                  ),
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _start ?? today,
                      firstDate: DateTime(today.year - 1),
                      lastDate: DateTime(today.year + 2),
                    );
                    if (picked != null) setState(() => _start = picked);
                  },
                ),
              ),
            ],
          ],
        ),
      ),
      const SizedBox(height: 14),
      Semantics(
        header: true,
        child: Text(
          l10n.budgetsCategory,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: colors.mutedText,
          ),
        ),
      ),
      const SizedBox(height: 8),
      CategoryChoices(
        categories: categories,
        selectedId: _categoryId,
        onSelected: (id) => setState(() => _categoryId = id),
        keyPrefix: 'recurring_form_category',
      ),
      if (_submitted && _categoryId == null) ...[
        const SizedBox(height: 6),
        Text(
          l10n.recurringErrorCategory,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      ],
      const SizedBox(height: 12),
      Text(
        l10n.recurringSafeToSpendNote,
        style: TextStyle(fontSize: 12, color: colors.mutedText),
      ),
      if (rule != null && widget.type == CategoryType.expense) ...[
        const SizedBox(height: 14),
        RecurringReceiptSection(rule: rule),
      ],
      if (_errorCode != null) ...[
        const SizedBox(height: 12),
        InlineMessage(
          recurringErrorText(l10n, ApiException(_errorCode!)),
          key: const Key('recurring_form_error'),
        ),
      ],
      const SizedBox(height: 22),
      PrimaryButton(
        label: _editing ? l10n.budgetsSave : l10n.recurringCreate,
        buttonKey: const Key('recurring_form_save'),
        busy: _saving,
        onPressed: _saving ? null : () => _save(overview),
      ),
      if (rule != null) ...[
        const SizedBox(height: 10),
        TextButton.icon(
          key: const Key('recurring_delete'),
          icon: const Icon(Icons.delete_outline),
          label: Text(l10n.recurringDelete),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          onPressed: () => _delete(rule),
        ),
      ],
    ];
  }
}

/// The currencies of the user's accounts, the main one first.
List<String> _currencies(RecurringOverview overview) {
  final codes = overview.accounts.map((a) => a.currency).toSet();
  return [
    ...overview.catalog.pickerOrder.map((c) => c.code).where(codes.contains),
    ...codes.where(
      (c) => overview.catalog.pickerOrder.every((p) => p.code != c),
    ),
  ];
}
