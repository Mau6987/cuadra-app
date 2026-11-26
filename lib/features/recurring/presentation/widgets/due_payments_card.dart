import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_providers.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_screen.dart';

/// On the Map, the fixed expenses due today or already due (pedido de QA,
/// 2026-10-30): each one with "Pagar", which asks with which account. Gone
/// once they are paid; nothing while there are none or they do not load.
class DuePaymentsCard extends ConsumerWidget {
  const DuePaymentsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(recurringOverviewProvider).value;
    if (overview == null) return const SizedBox.shrink();
    final now = ref.watch(clockProvider)();
    final today = DateTime(now.year, now.month, now.day);
    final due = [
      for (final rule in overview.rules)
        if (rule.type == CategoryType.expense && !rule.nextDueOn.isAfter(today))
          rule,
    ];
    if (due.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        key: const Key('map_due_payments'),
        radius: 26,
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.notifications_active_outlined, color: colors.danger),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.mapDueTitle(due.length),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              l10n.mapDueHint,
              style: TextStyle(fontSize: 12, color: colors.mutedText),
            ),
            for (final rule in due)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      rule.description,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  MoneyText(
                    rule.amount,
                    symbol: overview.catalog.labelOf(rule.currency),
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  TextButton(
                    key: Key('map_due_pay_${rule.id}'),
                    onPressed: () => payRecurring(
                      context,
                      ref,
                      rule: rule,
                      overview: overview,
                      label: overview.catalog.labelOf(rule.currency),
                    ),
                    child: Text(l10n.mapDuePay),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
