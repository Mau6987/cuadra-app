import 'dart:async';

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
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_delete_sheet.dart';

class AgendaDetailScreen extends ConsumerStatefulWidget {
  const AgendaDetailScreen({required this.eventId, super.key});

  final String eventId;

  @override
  ConsumerState<AgendaDetailScreen> createState() => _AgendaDetailScreenState();
}

class _AgendaDetailScreenState extends ConsumerState<AgendaDetailScreen> {
  AgendaEvent? _event;
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final item = await ref
          .read(agendaRepositoryProvider)
          .getEvent(widget.eventId);
      if (mounted) {
        setState(() {
          _event = item;
          _loading = false;
        });
      }
    } on Exception catch (error) {
      if (mounted) {
        setState(() {
          _error = error;
          _loading = false;
        });
      }
    }
  }

  Future<void> _delete() async {
    if (_event == null) return;
    final confirmed = await showAgendaDeleteSheet(context, event: _event!);
    if (confirmed && mounted) {
      await ref.read(agendaActionsProvider.notifier).delete(_event!.id);
      if (mounted) context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);

    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_error != null || _event == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _error != null
                    ? agendaErrorText(l10n, _error!)
                    : l10n.agendaEventNotFound,
              ),
              const SizedBox(height: 12),
              PrimaryButton(label: l10n.commonRetry, onPressed: _load),
            ],
          ),
        ),
      );
    }

    final event = _event!;
    final start = DateFormat.Hm().format(event.startsAt.toLocal());
    final end = DateFormat.Hm().format(event.endsAt.toLocal());
    final timeStr = '$start - $end';
    final dateStr = DateFormat(
      'EEEE, d MMMM yyyy',
      Localizations.localeOf(context).toLanguageTag(),
    ).format(event.startsAt.toLocal());

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.agendaDetailTitle),
        centerTitle: true,
        actions: [
          IconButton(
            key: const Key('agenda_edit'),
            icon: const Icon(Icons.edit_outlined),
            tooltip: l10n.agendaEdit,
            onPressed: () async {
              await context.push(AppRoutes.agendaEventEdit(event.id));
              await _load();
            },
          ),
          IconButton(
            key: const Key('agenda_delete'),
            icon: Icon(Icons.delete_outline, color: colors.danger),
            tooltip: l10n.agendaDelete,
            onPressed: _delete,
          ),
        ],
      ),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
            children: [
              // Encabezado con icono y tipo
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: event.color.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(event.icon, color: event.color, size: 32),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      event.title,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: event.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        event.isReminder
                            ? l10n.agendaReminder
                            : agendaActivityTypeLabel(l10n, event.activityType),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: event.color,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // Datos del evento
              GlassCard(
                padding: const EdgeInsets.all(16),
                radius: 20,
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.calendar_today_outlined,
                      label: l10n.agendaFieldDate,
                      value: dateStr,
                    ),
                    const Divider(height: 20),
                    _DetailRow(
                      icon: Icons.access_time,
                      label: l10n.agendaFieldSchedule,
                      value: timeStr,
                    ),
                    const Divider(height: 20),
                    _DetailRow(
                      icon: Icons.repeat,
                      label: l10n.agendaFieldRecurrence,
                      value: _formatRecurrence(l10n, event.recurrence),
                    ),
                    const Divider(height: 20),
                    _DetailRow(
                      icon: Icons.notifications_none,
                      label: l10n.agendaReminder,
                      value: _formatReminder(l10n, event.remindMinutesBefore),
                    ),
                    if (event.description != null &&
                        event.description!.isNotEmpty) ...[
                      const Divider(height: 20),
                      _DetailRow(
                        icon: Icons.notes,
                        label: l10n.agendaFieldDescription,
                        value: event.description!,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatRecurrence(AppLocalizations l10n, String recurrence) {
    return switch (recurrence) {
      'weekly' => l10n.agendaRecurrenceWeekly,
      'monthly' => l10n.agendaRecurrenceMonthly,
      'yearly' => l10n.agendaRecurrenceYearly,
      _ => l10n.agendaRecurrenceNone,
    };
  }

  String _formatReminder(AppLocalizations l10n, int? minutes) {
    if (minutes == null) return l10n.agendaReminderNone;
    if (minutes == 0) return l10n.agendaReminderAtEvent;
    if (minutes < 60) return l10n.agendaReminderMinutes(minutes);
    if (minutes == 60) return l10n.agendaReminderHour;
    if (minutes == 1440) return l10n.agendaReminderDay;
    return l10n.agendaReminderHours(minutes ~/ 60);
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors =
        Theme.of(context).extension<MoneyMapColors>() ?? MoneyMapColors.light;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colors.mutedText),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
