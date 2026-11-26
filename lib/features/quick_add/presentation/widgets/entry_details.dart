import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/quick_add/domain/amount_entry.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_controller.dart';

/// The big number with the account's symbol before it and its currency
/// code beside it. The code is a label, not a picker (spec 002, RF-4).
class AmountDisplay extends StatelessWidget {
  const AmountDisplay({
    required this.entry,
    required this.label,
    required this.currency,
    required this.cursorColor,
    super.key,
  });

  final AmountEntry entry;
  final String label;
  final String currency;
  final Color cursorColor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final amount = '$label ${entry.display}';
    return Semantics(
      liveRegion: true,
      label: l10n.quickAddAmountLabel(amount),
      excludeSemantics: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                amount,
                key: const Key('quick_add_amount'),
                style: const TextStyle(
                  fontSize: 52,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -2,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(width: 3, height: 44, color: cursorColor),
          const SizedBox(width: 10),
          Container(
            key: const Key('quick_add_currency'),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: colors.fieldFill,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Text(
              currency,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

/// The account chips and the day of the movement.
class EntryDetails extends ConsumerWidget {
  const EntryDetails({
    required this.overview,
    required this.state,
    required this.controller,
    super.key,
  });

  final AccountsOverview overview;
  final QuickAddState state;
  final QuickAddController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final selected = state.accountIn(overview);
    final today = ref.watch(clockProvider)();
    final date = state.date;
    final isToday = date == null || DateUtils.isSameDay(date, today);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        // Each account with what it has, to pick where it comes from
        // (BUG-037). Private mode hides the balance.
        for (final account in overview.accounts)
          ChoiceChip(
            key: Key('quick_add_account_${account.id}'),
            // The balance under the name: it fits a small phone and large text.
            label: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  account.last4 == null
                      ? account.name
                      : '${account.name} •• ${account.last4}',
                  overflow: TextOverflow.ellipsis,
                ),
                MoneyText(
                  account.balance,
                  key: Key('quick_add_account_balance_${account.id}'),
                  symbol: overview.catalog.labelOf(account.currency),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: context.moneyMapColors.mutedText,
                  ),
                ),
              ],
            ),
            selected: account.id == selected?.id,
            onSelected: (_) => controller.selectAccount(account),
          ),
        ActionChip(
          key: const Key('quick_add_date'),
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
        ),
      ],
    );
  }
}
