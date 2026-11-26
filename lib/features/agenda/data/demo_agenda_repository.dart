import 'package:moneymap_app/features/agenda/data/agenda_repository.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';

class DemoAgendaRepository implements AgendaRepository {
  DemoAgendaRepository([List<AgendaEvent>? initial]) {
    if (initial != null) {
      _events.addAll(initial);
    } else {
      _seedDemoEvents();
    }
  }

  final List<AgendaEvent> _events = [];

  void _seedDemoEvents() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    _events.addAll([
      AgendaEvent(
        id: 'demo-1',
        kind: 'activity',
        activityType: 'work',
        title: 'Reunión de equipo',
        description: 'Revisión semanal de objetivos y sprints',
        startsAt: today.add(const Duration(hours: 9)),
        endsAt: today.add(const Duration(hours: 10)),
        occurrenceStartsAt: today.add(const Duration(hours: 9)),
        occurrenceEndsAt: today.add(const Duration(hours: 10)),
        remindMinutesBefore: 15,
        recurrence: 'weekly',
      ),
      AgendaEvent(
        id: 'demo-2',
        kind: 'activity',
        activityType: 'sport',
        title: 'Entrenamiento Gimnasio',
        description: 'Rutina de fuerza y cardio',
        startsAt: today.add(const Duration(hours: 18)),
        endsAt: today.add(const Duration(hours: 19, minutes: 30)),
        occurrenceStartsAt: today.add(const Duration(hours: 18)),
        occurrenceEndsAt: today.add(const Duration(hours: 19, minutes: 30)),
        remindMinutesBefore: 30,
      ),
      AgendaEvent(
        id: 'demo-3',
        kind: 'reminder',
        title: 'Llamar al banco',
        startsAt: today.add(const Duration(days: 1, hours: 11)),
        endsAt: today.add(const Duration(days: 1, hours: 11, minutes: 30)),
        occurrenceStartsAt: today.add(const Duration(days: 1, hours: 11)),
        occurrenceEndsAt: today.add(
          const Duration(days: 1, hours: 11, minutes: 30),
        ),
        remindMinutesBefore: 15,
      ),
      AgendaEvent(
        id: 'demo-4',
        kind: 'activity',
        activityType: 'study',
        title: 'Clase de Finanzas',
        description: 'Módulo de inversiones y presupuestos',
        startsAt: today.add(const Duration(days: 2, hours: 16)),
        endsAt: today.add(const Duration(days: 2, hours: 18)),
        occurrenceStartsAt: today.add(const Duration(days: 2, hours: 16)),
        occurrenceEndsAt: today.add(const Duration(days: 2, hours: 18)),
        remindMinutesBefore: 60,
        recurrence: 'weekly',
      ),
    ]);
  }

  @override
  Future<List<AgendaEvent>> getEvents({
    required DateTime from,
    required DateTime to,
    String? kind,
    String? activityType,
  }) async {
    return _events.where((event) {
        if (kind != null && event.kind != kind) return false;
        if (activityType != null && event.activityType != activityType) {
          return false;
        }
        return event.occurrenceStartsAt.isBefore(to) &&
            event.occurrenceEndsAt.isAfter(from);
      }).toList()
      ..sort((a, b) => a.occurrenceStartsAt.compareTo(b.occurrenceStartsAt));
  }

  @override
  Future<List<AgendaEvent>> getUpcoming({int limit = 10}) async {
    final now = DateTime.now();
    final upcoming =
        _events.where((e) => e.occurrenceEndsAt.isAfter(now)).toList()..sort(
          (a, b) => a.occurrenceStartsAt.compareTo(b.occurrenceStartsAt),
        );
    return upcoming.take(limit).toList();
  }

  @override
  Future<AgendaEvent> getEvent(String id) async {
    return _events.firstWhere((e) => e.id == id);
  }

  @override
  Future<AgendaEvent> create(AgendaEventDraft draft) async {
    final event = AgendaEvent(
      id: 'evt-${DateTime.now().millisecondsSinceEpoch}',
      kind: draft.kind,
      activityType: draft.activityType,
      title: draft.title,
      description: draft.description,
      startsAt: draft.startsAt,
      endsAt: draft.endsAt,
      occurrenceStartsAt: draft.startsAt,
      occurrenceEndsAt: draft.endsAt,
      remindMinutesBefore: draft.remindMinutesBefore,
      recurrence: draft.recurrence,
      recurrenceUntil: draft.recurrenceUntil,
    );
    _events.add(event);
    return event;
  }

  @override
  Future<AgendaEvent> update(String id, Map<String, dynamic> patch) async {
    final index = _events.indexWhere((e) => e.id == id);
    if (index == -1) throw Exception('Event not found');
    final merged = <String, dynamic>{..._events[index].toJson(), ...patch};
    final updated = AgendaEvent.fromJson(merged);
    _events[index] = updated;
    return updated;
  }

  @override
  Future<void> delete(String id) async {
    _events.removeWhere((e) => e.id == id);
  }
}
