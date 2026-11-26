import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/api/idempotency.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/goals/presentation/goal_error_text.dart';
import 'package:moneymap_app/features/goals/presentation/goals_providers.dart';

/// "Aportar" or "Retirar": an amount in the goal's currency, saved today,
/// that leaves one of the user's accounts in that currency or goes back to
/// it (spec 005, RF-20 and RF-21).
Future<void> showContributionSheet(
  BuildContext context, {
  required Goal goal,
  required String label,
  bool withdraw = false,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  showDragHandle: true,
  builder: (context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: _ContributionSheet(goal: goal, label: label, withdraw: withdraw),
  ),
);

class _ContributionSheet extends ConsumerStatefulWidget {
  const _ContributionSheet({
    required this.goal,
    required this.label,
    required this.withdraw,
  });

  final Goal goal;
  final String label;
  final bool withdraw;

  @override
  ConsumerState<_ContributionSheet> createState() => _ContributionSheetState();
}

class _ContributionSheetState extends ConsumerState<_ContributionSheet> {
  /// The same key for every try of this contribution: a retry never adds
  /// it twice.
  late final String _key = ref.read(idempotencyKeyProvider)();
  String _text = '';
  String? _accountId;
  bool _saving = false;
  String? _errorCode;

  Goal get _goal => widget.goal;

  Decimal? get _typed =>
      parseGoalTarget(_text, decimals: _goal.target.decimals);

  /// What the goal still needs: a contribution never goes past it (BUG-049).
  Money get _remaining {
    final left = _goal.target.amount - _goal.saved.amount;
    return Money(
      left > Decimal.zero ? left : Decimal.zero,
      _goal.currency,
      decimals: _goal.target.decimals,
    );
  }

  /// Why [_typed] cannot go, or null: a withdrawal takes at most what the
  /// goal has saved; a contribution at most what the goal still needs and
  /// what [account] has.
  String? _limitError(AppLocalizations l10n, Account? account) {
    final value = _typed;
    if (value == null) return null;
    if (widget.withdraw) {
      return value > _goal.saved.amount ? l10n.goalsErrorInsufficient : null;
    }
    if (value > _remaining.amount) return l10n.goalsErrorExceedsRemaining;
    if (account != null && value > account.balance.amount) {
      return l10n.goalsErrorAccountBalance;
    }
    return null;
  }

  Future<void> _save(String accountId) async {
    final value = _typed;
    if (value == null) return;
    final amount = Money(
      value,
      _goal.currency,
      decimals: _goal.target.decimals,
    );
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    try {
      await ref
          .read(goalActionsProvider.notifier)
          .move(
            _goal,
            amount,
            accountId: accountId,
            withdraw: widget.withdraw,
            on: ref.read(clockProvider)(),
            idempotencyKey: _key,
          );
      if (mounted) Navigator.of(context).pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorCode = error.code;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Only accounts in the goal's currency: nothing is ever converted.
    final accounts = [
      for (final account
          in ref.watch(accountsOverviewProvider).value?.accounts ??
              const <Account>[])
        if (account.currency == _goal.currency) account,
    ];
    final selected =
        accounts.where((a) => a.id == _accountId).firstOrNull ??
        accounts.where((a) => a.isDefault).firstOrNull ??
        accounts.firstOrNull;
    final limitError = _limitError(l10n, selected);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.withdraw
                  ? l10n.goalsWithdrawFrom(_goal.name)
                  : l10n.goalsContributeTo(_goal.name),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            if (widget.withdraw) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Text('${l10n.goalsWithdrawAvailable} '),
                  MoneyText(_goal.saved, symbol: widget.label),
                ],
              ),
            ] else ...[
              const SizedBox(height: 4),
              // BUG-049: how much is left, and a tap to put exactly that.
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 4,
                children: [
                  Text('${l10n.goalsContributeRemaining} '),
                  MoneyText(
                    _remaining,
                    key: const Key('contribution_remaining'),
                    symbol: widget.label,
                  ),
                  TextButton(
                    key: const Key('contribution_complete'),
                    onPressed: _remaining.amount > Decimal.zero
                        ? () => setState(
                            () => _text = MoneyFormat.number(
                              _remaining,
                              dropZeroDecimals: true,
                            ),
                          )
                        : null,
                    child: Text(l10n.goalsContributeComplete),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 14),
            AmountField(
              fieldKey: const Key('contribution_amount'),
              value: _text,
              symbol: widget.label,
              decimals: _goal.target.decimals,
              label: l10n.movementAmount,
              fontSize: 28,
              onChanged: (v) => setState(() => _text = v),
            ),
            if (limitError != null) ...[
              const SizedBox(height: 10),
              InlineMessage(limitError),
            ],
            const SizedBox(height: 16),
            Text(
              widget.withdraw ? l10n.goalsWithdrawTo : l10n.goalsContributeFrom,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            if (accounts.isEmpty) ...[
              Text(l10n.goalsNoAccountIn(_goal.currency)),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  key: const Key('contribution_new_account'),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.accountsNew),
                  onPressed: () => context.push(AppRoutes.accountsNew),
                ),
              ),
            ] else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final account in accounts)
                    ChoiceChip(
                      key: Key('contribution_account_${account.id}'),
                      // Each account with its balance, to choose knowing
                      // how much it has.
                      label: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_accountLabel(account)),
                          MoneyText(
                            account.balance,
                            symbol: widget.label,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      selected: account.id == selected?.id,
                      onSelected: (_) =>
                          setState(() => _accountId = account.id),
                    ),
                ],
              ),
            if (_errorCode != null) ...[
              const SizedBox(height: 10),
              InlineMessage(goalErrorText(l10n, ApiException(_errorCode!))),
            ],
            const SizedBox(height: 16),
            PrimaryButton(
              label: widget.withdraw
                  ? l10n.goalsWithdraw
                  : l10n.goalsContribute,
              buttonKey: const Key('contribution_save'),
              busy: _saving,
              onPressed:
                  _typed != null &&
                      limitError == null &&
                      selected != null &&
                      !_saving
                  ? () => _save(selected.id)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

String _accountLabel(Account account) => account.last4 == null
    ? account.name
    : '${account.name} •• ${account.last4}';
