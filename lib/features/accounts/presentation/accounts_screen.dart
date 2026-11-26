import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';

/// The mockup "Cuentas": the user's accounts by currency, the main one
/// first. Unlike the mockup there is no consolidated total nor an
/// equivalence in another currency (spec 002, RF-17).
class AccountsScreen extends ConsumerWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(accountsOverviewProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(accountsOverviewProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ScreenHeader(
                title: l10n.accountsTitle,
                backKey: const Key('accounts_back'),
                action: GlassIconButton(
                  key: const Key('accounts_new'),
                  icon: Icons.add,
                  tooltip: l10n.accountsNew,
                  onPressed: () => context.push(AppRoutes.accountsNew),
                ),
              ),
              const SizedBox(height: 18),
              ...switch (overview) {
                AsyncData(:final value) when value.accounts.isEmpty => [
                  const _Empty(),
                ],
                AsyncData(:final value) => [
                  for (final (currency, accounts) in value.byCurrency)
                    _CurrencyGroup(
                      currency: currency,
                      label: value.catalog.labelOf(currency.code),
                      accounts: accounts,
                    ),
                ],
                AsyncError(:final error) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    retryKey: const Key('accounts_retry'),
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

class _CurrencyGroup extends StatelessWidget {
  const _CurrencyGroup({
    required this.currency,
    required this.label,
    required this.accounts,
  });

  final CurrencyInfo currency;
  final String label;
  final List<Account> accounts;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(6, 0, 6, 8),
            child: Semantics(
              header: true,
              child: Text(
                '${currency.name} · ${currency.code}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: context.moneyMapColors.mutedText,
                ),
              ),
            ),
          ),
          for (final account in accounts)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AccountRow(account: account, label: label),
            ),
        ],
      ),
    );
  }
}

/// One account on glass (the mockup's `.acc`): its tile, name, bank and
/// last four, and its balance.
class AccountRow extends StatelessWidget {
  const AccountRow({required this.account, required this.label, super.key});

  final Account account;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final card = account.type == AccountType.card;
    final tint = card ? Theme.of(context).colorScheme.primary : colors.success;
    final subtitle = [
      if (card) l10n.accountsTypeCard else l10n.accountsTypeCash,
      if (account.last4 != null) '•• ${account.last4}',
      if (account.isDefault) l10n.accountsDefault,
    ].join(' · ');
    return GlassCard(
      key: Key('account_${account.id}'),
      radius: 24,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: () => context.push(AppRoutes.accountEdit(account.id)),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              card ? Icons.credit_card : Icons.payments_outlined,
              size: 20,
              color: tint,
              semanticLabel: card
                  ? l10n.accountsTypeCard
                  : l10n.accountsTypeCash,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Large text shrinks the amount instead of pushing the name out.
          Flexible(
            // Tight: the amount sits on the right even when it is short.
            fit: FlexFit.tight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: MoneyText(
                account.balance,
                symbol: label,
                dropZeroDecimals: false,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GlassCard(
      radius: 26,
      child: Column(
        children: [
          Text(
            l10n.accountsEmpty,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 14),
          PrimaryButton(
            label: l10n.accountsNew,
            buttonKey: const Key('accounts_empty_new'),
            onPressed: () => context.push(AppRoutes.accountsNew),
          ),
        ],
      ),
    );
  }
}
