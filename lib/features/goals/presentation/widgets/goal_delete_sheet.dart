import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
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
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// BUG-055: a goal with saved money is not deleted until that money goes back
/// to an account. The sheet asks for the account and sends the withdrawal
/// before the delete; returns true when the goal was deleted.
Future<bool> showGoalDeleteSheet(
  BuildContext context, {
  required Goal goal,
  required String label,
}) async {
  final deleted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: _GoalDeleteSheet(goal: goal, label: label),
    ),
  );
  return deleted ?? false;
}

class _GoalDeleteSheet extends ConsumerStatefulWidget {
  const _GoalDeleteSheet({required this.goal, required this.label});

  final Goal goal;
  final String label;

  @override
  ConsumerState<_GoalDeleteSheet> createState() => _GoalDeleteSheetState();
}

class _GoalDeleteSheetState extends ConsumerState<_GoalDeleteSheet> {
  late final String _key = ref.read(idempotencyKeyProvider)();
  String? _accountId;
  bool _saving = false;
  String? _errorCode;

  Goal get _goal => widget.goal;

  Future<void> _withdrawAndDelete(String accountId) async {
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    try {
      // The withdrawal returns the whole saved amount; after it the goal has
      // nothing left and the delete is accepted.
      await ref
          .read(goalActionsProvider.notifier)
          .move(
            _goal,
            _goal.saved,
            accountId: accountId,
            withdraw: true,
            on: ref.read(clockProvider)(),
            idempotencyKey: _key,
          );
      await ref.read(goalActionsProvider.notifier).delete(_goal.id);
      if (mounted) Navigator.of(context).pop(true);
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
    final hidden = ref.watch(amountsHiddenProvider);
    final savedText = hidden
        ? l10n.moneyHidden
        : MoneyFormat.withSymbol(_goal.saved, widget.label);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.goalsDeleteSavedTitle(savedText),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            Text(l10n.goalsDeleteSavedBody),
            const SizedBox(height: 16),
            MoneyText(
              _goal.saved,
              symbol: widget.label,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            if (accounts.isEmpty) ...[
              Text(l10n.goalsDeleteNoAccount(_goal.currency)),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  key: const Key('goal_delete_new_account'),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.accountsNew),
                  onPressed: () => context.push(AppRoutes.accountsNew),
                ),
              ),
            ] else ...[
              Text(
                l10n.goalsWithdrawTo,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final account in accounts)
                    ChoiceChip(
                      key: Key('goal_delete_account_${account.id}'),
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
            ],
            if (_errorCode != null) ...[
              const SizedBox(height: 10),
              InlineMessage(goalErrorText(l10n, ApiException(_errorCode!))),
            ],
            const SizedBox(height: 16),
            if (accounts.isNotEmpty)
              PrimaryButton(
                label: l10n.goalsDeleteWithdrawAndDelete,
                buttonKey: const Key('goal_delete_withdraw_and_delete'),
                busy: _saving,
                onPressed: _saving || selected == null
                    ? null
                    : () => _withdrawAndDelete(selected.id),
              ),
            TextButton(
              onPressed: _saving
                  ? null
                  : () => Navigator.of(context).pop(false),
              child: Text(l10n.movementDeleteCancel),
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
