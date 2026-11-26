import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/movements/domain/goal_movement.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';

/// Names for a movement's ids: its accounts and its category.
class MovementLookup {
  MovementLookup(
    this.overview,
    List<TransactionCategory> categories,
    this.viewedAccountId,
  ) : _categories = {for (final c in categories) c.id: c};

  final AccountsOverview overview;
  final Map<String, TransactionCategory> _categories;

  /// The account the history is filtered by: a transfer that arrives
  /// there shows as money coming in.
  final String? viewedAccountId;

  Account? account(String? id) => id == null ? null : overview.byId(id);

  TransactionCategory? category(String? id) =>
      id == null ? null : _categories[id];

  String label(String currency) => overview.catalog.labelOf(currency);

  /// "Efectivo" or "Visa •• 42"; a deleted account keeps an empty name.
  String accountName(String? id) {
    final found = account(id);
    if (found == null) return '';
    return found.last4 == null ? found.name : '${found.name} •• ${found.last4}';
  }
}

/// One movement of the history: its category tile, what it was, from
/// which account, and the amount in coral (out), green (in) or ink (a
/// transfer seen from where it left).
class MovementRow extends StatelessWidget {
  const MovementRow({required this.movement, required this.lookup, super.key});

  final Movement movement;
  final MovementLookup lookup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final category = lookup.category(movement.categoryId);
    final transfer = movement.kind == MovementKind.transfer;
    final comesIn = movement.comesInto(lookup.viewedAccountId);
    final tint = transfer
        ? colors.mutedText
        : category == null
        ? colors.mutedText
        : categoryColor(context, category.color);
    final title = movement.description.isNotEmpty
        ? movement.description
        : transfer
        ? l10n.movementsTransfer
        : l10n.categoryOrNull(category?.name) ?? l10n.movementsNoCategory;
    final categoryName =
        l10n.categoryOrNull(category?.name) ?? l10n.movementsNoCategory;
    final subtitle = transfer
        ? '${lookup.accountName(movement.accountId)} → '
              '${lookup.accountName(movement.transferAccountId)}'
        // BUG-050: with a description as the title, the category goes below.
        : movement.description.isNotEmpty
        ? '$categoryName · ${lookup.accountName(movement.accountId)}'
        : lookup.accountName(movement.accountId);
    final amountColor = comesIn
        ? colors.onSuccessContainer
        : transfer
        ? null
        : colors.danger;
    // A row of the day's pane, 62 px as the mockup's `.tx`.
    return InkWell(
      key: Key('movement_${movement.id}'),
      borderRadius: BorderRadius.circular(16),
      onTap: transfer
          ? null
          : () => context.push(AppRoutes.movement(movement.id)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.cardBorder),
              ),
              child: Icon(
                transfer
                    ? Icons.swap_horiz
                    : categoryIcon(category?.icon ?? ''),
                size: 20,
                color: tint,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (subtitle.trim().isNotEmpty)
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.mutedText,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              // Tight: the amount sits on the right even when it is short.
              fit: FlexFit.tight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: MoneyText(
                  movement.amount,
                  symbol: lookup.label(movement.amount.currency),
                  prefix: comesIn
                      ? '+'
                      : transfer
                      ? ''
                      : '−',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: amountColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// REQ-056: a contribution to a goal (left the account, coral "−") or a
/// withdrawal (came back to it, green "+"), with the goal and the account.
class GoalMovementRow extends StatelessWidget {
  const GoalMovementRow({
    required this.movement,
    required this.lookup,
    super.key,
  });

  final GoalMovement movement;
  final MovementLookup lookup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final contribution = movement.isContribution;
    final tint = Theme.of(context).colorScheme.primary;
    return Padding(
      key: Key('goal_movement_${movement.id}'),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.cardBorder),
            ),
            child: Icon(Icons.savings_outlined, size: 20, color: tint),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contribution
                      ? l10n.movementsGoalContribution(movement.goalName)
                      : l10n.movementsGoalWithdrawal(movement.goalName),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (lookup.accountName(movement.accountId).isNotEmpty)
                  Text(
                    lookup.accountName(movement.accountId),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colors.mutedText,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            fit: FlexFit.tight,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: MoneyText(
                movement.amount,
                symbol: lookup.label(movement.amount.currency),
                prefix: contribution ? '−' : '+',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: contribution
                      ? colors.danger
                      : colors.onSuccessContainer,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
