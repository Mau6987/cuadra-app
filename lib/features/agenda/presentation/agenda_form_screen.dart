import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/data/agenda_repository.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_activity_labels.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_error_text.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';

class AgendaFormScreen extends ConsumerStatefulWidget {
  const AgendaFormScreen({this.eventId, super.key});

  final String? eventId;

  @override
  ConsumerState<AgendaFormScreen> createState() => _AgendaFormScreenState();
}

class _AgendaFormScreenState extends ConsumerState<AgendaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _kind = 'activity';
  String? _activityType = 'sport';
  late DateTime _startDate;
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;
  String _recurrence = 'none';
  int? _remindMinutes = 15;

  AgendaEvent? _original;
  bool _saving = false;
  String? _errorMessage;

  bool get _isEditing => widget.eventId != null;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _startDate = DateTime(now.year, now.month, now.day);
    // Slots computed with a duration so hour + 2 never exceeds 23.
    final startSlot = now.add(const Duration(hours: 1));
    final endSlot = now.add(const Duration(hours: 2));
    _startTime = TimeOfDay(hour: startSlot.hour, minute: 0);
    _endTime = TimeOfDay(hour: endSlot.hour, minute: 0);

    if (_isEditing) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadEvent());
    }
  }

  Future<void> _loadEvent() async {
    try {
      final event = await ref
          .read(agendaRepositoryProvider)
          .getEvent(widget.eventId!);
      _original = event;
      setState(() {
        _kind = event.kind;
        _activityType = event.activityType ?? 'sport';
        _titleController.text = event.title;
        _descriptionController.text = event.description ?? '';
        final localStart = event.startsAt.toLocal();
        final localEnd = event.endsAt.toLocal();
        _startDate = DateTime(
          localStart.year,
          localStart.month,
          localStart.day,
        );
        _startTime = TimeOfDay(
          hour: localStart.hour,
          minute: localStart.minute,
        );
        _endTime = TimeOfDay(hour: localEnd.hour, minute: localEnd.minute);
        _recurrence = event.recurrence;
        _remindMinutes = event.remindMinutesBefore;
      });
    } on Exception {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() => _errorMessage = l10n.agendaFormLoadError);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final startsAt = DateTime(
      _startDate.year,
      _startDate.month,
      _startDate.day,
      _startTime.hour,
      _startTime.minute,
    );

    var endsAt = DateTime(
      _startDate.year,
      _startDate.month,
      _startDate.day,
      _endTime.hour,
      _endTime.minute,
    );

    if (endsAt.isBefore(startsAt) || endsAt.isAtSameMomentAs(startsAt)) {
      endsAt = startsAt.add(const Duration(minutes: 30));
    }

    final draft = AgendaEventDraft(
      kind: _kind,
      activityType: _kind == 'activity' ? _activityType : null,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      startsAt: startsAt,
      endsAt: endsAt,
      remindMinutesBefore: _remindMinutes,
      recurrence: _recurrence,
      recurrenceUntil: _original?.recurrenceUntil,
    );

    setState(() {
      _saving = true;
      _errorMessage = null;
    });

    try {
      final actions = ref.read(agendaActionsProvider.notifier);
      if (_isEditing) {
        // RF-8: the PATCH carries only what the user changed.
        await actions.update(widget.eventId!, _changedFields(draft));
      } else {
        await actions.create(draft);
      }
      if (mounted) context.pop();
    } on Exception catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        setState(() {
          _saving = false;
          _errorMessage = agendaErrorText(l10n, e);
        });
      }
    }
  }

  /// The PATCH body: only the fields that differ from the loaded event. A
  /// field the form cleared goes as an explicit `null`, because the API keeps
  /// what it does not receive (RF-8).
  Map<String, dynamic> _changedFields(AgendaEventDraft draft) {
    final original = _original!;
    final before = AgendaEventDraft(
      kind: original.kind,
      activityType: original.activityType,
      title: original.title,
      description: original.description,
      startsAt: original.startsAt.toLocal(),
      endsAt: original.endsAt.toLocal(),
      remindMinutesBefore: original.remindMinutesBefore,
      recurrence: original.recurrence,
      recurrenceUntil: original.recurrenceUntil,
    ).toJson();
    final next = draft.toJson();
    return {
      for (final entry in next.entries)
        if (before[entry.key] != entry.value) entry.key: entry.value,
      for (final key in const [
        'description',
        'activity_type',
        'remind_minutes_before',
      ])
        if (before.containsKey(key) && !next.containsKey(key)) key: null,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? l10n.agendaEditTitle : l10n.agendaNewTitle),
        centerTitle: true,
      ),
      body: GlassBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                if (_errorMessage != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.danger.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: TextStyle(color: colors.danger, fontSize: 13),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                // Selector: Actividad / Recordatorio
                GlassCard(
                  padding: const EdgeInsets.all(4),
                  radius: 16,
                  child: Row(
                    children: [
                      Expanded(
                        child: _SegmentItem(
                          key: const Key('agenda_form_kind_activity'),
                          label: l10n.agendaActivity,
                          selected: _kind == 'activity',
                          onTap: () => setState(() => _kind = 'activity'),
                        ),
                      ),
                      Expanded(
                        child: _SegmentItem(
                          key: const Key('agenda_form_kind_reminder'),
                          label: l10n.agendaReminder,
                          selected: _kind == 'reminder',
                          onTap: () => setState(() => _kind = 'reminder'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Grilla de tipos (RF-5)
                if (_kind == 'activity') ...[
                  Text(
                    l10n.agendaActivityTypeLabel,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _ActivityTypeGrid(
                    selectedType: _activityType,
                    onSelectType: (type) {
                      setState(() => _activityType = type);
                    },
                    onSchedulePayment: () => context.push(AppRoutes.quickAdd),
                  ),
                  const SizedBox(height: 20),
                ],
                // Título
                TextFormField(
                  key: const Key('agenda_form_title'),
                  controller: _titleController,
                  decoration: InputDecoration(
                    labelText: l10n.agendaTitleLabel,
                    hintText: l10n.agendaTitleHint,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.agendaTitleRequired;
                    }
                    if (value.trim().length > 120) {
                      return l10n.agendaTitleMaxLength;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Descripción
                TextFormField(
                  key: const Key('agenda_form_description'),
                  controller: _descriptionController,
                  maxLines: 2,
                  decoration: InputDecoration(
                    labelText: l10n.agendaDescriptionLabel,
                    hintText: l10n.agendaDescriptionHint,
                  ),
                ),
                const SizedBox(height: 20),
                // Fecha
                GlassCard(
                  padding: const EdgeInsets.all(14),
                  radius: 16,
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _startDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2035),
                    );
                    if (picked != null) {
                      setState(() => _startDate = picked);
                    }
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 20),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.agendaFieldDate,
                            style: theme.textTheme.bodySmall,
                          ),
                          Text(
                            DateFormat(
                              'EEEE, d MMMM yyyy',
                              Localizations.localeOf(context).toLanguageTag(),
                            ).format(_startDate),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                // Horario de Inicio y Fin
                Row(
                  children: [
                    Expanded(
                      child: GlassCard(
                        padding: const EdgeInsets.all(14),
                        radius: 16,
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: _startTime,
                          );
                          if (picked != null) {
                            setState(() => _startTime = picked);
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.agendaFieldFrom,
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              _startTime.format(context),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: GlassCard(
                        padding: const EdgeInsets.all(14),
                        radius: 16,
                        onTap: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: _endTime,
                          );
                          if (picked != null) {
                            setState(() => _endTime = picked);
                          }
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.agendaFieldUntil,
                              style: theme.textTheme.bodySmall,
                            ),
                            Text(
                              _endTime.format(context),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Repetición
                DropdownButtonFormField<String>(
                  initialValue: _recurrence,
                  decoration: InputDecoration(
                    labelText: l10n.agendaRepeatLabel,
                    prefixIcon: const Icon(Icons.repeat),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'none',
                      child: Text(l10n.agendaRecurrenceNone),
                    ),
                    DropdownMenuItem(
                      value: 'weekly',
                      child: Text(l10n.agendaRecurrenceWeekly),
                    ),
                    DropdownMenuItem(
                      value: 'monthly',
                      child: Text(l10n.agendaRecurrenceMonthly),
                    ),
                    DropdownMenuItem(
                      value: 'yearly',
                      child: Text(l10n.agendaRecurrenceYearly),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _recurrence = val);
                  },
                ),
                const SizedBox(height: 16),
                // Recordatorio
                DropdownButtonFormField<int?>(
                  initialValue: _remindMinutes,
                  decoration: InputDecoration(
                    labelText: l10n.agendaReminder,
                    prefixIcon: const Icon(Icons.notifications_outlined),
                  ),
                  items: [
                    DropdownMenuItem(child: Text(l10n.agendaReminderNone)),
                    DropdownMenuItem(
                      value: 0,
                      child: Text(l10n.agendaReminderAtEvent),
                    ),
                    DropdownMenuItem(
                      value: 15,
                      child: Text(l10n.agendaReminderMinutes(15)),
                    ),
                    DropdownMenuItem(
                      value: 30,
                      child: Text(l10n.agendaReminderMinutes(30)),
                    ),
                    DropdownMenuItem(
                      value: 60,
                      child: Text(l10n.agendaReminderHour),
                    ),
                    DropdownMenuItem(
                      value: 1440,
                      child: Text(l10n.agendaReminderDay),
                    ),
                  ],
                  onChanged: (val) => setState(() => _remindMinutes = val),
                ),
                const SizedBox(height: 32),
                PrimaryButton(
                  buttonKey: const Key('agenda_form_save'),
                  label: _saving
                      ? l10n.agendaSaving
                      : (_isEditing
                            ? l10n.agendaSaveChanges
                            : l10n.agendaCreate),
                  onPressed: _saving ? null : _save,
                  busy: _saving,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SegmentItem extends StatelessWidget {
  const _SegmentItem({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: selected ? colors.segmentSelected : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? colors.onSegmentSelected
                : theme.textTheme.bodyMedium?.color,
          ),
        ),
      ),
    );
  }
}

class _ActivityTypeGrid extends StatelessWidget {
  const _ActivityTypeGrid({
    required this.selectedType,
    required this.onSelectType,
    required this.onSchedulePayment,
  });

  final String? selectedType;
  final ValueChanged<String> onSelectType;
  final VoidCallback onSchedulePayment;

  static const _types = [
    'sport',
    'study',
    'work',
    'meeting',
    'date',
    'personal',
    'other',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        // Botón especial: Programar un pago (abre Quick Add)
        ActionChip(
          key: const Key('agenda_form_schedule_payment'),
          avatar: const Icon(
            Icons.payments_outlined,
            size: 16,
            color: Color(0xFFE2A93C),
          ),
          label: Text(l10n.agendaSchedulePayment),
          onPressed: onSchedulePayment,
        ),
        for (final type in _types)
          ChoiceChip(
            key: Key('agenda_form_type_$type'),
            avatar: Icon(
              ActivityTypeVisuals.iconFor(type),
              size: 16,
              color: selectedType == type
                  ? Colors.white
                  : ActivityTypeVisuals.colorFor(type),
            ),
            label: Text(agendaActivityTypeLabel(l10n, type)),
            selected: selectedType == type,
            selectedColor: ActivityTypeVisuals.colorFor(type),
            labelStyle: TextStyle(
              color: selectedType == type ? Colors.white : null,
              fontWeight: FontWeight.w500,
            ),
            onSelected: (_) => onSelectType(type),
          ),
      ],
    );
  }
}
