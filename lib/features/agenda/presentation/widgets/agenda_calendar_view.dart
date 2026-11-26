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
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_event_card.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

class AgendaCalendarView extends ConsumerWidget {
  const AgendaCalendarView({required this.events, super.key});

  final List<AgendaEvent> events;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final currentMonth = ref.watch(agendaCurrentMonthProvider);
    final prefs = ref.watch(preferencesProvider);
    // weekStart: 1 = lunes, 0 = domingo.
    final weekStart = prefs.weekStart;

    // Días del mes con eventos
    final eventDays = <int>{};
    for (final event in events) {
      final dt = event.occurrenceStartsAt.toLocal();
      if (dt.year == currentMonth.year && dt.month == currentMonth.month) {
        eventDays.add(dt.day);
      }
    }

    final now = DateTime.now();
    final isCurrentMonth =
        now.year == currentMonth.year && now.month == currentMonth.month;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Encabezado del mes con navegación
        GlassCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          radius: 20,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.chevron_left),
                    onPressed: () {
                      ref
                          .read(agendaCurrentMonthProvider.notifier)
                          .setMonth(
                            DateTime(currentMonth.year, currentMonth.month - 1),
                          );
                    },
                  ),
                  Text(
                    DateFormat(
                      'MMMM yyyy',
                      locale,
                    ).format(currentMonth).capitalize(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.chevron_right),
                    onPressed: () {
                      ref
                          .read(agendaCurrentMonthProvider.notifier)
                          .setMonth(
                            DateTime(currentMonth.year, currentMonth.month + 1),
                          );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Encabezados de días de semana
              _WeekDaysHeader(weekStart: weekStart),
              const SizedBox(height: 8),
              // Grilla de días
              _MonthDaysGrid(
                month: currentMonth,
                weekStart: weekStart,
                eventDays: eventDays,
                today: isCurrentMonth ? now.day : null,
                onSelectDay: (day) {
                  final selectedDate = DateTime(
                    currentMonth.year,
                    currentMonth.month,
                    day,
                  );
                  ref
                      .read(agendaSelectedDateProvider.notifier)
                      .setDate(selectedDate);
                  ref
                      .read(agendaViewModeProvider.notifier)
                      .setMode(AgendaViewMode.day);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Sección Próximos Eventos
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.agendaUpcomingEvents,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            TextButton(
              onPressed: () {
                ref
                    .read(agendaViewModeProvider.notifier)
                    .setMode(AgendaViewMode.list);
              },
              child: Text(l10n.agendaSeeAll),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _UpcomingEventsList(),
      ],
    );
  }
}

class _WeekDaysHeader extends StatelessWidget {
  const _WeekDaysHeader({required this.weekStart});

  final int weekStart;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final locale = Localizations.localeOf(context).toLanguageTag();
    // 2024-01-07 es un domingo de referencia.
    final reference = DateTime(2024, 1, 7);

    final ordered = <String>[];
    for (var i = 0; i < 7; i++) {
      ordered.add(
        DateFormat.EEEE(locale)
            .format(reference.add(Duration(days: weekStart + i)))
            .substring(0, 1)
            .toUpperCase(),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        for (final name in ordered)
          Expanded(
            child: Center(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _MonthDaysGrid extends StatelessWidget {
  const _MonthDaysGrid({
    required this.month,
    required this.weekStart,
    required this.eventDays,
    required this.today,
    required this.onSelectDay,
  });

  final DateTime month;
  final int weekStart;
  final Set<int> eventDays;
  final int? today;
  final ValueChanged<int> onSelectDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    // 0 = domingo, 1 = lunes…
    final firstWeekday = DateTime(month.year, month.month).weekday % 7;
    final leadingBlanks = (firstWeekday - weekStart + 7) % 7;

    final totalCells = leadingBlanks + daysInMonth;
    final rows = (totalCells / 7).ceil();

    return Column(
      children: [
        for (var r = 0; r < rows; r++) ...[
          Row(
            children: [
              for (var c = 0; c < 7; c++) ...[
                Expanded(
                  child: Builder(
                    builder: (context) {
                      final index = r * 7 + c;
                      final day = index - leadingBlanks + 1;
                      if (day < 1 || day > daysInMonth) {
                        return const SizedBox(height: 40);
                      }
                      final isToday = day == today;
                      final hasEvent = eventDays.contains(day);

                      return InkWell(
                        key: Key('agenda_day_$day'),
                        onTap: () => onSelectDay(day),
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox(
                          height: 40,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: isToday
                                      ? theme.colorScheme.primary
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '$day',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: isToday
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: isToday
                                        ? Colors.white
                                        : theme.textTheme.bodyMedium?.color,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 2),
                              if (hasEvent)
                                Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? theme.colorScheme.primary
                                        : const Color(0xFF2E8A62),
                                    shape: BoxShape.circle,
                                  ),
                                )
                              else
                                const SizedBox(height: 4),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
          if (r < rows - 1) const SizedBox(height: 4),
        ],
      ],
    );
  }
}

class _UpcomingEventsList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final upcomingAsync = ref.watch(upcomingAgendaEventsProvider);

    return upcomingAsync.when(
      data: (items) {
        if (items.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              AppLocalizations.of(context).agendaNoUpcomingEvents,
              style: const TextStyle(fontSize: 13, color: Colors.grey),
            ),
          );
        }
        return Column(
          children: [
            for (final event in items.take(3))
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: AgendaEventCard(
                  event: event,
                  onTap: () => context.push(AppRoutes.agendaEvent(event.id)),
                ),
              ),
          ],
        );
      },
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (_, _) => const SizedBox.shrink(),
    );
  }
}

extension on String {
  String capitalize() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}
