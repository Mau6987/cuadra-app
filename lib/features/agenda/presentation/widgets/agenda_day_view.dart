import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';

class AgendaDayView extends ConsumerWidget {
  const AgendaDayView({required this.events, super.key});

  final List<AgendaEvent> events;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final selectedDate = ref.watch(agendaSelectedDateProvider);

    // Eventos que tocan el día seleccionado
    final dayEvents = events.where((e) {
      final start = e.occurrenceStartsAt.toLocal();
      return start.year == selectedDate.year &&
          start.month == selectedDate.month &&
          start.day == selectedDate.day;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Selector / Navegación de día
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                ref
                    .read(agendaViewModeProvider.notifier)
                    .setMode(AgendaViewMode.calendar);
              },
              tooltip: l10n.agendaBackToCalendar,
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left, size: 20),
                  onPressed: () {
                    ref
                        .read(agendaSelectedDateProvider.notifier)
                        .setDate(
                          selectedDate.subtract(const Duration(days: 1)),
                        );
                  },
                ),
                Text(
                  DateFormat(
                    'EEEE, d MMMM',
                    locale,
                  ).format(selectedDate).capitalize(),
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right, size: 20),
                  onPressed: () {
                    ref
                        .read(agendaSelectedDateProvider.notifier)
                        .setDate(selectedDate.add(const Duration(days: 1)));
                  },
                ),
              ],
            ),
            const SizedBox(width: 48), // Balance para el botón volver
          ],
        ),
        const SizedBox(height: 12),
        // Timeline de horas 08:00 a 20:00 (RF-4)
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
          radius: 20,
          child: Column(
            children: [
              for (var hour = 8; hour <= 20; hour++) ...[
                _HourRow(
                  hour: hour,
                  selectedDate: selectedDate,
                  events: dayEvents.where((e) {
                    final startHour = e.occurrenceStartsAt.toLocal().hour;
                    return startHour == hour;
                  }).toList(),
                  onTapEvent: (event) =>
                      context.push(AppRoutes.agendaEvent(event.id)),
                ),
                if (hour < 20) const Divider(height: 16, thickness: 0.5),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _HourRow extends StatelessWidget {
  const _HourRow({
    required this.hour,
    required this.selectedDate,
    required this.events,
    required this.onTapEvent,
  });

  final int hour;
  final DateTime selectedDate;
  final List<AgendaEvent> events;
  final ValueChanged<AgendaEvent> onTapEvent;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final hourLabel = '${hour.toString().padLeft(2, '0')}:00';

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 50,
          child: Text(
            hourLabel,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.mutedText,
            ),
          ),
        ),
        Expanded(
          child: events.isEmpty
              ? const SizedBox(height: 24)
              : Column(
                  children: [
                    for (final event in events)
                      InkWell(
                        onTap: () => onTapEvent(event),
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: event.color.withValues(alpha: 0.12),
                            border: Border(
                              left: BorderSide(color: event.color, width: 4),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Icon(event.icon, size: 16, color: event.color),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  event.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: event.color,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                '${_hhmm(event.occurrenceStartsAt)} - '
                                '${_hhmm(event.occurrenceEndsAt)}',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: event.color.withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

extension on String {
  String capitalize() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}

String _hhmm(DateTime at) => DateFormat.Hm().format(at.toLocal());
