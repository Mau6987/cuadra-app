import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/amount_keypad.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/entry_details.dart';
import 'package:moneymap_app/features/transfers/presentation/transfer_controller.dart';

/// "Transferir" (spec 002, RF-7 and RF-16): money from one account to
/// another of the same currency. There is no currency picker and no
/// conversion: the destinations are only the origin's currency.
class TransferScreen extends ConsumerWidget {
  const TransferScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final accounts = ref.watch(accountsOverviewProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: l10n.transferTitle,
                backKey: const Key('transfer_close'),
              ),
              const SizedBox(height: 14),
              ...switch (accounts) {
                AsyncData(:final value) when value.accounts.isEmpty => [
                  Text(
                    l10n.quickAddNoAccounts,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ],
                AsyncData(:final value) => [_TransferForm(overview: value)],
                AsyncError(:final error) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    onRetry: () => ref.invalidate(accountsOverviewProvider),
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
}

class _TransferForm extends ConsumerWidget {
  const _TransferForm({required this.overview});

  final AccountsOverview overview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final state = ref.watch(transferControllerProvider);
    final controller = ref.read(transferControllerProvider.notifier);
    final from = state.fromIn(overview)!;
    final destinations = state.destinationsIn(overview);
    final to = state.toIn(overview);

    Future<void> save() async {
      final messenger = ScaffoldMessenger.of(context);
      final router = GoRouter.of(context);
      if (!await controller.save(overview)) return;
      messenger.showSnackBar(SnackBar(content: Text(l10n.transferSaved)));
      router.canPop() ? router.pop() : router.go(AppRoutes.home);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Label(l10n.transferFrom),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            // Each chip with its key's name as id, for Maestro.
            for (final account in overview.accounts)
              Semantics(
                identifier: 'transfer_from_${account.id}',
                child: ChoiceChip(
                  key: Key('transfer_from_${account.id}'),
                  // BUG-029: with its balance, to know how much can go.
                  label: _AccountChipLabel(
                    account: account,
                    symbol: overview.catalog.labelOf(account.currency),
                  ),
                  selected: account.id == from.id,
                  onSelected: (_) => controller.selectFrom(account, overview),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        _Label(l10n.transferTo),
        if (destinations.isEmpty)
          Column(
            key: const Key('transfer_no_destination'),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.transferNoDestination(from.currency)),
              const SizedBox(height: 6),
              OutlinedButton.icon(
                key: const Key('transfer_new_account'),
                icon: const Icon(Icons.add_card_outlined, size: 18),
                label: Text(l10n.accountsNew),
                onPressed: () => context.push(AppRoutes.accountsNew),
              ),
            ],
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final account in destinations)
                Semantics(
                  identifier: 'transfer_to_${account.id}',
                  child: ChoiceChip(
                    key: Key('transfer_to_${account.id}'),
                    label: Text(_accountLabel(account)),
                    selected: account.id == to?.id,
                    onSelected: (_) => controller.selectTo(account),
                  ),
                ),
            ],
          ),
        const SizedBox(height: 18),
        AmountDisplay(
          entry: state.entry,
          label: overview.catalog.labelOf(from.currency),
          currency: from.currency,
          cursorColor: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Align(
          alignment: Alignment.centerLeft,
          child: _DateChip(state: state, controller: controller),
        ),
        if (state.exceedsIn(overview)) ...[
          const SizedBox(height: 12),
          InlineMessage(
            l10n.errorAccountInsufficient,
            key: const Key('transfer_insufficient'),
          ),
        ],
        if (state.errorCode != null) ...[
          const SizedBox(height: 12),
          InlineMessage(
            transferErrorText(l10n, state.errorCode!),
            key: const Key('transfer_error'),
          ),
        ],
        const SizedBox(height: 16),
        AmountKeypad(decimals: from.balance.decimals, onKey: controller.press),
        const SizedBox(height: 8),
        Text(
          l10n.transferNote,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: colors.mutedText),
        ),
        const SizedBox(height: 8),
        PrimaryButton(
          label: l10n.transferSave,
          buttonKey: const Key('transfer_save'),
          busy: state.saving,
          onPressed: state.canSave(overview) ? save : null,
        ),
      ],
    );
  }
}

String _accountLabel(Account account) => account.last4 == null
    ? '${account.name} · ${account.currency}'
    : '${account.name} •• ${account.last4} · ${account.currency}';

/// The text of a failed transfer (spec 002, RF-16); what was typed stays.
String transferErrorText(AppLocalizations l10n, String code) => switch (code) {
  ApiException.network => l10n.quickAddErrorNetwork,
  ApiException.invalidAmount => l10n.accountsErrorAmount,
  ApiException.currencyMismatch ||
  ApiException.transferCurrencyMismatch => l10n.transferErrorCurrency,
  ApiException.notFound => l10n.transferErrorAccount,
  ApiException.accountInsufficient => l10n.errorAccountInsufficient,
  _ => l10n.errorUnknown,
};

class _AccountChipLabel extends StatelessWidget {
  const _AccountChipLabel({required this.account, required this.symbol});

  final Account account;
  final String symbol;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(_accountLabel(account)),
      MoneyText(
        account.balance,
        symbol: symbol,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
    ],
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Semantics(
      header: true,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: context.moneyMapColors.mutedText,
        ),
      ),
    ),
  );
}

class _DateChip extends ConsumerWidget {
  const _DateChip({required this.state, required this.controller});

  final TransferState state;
  final TransferController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final today = ref.watch(clockProvider)();
    final date = state.date;
    final isToday = date == null || DateUtils.isSameDay(date, today);
    return ActionChip(
      key: const Key('transfer_date'),
      avatar: const Icon(Icons.calendar_today_outlined, size: 16),
      label: Text(
        isToday
            ? l10n.quickAddToday
            : MaterialLocalizations.of(context).formatMediumDate(date),
      ),
      onPressed: () async {
        final picked = await showDatePicker(
          context: context,
          initialDate: date ?? today,
          firstDate: DateTime(today.year - 1),
          lastDate: today,
        );
        if (picked != null) controller.setDate(picked);
      },
    );
  }
}
