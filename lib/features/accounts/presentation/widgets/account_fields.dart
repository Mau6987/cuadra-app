import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/domain/account_validation.dart';
import 'package:moneymap_app/features/accounts/presentation/account_form_controller.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';

/// The fields of "Nueva cuenta": name, current balance and currency, plus
/// the last four and the bank of a card. Editing keeps name and currency:
/// the balance belongs to the movements.
class AccountFields extends StatelessWidget {
  const AccountFields({
    required this.form,
    required this.controller,
    super.key,
  });

  final AccountFormState form;
  final AccountFormController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = form.currency!;
    final card = form.type == AccountType.card;
    return GlassCard(
      radius: 26,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LabeledField(
            label: l10n.accountsName,
            child: TextFormField(
              key: const Key('account_form_name'),
              initialValue: form.name,
              maxLength: accountNameMaxLength,
              textCapitalization: TextCapitalization.sentences,
              onChanged: controller.setName,
              decoration: InputDecoration(
                counterText: '',
                hintText: card
                    ? l10n.accountsNameHintCard
                    : l10n.accountsNameHintCash,
                errorText: form.submitted
                    ? _nameError(l10n, form.nameError)
                    : null,
              ),
            ),
          ),
          const SizedBox(height: 14),
          if (!form.isEdit) ...[
            LabeledField(
              label: l10n.accountsBalance,
              child: AmountField(
                fieldKey: const Key('account_form_balance'),
                value: form.balanceText,
                symbol: form.catalog!.labelOf(currency.code),
                decimals: currency.decimals,
                label: l10n.accountsBalance,
                onChanged: controller.setBalance,
                errorText: form.submitted && form.openingBalance == null
                    ? l10n.accountsErrorAmount
                    : null,
              ),
            ),
            const SizedBox(height: 14),
          ],
          LabeledField(
            label: l10n.accountsCurrency,
            child: _CurrencyTile(form: form, controller: controller),
          ),
          if (form.isEdit) ...[
            const SizedBox(height: 8),
            Text(
              l10n.accountsCurrencyHint,
              style: TextStyle(
                fontSize: 12,
                color: context.moneyMapColors.mutedText,
              ),
            ),
          ],
          if (card && !form.isEdit) ...[
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.accountsLast4,
              child: TextFormField(
                key: const Key('account_form_last4'),
                initialValue: form.last4,
                keyboardType: TextInputType.number,
                maxLength: 4,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                onChanged: controller.setLast4,
                decoration: InputDecoration(
                  counterText: '',
                  hintText: '4242',
                  errorText: form.submitted && form.last4Error != null
                      ? l10n.accountsErrorLast4
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _BankField(form: form, controller: controller),
          ],
        ],
      ),
    );
  }

  String? _nameError(AppLocalizations l10n, AccountNameError? error) =>
      switch (error) {
        AccountNameError.empty => l10n.accountsErrorNameEmpty,
        AccountNameError.tooLong => l10n.accountsErrorNameTooLong,
        null => null,
      };
}

class _CurrencyTile extends StatelessWidget {
  const _CurrencyTile({required this.form, required this.controller});

  final AccountFormState form;
  final AccountFormController controller;

  @override
  Widget build(BuildContext context) {
    final currency = form.currency!;
    return Semantics(
      button: true,
      label:
          '${AppLocalizations.of(context).accountsCurrency}: ${currency.name}',
      excludeSemantics: true,
      child: InkWell(
        key: const Key('account_form_currency'),
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          final picked = await pickCurrency(
            context,
            form.catalog!,
            selected: currency.code,
          );
          if (picked != null) controller.setCurrency(picked);
        },
        child: InputDecorator(
          decoration: const InputDecoration(
            suffixIcon: Icon(Icons.expand_more),
          ),
          child: Text(
            '${currency.code} · ${currency.name}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}

/// The banks of the currency's country; a card can also go without one.
class _BankField extends ConsumerWidget {
  const _BankField({required this.form, required this.controller});

  final AccountFormState form;
  final AccountFormController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final banks = ref.watch(institutionsProvider(form.currency!.code)).value;
    if (banks == null || banks.isEmpty) return const SizedBox.shrink();
    return LabeledField(
      label: l10n.accountsBank,
      child: DropdownButtonFormField<String>(
        key: const Key('account_form_bank'),
        initialValue: form.institutionCode,
        isExpanded: true,
        hint: Text(l10n.accountsBankHint),
        decoration: InputDecoration(
          errorText: form.submitted && form.institutionError
              ? l10n.accountsErrorBank
              : null,
        ),
        items: [
          for (final bank in banks)
            DropdownMenuItem(value: bank.code, child: Text(bank.name)),
        ],
        onChanged: (code) {
          if (code != null) controller.setInstitution(code);
        },
      ),
    );
  }
}
