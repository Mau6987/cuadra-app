import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_activity_labels.dart';

class AgendaEventCard extends StatelessWidget {
  const AgendaEventCard({required this.event, required this.onTap, super.key});

  final AgendaEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);
    final timeFormat = DateFormat.Hm();
    final start = timeFormat.format(event.occurrenceStartsAt.toLocal());
    final end = timeFormat.format(event.occurrenceEndsAt.toLocal());
    final timeStr = '$start - $end';

    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      radius: 20,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: event.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(event.icon, color: event.color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      timeStr,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.mutedText,
                      ),
                    ),
                    if (event.isRecurring) ...[
                      const SizedBox(width: 8),
                      Icon(Icons.repeat, size: 13, color: colors.mutedText),
                    ],
                    if (event.hasReminder) ...[
                      const SizedBox(width: 6),
                      Icon(
                        Icons.notifications_active_outlined,
                        size: 13,
                        color: colors.mutedText,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: event.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              event.isReminder
                  ? l10n.agendaReminder
                  : agendaActivityTypeLabel(l10n, event.activityType),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: event.color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
