import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/agenda/data/agenda_repository.dart';
import 'package:moneymap_app/features/agenda/data/demo_agenda_repository.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/notifications/data/notification_settings_repository.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/recurring/data/demo_recurring_repository.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

/// The demo in memory, keeping what each call received so a test can check
/// the created draft, the PATCH body (RF-8) and the deleted id (RF-7).
class _RecordingAgendaRepository implements AgendaRepository {
  _RecordingAgendaRepository() : _inner = DemoAgendaRepository();

  final DemoAgendaRepository _inner;

  AgendaEventDraft? lastDraft;
  Map<String, dynamic>? lastPatch;
  String? deletedId;
  Object? createError;
  int eventsFailures = 0;

  @override
  Future<List<AgendaEvent>> getEvents({
    required DateTime from,
    required DateTime to,
    String? kind,
    String? activityType,
  }) async {
    if (eventsFailures > 0) {
      eventsFailures--;
      throw const ApiException(ApiException.network);
    }
    return await _inner.getEvents(
      from: from,
      to: to,
      kind: kind,
      activityType: activityType,
    );
  }

  @override
  Future<List<AgendaEvent>> getUpcoming({int limit = 10}) =>
      _inner.getUpcoming(limit: limit);

  @override
  Future<AgendaEvent> getEvent(String id) => _inner.getEvent(id);

  @override
  Future<AgendaEvent> create(AgendaEventDraft draft) async {
    final error = createError;
    if (error != null) throw error as Object;
    lastDraft = draft;
    return await _inner.create(draft);
  }

  @override
  Future<AgendaEvent> update(String id, Map<String, dynamic> patch) async {
    lastPatch = patch;
    return await _inner.update(id, patch);
  }

  @override
  Future<void> delete(String id) async {
    deletedId = id;
    await _inner.delete(id);
  }
}

void main() {
  final eventJson = <String, dynamic>{
    'id': 'e1',
    'kind': 'activity',
    'activity_type': 'sport',
    'title': 'Gimnasio',
    'starts_at': '2026-11-13T13:00:00Z',
    'ends_at': '2026-11-13T14:00:00Z',
    'remind_minutes_before': 15,
    'recurrence': 'weekly',
  };

  group('repository', () {
    test('RF-6 sends the whole draft to POST /v1/agenda', () async {
      final adapter = RoutedStubAdapter({'POST /v1/agenda': (201, eventJson)});
      final starts = DateTime(2026, 11, 13, 9);
      final ends = DateTime(2026, 11, 13, 10);

      await DioAgendaRepository(stubDio(adapter)).create(
        AgendaEventDraft(
          kind: 'activity',
          activityType: 'sport',
          title: 'Gimnasio',
          description: 'Rutina de fuerza',
          startsAt: starts,
          endsAt: ends,
          remindMinutesBefore: 15,
          recurrence: 'weekly',
        ),
      );

      expect(adapter.sentTo('POST /v1/agenda'), {
        'kind': 'activity',
        'activity_type': 'sport',
        'title': 'Gimnasio',
        'description': 'Rutina de fuerza',
        'starts_at': starts.toUtc().toIso8601String(),
        'ends_at': ends.toUtc().toIso8601String(),
        'remind_minutes_before': 15,
        'recurrence': 'weekly',
      });
    });

    test(
      'RF-8 sends only the changed field to PATCH /v1/agenda/{id}',
      () async {
        final adapter = RoutedStubAdapter({
          'PATCH /v1/agenda/e1': (200, eventJson),
        });

        await DioAgendaRepository(stubDio(adapter))
            .update('e1', {'description': 'nueva'});

        expect(adapter.sentTo('PATCH /v1/agenda/e1'), {'description': 'nueva'});
      },
    );

    test('RF-7 deletes with DELETE /v1/agenda/{id}', () async {
      final adapter = RoutedStubAdapter({'DELETE /v1/agenda/e1': (204, null)});

      await DioAgendaRepository(stubDio(adapter)).delete('e1');

      expect(adapter.requests.single.method, 'DELETE');
      expect(adapter.requests.single.path, '/v1/agenda/e1');
    });
  });

  group('screens', () {
    late _RecordingAgendaRepository agenda;
    late AppHarness app;

    setUp(() {
      agenda = _RecordingAgendaRepository();
      app = AppHarness(
        extraOverrides: [
          agendaRepositoryProvider.overrideWithValue(agenda),
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          recurringRepositoryProvider.overrideWithValue(
            DemoRecurringRepository(),
          ),
          notificationSettingsRepositoryProvider.overrideWithValue(
            DemoNotificationSettingsRepository(),
          ),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('RF-1 opens with the view saved in the preferences', (
      tester,
    ) async {
      app.container
          .read(preferencesProvider.notifier)
          .apply(const UserPreferences(agendaView: 'calendar'));

      await app.pump(tester, location: AppRoutes.agenda);

      expect(find.text('Próximos eventos'), findsOneWidget);
      expect(find.text('Ver todos'), findsOneWidget);
      expect(find.text('Hoy'), findsNothing);

      await tapVisible(tester, find.text('Ver todos'));
      expect(find.text('Hoy'), findsOneWidget);
    });

    testWidgets('RF-2 groups today and tomorrow with the three chips', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);

      expect(find.text('Hoy'), findsOneWidget);
      expect(find.text('Mañana'), findsOneWidget);
      expect(find.text('Reunión de equipo'), findsOneWidget);
      expect(find.text('Entrenamiento Gimnasio'), findsOneWidget);
      expect(find.text('Llamar al banco'), findsOneWidget);
      expect(find.text('Todo'), findsOneWidget);
      expect(find.text('Actividades'), findsOneWidget);
      expect(find.text('Pagos'), findsOneWidget);

      // "Pagos" keeps the fixed expenses as read-only rows; income excluded.
      await tapVisible(tester, find.text('Pagos'));
      expect(find.text('Alquiler'), findsOneWidget);
      expect(find.text('Streaming'), findsOneWidget);
      expect(find.text('Sueldo'), findsNothing);
      expect(find.text('Reunión de equipo'), findsNothing);

      // Tapping one opens its detail.
      await tapVisible(tester, find.text('Alquiler'));
      expect(find.byKey(const Key('recurring_form_save')), findsOneWidget);
    });

    testWidgets('RF-3 the calendar shows the month, the arrows and the '
        'upcoming events', (tester) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.text('Calendario'));

      expect(find.textContaining('${DateTime.now().year}'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_left), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right), findsOneWidget);
      // Week starts on Monday (weekStart: 1).
      expect(find.text('L'), findsOneWidget);
      expect(find.text('Próximos eventos'), findsOneWidget);
      expect(find.text('Ver todos'), findsOneWidget);

      await tapVisible(tester, find.text('Ver todos'));
      expect(find.text('Hoy'), findsOneWidget);
    });

    testWidgets('RF-4 a day opens the hours line and its event goes to the '
        'detail', (tester) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.text('Calendario'));
      await tapVisible(
        tester,
        find.byKey(Key('agenda_day_${DateTime.now().day}')),
      );

      expect(find.text('08:00'), findsOneWidget);
      expect(find.text('20:00'), findsOneWidget);
      expect(find.text('Reunión de equipo'), findsOneWidget);

      await tapVisible(tester, find.text('Reunión de equipo'));
      expect(find.text('Detalle de Actividad'), findsOneWidget);
      expect(find.text('Trabajo'), findsOneWidget);
    });

    testWidgets('RF-5 the form offers the segments, the type grid and the '
        'fields; the title is required', (tester) async {
      await app.pump(tester, location: AppRoutes.agendaNew);

      expect(find.text('Nueva Actividad'), findsOneWidget);
      expect(
        find.byKey(const Key('agenda_form_kind_activity')),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('agenda_form_kind_reminder')),
        findsOneWidget,
      );
      expect(find.byKey(const Key('agenda_form_title')), findsOneWidget);
      expect(find.byKey(const Key('agenda_form_description')), findsOneWidget);
      expect(
        find.byKey(const Key('agenda_form_schedule_payment')),
        findsOneWidget,
      );
      expect(find.text('Programar pago'), findsOneWidget);
      for (final label in [
        'Deporte',
        'Estudio',
        'Trabajo',
        'Reunión',
        'Cita',
        'Personal',
        'Más',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
      expect(find.text('Repetir (opcional)'), findsOneWidget);
      expect(find.text('Recordatorio'), findsWidgets);

      // An empty title is refused and nothing is created.
      await tapVisible(tester, find.byKey(const Key('agenda_form_save')));
      expect(find.text('El título es obligatorio'), findsOneWidget);
      expect(
        await agenda.getEvents(from: DateTime(2000), to: DateTime(2100)),
        hasLength(4),
      );

      // A reminder hides the activity type grid.
      await tapVisible(
        tester,
        find.byKey(const Key('agenda_form_kind_reminder')),
      );
      expect(find.byKey(const Key('agenda_form_type_sport')), findsNothing);
      expect(find.text('Deporte'), findsNothing);
    });

    testWidgets('RF-5 Programar pago opens Quick Add', (tester) async {
      await app.pump(tester, location: AppRoutes.agendaNew);

      await tapVisible(
        tester,
        find.byKey(const Key('agenda_form_schedule_payment')),
      );

      expect(find.byKey(const Key('quick_add_close')), findsOneWidget);
    });

    testWidgets('RF-6 saving creates the event and returns to the agenda', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.byKey(const Key('agenda_new')));
      expect(find.text('Nueva Actividad'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('agenda_form_title')),
        'Yoga',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('agenda_form_save')));

      expect(find.text('Nueva Actividad'), findsNothing);
      expect(find.text('Yoga'), findsOneWidget);
      expect(agenda.lastDraft?.title, 'Yoga');
      expect(agenda.lastDraft?.kind, 'activity');
    });

    testWidgets('RF-6 a rejected save shows the text of the code', (
      tester,
    ) async {
      agenda.createError = const ApiException(ApiException.validationError);

      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.byKey(const Key('agenda_new')));
      await tester.enterText(
        find.byKey(const Key('agenda_form_title')),
        'Cita mala',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('agenda_form_save')));

      expect(find.text('Los datos del evento no son válidos.'), findsOneWidget);
      // Still on the form.
      expect(find.text('Nueva Actividad'), findsOneWidget);
    });

    testWidgets('RF-7 the detail shows the event and deletes it after asking', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.text('Reunión de equipo'));

      expect(find.text('Detalle de Actividad'), findsOneWidget);
      expect(find.text('Trabajo'), findsOneWidget);
      expect(find.text('Fecha'), findsOneWidget);
      expect(find.text('Horario'), findsOneWidget);
      expect(find.text('Cada semana'), findsOneWidget);
      expect(find.text('15 minutos antes'), findsOneWidget);
      expect(
        find.text('Revisión semanal de objetivos y sprints'),
        findsOneWidget,
      );

      await tapVisible(tester, find.byKey(const Key('agenda_delete')));
      expect(find.text('¿Eliminar esta actividad?'), findsOneWidget);
      expect(find.byKey(const Key('agenda_delete_confirm')), findsOneWidget);
      expect(find.byKey(const Key('agenda_delete_cancel')), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('agenda_delete_confirm')));
      expect(agenda.deletedId, 'demo-1');
      expect(find.text('Detalle de Actividad'), findsNothing);
      expect(find.text('Reunión de equipo'), findsNothing);
    });

    testWidgets('RF-8 an edit sends only the changed field', (tester) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.text('Reunión de equipo'));
      await tapVisible(tester, find.byKey(const Key('agenda_edit')));
      expect(find.text('Editar Actividad'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('agenda_form_title')),
        'Reunión diaria',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const Key('agenda_form_save')));

      // Back on the detail, with the new title loaded again.
      expect(find.text('Editar Actividad'), findsNothing);
      expect(find.text('Detalle de Actividad'), findsOneWidget);
      expect(find.text('Reunión diaria'), findsOneWidget);
      expect(agenda.lastPatch, {'title': 'Reunión diaria'});
    });

    testWidgets('RF-9 the filter sheet filters the list by activity type', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.byTooltip('Filtros'));

      expect(find.text('Filtros'), findsOneWidget);
      expect(find.text('Tipo de actividad'), findsOneWidget);
      expect(find.text('Calendarios'), findsOneWidget);
      expect(find.text('Mi calendario'), findsOneWidget);
      expect(find.text('Google Calendar'), findsOneWidget);
      expect(find.text('Próximamente'), findsOneWidget);

      await tapVisible(
        tester,
        find.byKey(const Key('agenda_filter_type_sport')),
      );
      await tapVisible(tester, find.byKey(const Key('agenda_filter_apply')));

      expect(find.text('Entrenamiento Gimnasio'), findsOneWidget);
      expect(find.text('Reunión de equipo'), findsNothing);
      expect(find.text('Clase de Finanzas'), findsNothing);
      expect(find.text('Llamar al banco'), findsNothing);
      expect(app.container.read(agendaActivityTypeFiltersProvider), {'sport'});
    });

    testWidgets('RF-10 the sync screen marks Google Calendar as coming soon', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);
      await tapVisible(tester, find.byTooltip('Sincronización'));

      expect(find.text('Conecta tu calendario'), findsOneWidget);
      expect(find.text('Google Calendar'), findsOneWidget);
      expect(find.text('Próximamente'), findsOneWidget);
      expect(find.text('Integración en desarrollo (Fase 2)'), findsOneWidget);
      final toggle = tester.widget<Switch>(find.byType(Switch));
      expect(toggle.onChanged, isNull);
    });

    testWidgets('RF-11 the settings save the lead time and the default view', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agendaSettings);

      expect(find.text('Calendario externo'), findsOneWidget);
      expect(find.text('Google Calendar'), findsOneWidget);
      expect(find.text('Próximamente'), findsOneWidget);
      expect(find.text('Recordatorios'), findsOneWidget);
      expect(find.text('Tiempo de anticipación'), findsOneWidget);
      expect(find.text('Vista por defecto'), findsOneWidget);

      await tapVisible(tester, find.text('1 hora antes'));
      await tester.pumpAndSettle();
      expect(app.container.read(preferencesProvider).agendaReminderMinutes, 60);

      await tapVisible(tester, find.text('Calendario mensual'));
      await tester.pumpAndSettle();
      expect(app.container.read(preferencesProvider).agendaView, 'calendar');
      expect(
        app.container.read(agendaViewModeProvider),
        AgendaViewMode.calendar,
      );
    });

    testWidgets('RF-12 a network failure explains itself and the retry works', (
      tester,
    ) async {
      agenda.eventsFailures = 1;

      await app.pump(tester, location: AppRoutes.agenda);

      expect(
        find.text('Revisá tu conexión e intentá de nuevo'),
        findsOneWidget,
      );

      await tapVisible(tester, find.text('Reintentar'));
      expect(find.text('Hoy'), findsOneWidget);
    });

    testWidgets('RF-13 the voice microphone stays on the agenda root', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.agenda);

      expect(find.byKey(const Key('voice_fab')), findsOneWidget);
    });
  });
}
