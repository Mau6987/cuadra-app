import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/presentation/movement_edit.dart';

/// The rows of the detail: category, account, day, description, amount.
class MovementFields extends StatelessWidget {
  const MovementFields({
    required this.movement,
    required this.edit,
    required this.overview,
    required this.categories,
    required this.onChanged,
    super.key,
  });

  final Movement movement;
  final MovementEdit edit;
  final AccountsOverview overview;
  final List<TransactionCategory> categories;
  final ValueChanged<MovementEdit> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final type = movement.kind == MovementKind.income
        ? CategoryType.income
        : CategoryType.expense;
    // RF-6: only accounts in the movement's currency.
    final accounts = overview.accounts
        .where((a) => a.currency == movement.amount.currency)
        .toList();
    final ofType = categories.where((c) => c.type == type).toList();
    return GlassCard(
      radius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LabeledField(
            label: l10n.quickAddCategory,
            child: DropdownButtonFormField<String>(
              key: const Key('movement_category'),
              initialValue: ofType.any((c) => c.id == edit.categoryId)
                  ? edit.categoryId
                  : null,
              isExpanded: true,
              items: [
                for (final c in ofType)
                  DropdownMenuItem(
                    value: c.id,
                    child: Text(l10n.category(c.name)),
                  ),
              ],
              onChanged: (id) => onChanged(edit.copyWith(categoryId: id)),
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: l10n.movementAccount,
            child: DropdownButtonFormField<String>(
              key: const Key('movement_account'),
              initialValue: accounts.any((a) => a.id == edit.accountId)
                  ? edit.accountId
                  : null,
              isExpanded: true,
              items: [
                for (final a in accounts)
                  DropdownMenuItem(
                    key: Key('movement_account_${a.id}'),
                    value: a.id,
                    child: Text(a.name),
                  ),
              ],
              onChanged: (id) => onChanged(edit.copyWith(accountId: id)),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.movementOtherCurrency,
            style: TextStyle(
              fontSize: 12,
              color: context.moneyMapColors.mutedText,
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: l10n.movementDate,
            child: OutlinedButton.icon(
              key: const Key('movement_date'),
              icon: const Icon(Icons.calendar_today_outlined, size: 16),
              label: Text(
                MaterialLocalizations.of(context)
                    .formatMediumDate(edit.occurredOn),
              ),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: edit.occurredOn,
                  firstDate: DateTime(edit.occurredOn.year - 2),
                  lastDate: DateTime(edit.occurredOn.year + 1, 12, 31),
                );
                if (picked != null) {
                  onChanged(edit.copyWith(occurredOn: picked));
                }
              },
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: l10n.movementDescription,
            child: TextFormField(
              key: const Key('movement_description'),
              initialValue: edit.description,
              maxLength: DescriptionRules.maxLength,
              decoration: InputDecoration(
                counterText: '',
                errorText: switch (DescriptionRules.problem(edit.description)) {
                  DescriptionProblem.noText => l10n.movementDescriptionText,
                  DescriptionProblem.tooLong => l10n.descriptionTooLong,
                  null => null,
                },
                errorMaxLines: 2,
              ),
              onChanged: (text) => onChanged(edit.copyWith(description: text)),
            ),
          ),
          const SizedBox(height: 14),
          LabeledField(
            label: l10n.movementAmount,
            child: AmountField(
              fieldKey: const Key('movement_amount'),
              value: edit.amountText,
              symbol: overview.catalog.labelOf(movement.amount.currency),
              decimals: edit.decimals,
              label: l10n.movementAmount,
              onChanged: (text) => onChanged(edit.copyWith(amountText: text)),
              errorText: edit.isValid ? null : l10n.accountsErrorAmount,
            ),
          ),
        ],
      ),
    );
  }
}
