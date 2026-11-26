import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/account_form_controller.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/account_fields.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_gate.dart';

/// The mockup "Nueva cuenta", or the edit of [accountId]: the currency is
/// chosen once, when the account is created (spec 002, RF-2), and can only
/// be fixed while the account has no movements (RF-15).
class AccountFormScreen extends ConsumerStatefulWidget {
  const AccountFormScreen({this.accountId, super.key});

  final String? accountId;

  @override
  ConsumerState<AccountFormScreen> createState() => _AccountFormScreenState();
}

class _AccountFormScreenState extends ConsumerState<AccountFormScreen> {
  bool _started = false;

  void _startOnce(AccountsOverview overview) {
    if (_started) return;
    _started = true;
    final editing = widget.accountId == null
        ? null
        : overview.byId(widget.accountId!);
    // The form fills itself after this frame: a provider cannot change
    // while the widget tree is being built.
    scheduleMicrotask(
      () => ref
          .read(accountFormControllerProvider.notifier)
          .start(overview.catalog, editing: editing),
    );
  }

  Future<void> _save() async {
    final saved = await ref.read(accountFormControllerProvider.notifier).save();
    if (saved && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(accountsOverviewProvider);
    final form = ref.watch(accountFormControllerProvider);
    if (overview case AsyncData(:final value)) _startOnce(value);
    final editing = widget.accountId != null;
    return Scaffold(
      body: SafeArea(
        // A column, not a list: every field is built, so none is lost
        // off screen while the user scrolls.
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: editing ? l10n.accountsEditTitle : l10n.accountsNewTitle,
                backKey: const Key('account_form_back'),
              ),
              const SizedBox(height: 16),
              ...switch (overview) {
                AsyncError(:final error) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    onRetry: () => ref.invalidate(accountsOverviewProvider),
                  ),
                ],
                _ when form.catalog == null => const [LoadingBlock()],
                _ when editing && form.editing == null => [
                  Text(l10n.accountsNotFound, textAlign: TextAlign.center),
                ],
                _ => _form(context, form),
              },
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _form(BuildContext context, AccountFormState form) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(accountFormControllerProvider.notifier);
    return [
      if (!form.isEdit) ...[
        SegmentedChoice<AccountType>(
          label: l10n.accountsTypeLabel,
          selected: form.type,
          onChanged: controller.setType,
          options: [
            SegmentOption(AccountType.cash, l10n.accountsTypeCash),
            SegmentOption(AccountType.card, l10n.accountsTypeCard),
          ],
        ),
        const SizedBox(height: 14),
      ],
      AccountFields(form: form, controller: controller),
      if (form.errorCode != null) ...[
        const SizedBox(height: 14),
        InlineMessage(
          accountErrorText(l10n, ApiException(form.errorCode!)),
          key: const Key('account_form_error'),
        ),
        ..._errorAction(context, form.errorCode!),
      ],
      const SizedBox(height: 22),
      if (_blockedBy(form) case final feature?)
        PlanLimitCard(feature: feature)
      else
        PrimaryButton(
          label: l10n.accountsSave,
          buttonKey: const Key('account_form_save'),
          busy: form.saving,
          onPressed: form.saving ? null : _save,
        ),
    ];
  }

  /// MM-187: the plan's limit this new account would pass, if any. A card
  /// counts against the cards; a currency without accounts yet, against
  /// the currencies. Editing never does.
  PlanFeature? _blockedBy(AccountFormState form) {
    if (form.isEdit) return null;
    final plan = ref.watch(myPlanProvider).value;
    if (plan == null) return null;
    final cards = plan.feature('finance.cards');
    if (form.type == AccountType.card && (cards?.isFull ?? false)) {
      return cards;
    }
    final accounts = ref.watch(accountsOverviewProvider).value?.accounts;
    final code = form.currency?.code;
    final newCurrency =
        code != null &&
        accounts != null &&
        !accounts.any((a) => a.currency == code);
    final currencies = plan.feature('finance.currencies');
    if (newCurrency && (currencies?.isFull ?? false)) return currencies;
    return null;
  }

  /// RF-3 offers the plans; RF-15 offers another account in that currency.
  List<Widget> _errorAction(BuildContext context, String code) {
    final l10n = AppLocalizations.of(context);
    final (label, location) = switch (code) {
      ApiException.planLimit => (
        l10n.accountsSeePlans,
        AppRoutes.settingsPlans,
      ),
      ApiException.accountCurrencyLocked => (
        l10n.accountsCreateAnother,
        AppRoutes.accountsNew,
      ),
      _ => (null, null),
    };
    if (label == null || location == null) return const [];
    return [
      const SizedBox(height: 10),
      SecondaryButton(
        label: label,
        buttonKey: const Key('account_form_error_action'),
        onPressed: () => context.pushReplacement(location),
      ),
    ];
  }
}
