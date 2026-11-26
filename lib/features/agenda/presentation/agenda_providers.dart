import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/agenda/data/agenda_repository.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

enum AgendaViewMode { list, calendar, day }

class AgendaViewModeNotifier extends Notifier<AgendaViewMode> {
  @override
  AgendaViewMode build() {
    // RF-1: opens with the view saved in the preferences.
    final saved = ref.read(preferencesProvider).agendaView;
    return saved == 'calendar' ? AgendaViewMode.calendar : AgendaViewMode.list;
  }

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setMode(AgendaViewMode mode) => state = mode;
}

final agendaViewModeProvider =
    NotifierProvider<AgendaViewModeNotifier, AgendaViewMode>(
      AgendaViewModeNotifier.new,
    );

class AgendaSelectedDateNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setDate(DateTime date) => state = date;
}

final agendaSelectedDateProvider =
    NotifierProvider<AgendaSelectedDateNotifier, DateTime>(
      AgendaSelectedDateNotifier.new,
    );

class AgendaCurrentMonthNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month);
  }

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setMonth(DateTime month) => state = month;
}

final agendaCurrentMonthProvider =
    NotifierProvider<AgendaCurrentMonthNotifier, DateTime>(
      AgendaCurrentMonthNotifier.new,
    );

class AgendaChipFilterNotifier extends Notifier<String> {
  @override
  String build() => 'all';

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setChip(String chip) => state = chip;
}

final agendaChipFilterProvider =
    NotifierProvider<AgendaChipFilterNotifier, String>(
      AgendaChipFilterNotifier.new,
    );

class AgendaActivityTypeFiltersNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() => <String>{};

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setFilters(Set<String> filters) => state = filters;
}

final agendaActivityTypeFiltersProvider =
    NotifierProvider<AgendaActivityTypeFiltersNotifier, Set<String>>(
      AgendaActivityTypeFiltersNotifier.new,
    );

class AgendaCalendarFilterNotifier extends Notifier<String> {
  @override
  String build() => 'my';

  // A method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void setCalendar(String calendar) => state = calendar;
}

final agendaCalendarFilterProvider =
    NotifierProvider<AgendaCalendarFilterNotifier, String>(
      AgendaCalendarFilterNotifier.new,
    );

/// The events around the month on screen, with the chips and the filter
/// sheet applied (RF-2 and RF-9).
final FutureProvider<List<AgendaEvent>> agendaEventsProvider =
    FutureProvider.autoDispose<List<AgendaEvent>>((ref) async {
      final repo = ref.watch(agendaRepositoryProvider);
      final month = ref.watch(agendaCurrentMonthProvider);
      final chip = ref.watch(agendaChipFilterProvider);
      final typeFilters = ref.watch(agendaActivityTypeFiltersProvider);

      final from = DateTime(month.year, month.month - 1);
      final to = DateTime(month.year, month.month + 2, 0, 23, 59, 59);

      final kind = switch (chip) {
        'activities' => 'activity',
        'reminders' => 'reminder',
        _ => null,
      };

      final events = await repo.getEvents(
        from: from,
        to: to,
        kind: kind,
        activityType: typeFilters.length == 1 ? typeFilters.first : null,
      );

      if (typeFilters.length > 1) {
        return events
            .where(
              (e) =>
                  e.isReminder ||
                  (e.activityType != null &&
                      typeFilters.contains(e.activityType)),
            )
            .toList();
      }

      return events;
    });

/// The next occurrences from now on, for the calendar's upcoming list
/// (RF-3).
final FutureProvider<List<AgendaEvent>> upcomingAgendaEventsProvider =
    FutureProvider.autoDispose<List<AgendaEvent>>(
      (ref) => ref.watch(agendaRepositoryProvider).getUpcoming(),
    );

/// Create, update and delete: refreshes both lists after each change.
class AgendaActions extends Notifier<void> {
  @override
  void build() {}

  AgendaRepository get _repository => ref.read(agendaRepositoryProvider);

  Future<AgendaEvent> create(AgendaEventDraft draft) async {
    final event = await _repository.create(draft);
    ref
      ..invalidate(agendaEventsProvider)
      ..invalidate(upcomingAgendaEventsProvider);
    return event;
  }

  Future<AgendaEvent> update(String id, Map<String, dynamic> patch) async {
    final event = await _repository.update(id, patch);
    ref
      ..invalidate(agendaEventsProvider)
      ..invalidate(upcomingAgendaEventsProvider);
    return event;
  }

  Future<void> delete(String id) async {
    await _repository.delete(id);
    ref
      ..invalidate(agendaEventsProvider)
      ..invalidate(upcomingAgendaEventsProvider);
  }
}

final agendaActionsProvider = NotifierProvider<AgendaActions, void>(
  AgendaActions.new,
);
