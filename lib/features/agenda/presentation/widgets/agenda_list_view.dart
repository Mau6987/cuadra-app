import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_event_card.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_providers.dart';

class AgendaListView extends ConsumerWidget {
  const AgendaListView({required this.events, super.key});

  final List<AgendaEvent> events;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final chip = ref.watch(agendaChipFilterProvider);
    final recurringAsync = ref.watch(recurringOverviewProvider);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));

    // Si el filtro incluye pagos, obtenemos los gastos fijos
    final recurringOverview = (chip == 'all' || chip == 'payments')
        ? recurringAsync.value
        : null;
    final recurringExpenses = [
      for (final rule in recurringOverview?.rules ?? const <RecurringRule>[])
        if (rule.type == CategoryType.expense) rule,
    ];

    // Agrupamos eventos por día
    final groupedEvents = <DateTime, List<AgendaEvent>>{};
    if (chip != 'payments') {
      for (final event in events) {
        final start = event.occurrenceStartsAt.toLocal();
        final dayKey = DateTime(start.year, start.month, start.day);
        groupedEvents.putIfAbsent(dayKey, () => []).add(event);
      }
    }

    final sortedDays = groupedEvents.keys.toList()..sort();

    if (sortedDays.isEmpty && recurringExpenses.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          child: Column(
            children: [
              Icon(
                Icons.event_available_outlined,
                size: 48,
                color: colors.mutedText,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.agendaEmptyTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colors.mutedText,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.agendaEmptyBody,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.mutedText,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      children: [
        for (final day in sortedDays) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
            child: Text(
              _formatDayHeader(l10n, locale, day, today, tomorrow),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colors.mutedText,
              ),
            ),
          ),
          for (final event in groupedEvents[day]!) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AgendaEventCard(
                event: event,
                onTap: () => context.push(AppRoutes.agendaEvent(event.id)),
              ),
            ),
          ],
        ],
        if (recurringExpenses.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
            child: Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  size: 16,
                  color: colors.mutedText,
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.agendaPaymentsSection,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
          for (final rule in recurringExpenses)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _RecurringPaymentCard(rule: rule),
            ),
        ],
      ],
    );
  }

  String _formatDayHeader(
    AppLocalizations l10n,
    String locale,
    DateTime day,
    DateTime today,
    DateTime tomorrow,
  ) {
    if (day == today) return l10n.agendaToday;
    if (day == tomorrow) return l10n.agendaTomorrow;
    return DateFormat('EEEE, d MMMM', locale).format(day);
  }
}

class _RecurringPaymentCard extends ConsumerWidget {
  const _RecurringPaymentCard({required this.rule});

  final RecurringRule rule;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final symbol =
        ref
            .watch(recurringOverviewProvider)
            .value
            ?.catalog
            .labelOf(rule.currency) ??
        rule.currency;

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      radius: 20,
      onTap: () => context.push(AppRoutes.recurringEdit(rule.type, rule.id)),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFE2A93C).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: Color(0xFFE2A93C),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rule.description,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.agendaNextDue(
                    DateFormat('d MMM', locale).format(rule.nextDueOn),
                  ),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              MoneyText(
                rule.amount,
                symbol: symbol,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2A93C).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  l10n.agendaPayment,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFE2A93C),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
