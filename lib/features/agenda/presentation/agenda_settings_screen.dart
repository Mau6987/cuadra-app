import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';
import 'package:moneymap_app/features/notifications/presentation/notification_settings_controller.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

class AgendaSettingsScreen extends ConsumerWidget {
  const AgendaSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);
    final prefs = ref.watch(preferencesProvider);
    final noticesAsync = ref.watch(notificationSettingsProvider);

    final reminderSetting = noticesAsync.value
        ?.where((s) => s.type == 'agenda.reminder')
        .firstOrNull;
    final isReminderEnabled = reminderSetting?.enabled ?? true;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.agendaSettingsTitle), centerTitle: true),
      body: GlassBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Calendario externo, marcador de la fase 2 (RF-11).
              Text(
                l10n.agendaExternalCalendar,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                radius: 18,
                child: Row(
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      size: 24,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.agendaGoogleCalendar,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            l10n.agendaComingSoon,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Switch.adaptive(value: false, onChanged: null),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Notificaciones y avisos (RF-11)
              Text(
                l10n.agendaRemindersSection,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                radius: 18,
                child: Row(
                  children: [
                    Icon(
                      Icons.notifications_active_outlined,
                      size: 24,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.agendaRemindersTitle,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            l10n.agendaRemindersLead,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.mutedText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch.adaptive(
                      value: isReminderEnabled,
                      onChanged:
                          reminderSetting == null || !reminderSetting.canDisable
                          ? null
                          : (val) {
                              unawaited(
                                ref
                                    .read(notificationSettingsProvider.notifier)
                                    .toggle(reminderSetting, enabled: val),
                              );
                            },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Tiempo de anticipación de recordatorios (RF-11)
              Text(
                l10n.agendaLeadTime,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              GlassCard(
                padding: const EdgeInsets.all(8),
                radius: 18,
                child: RadioGroup<int>(
                  groupValue: prefs.agendaReminderMinutes,
                  onChanged: (val) {
                    if (val == null) return;
                    unawaited(
                      ref
                          .read(preferencesProvider.notifier)
                          .change(prefs.copyWith(agendaReminderMinutes: val)),
                    );
                  },
                  child: Column(
                    children: [
                      for (final (min, label) in [
                        (15, l10n.agendaReminderMinutes(15)),
                        (30, l10n.agendaReminderMinutes(30)),
                        (60, l10n.agendaReminderHour),
                        (1440, l10n.agendaReminderDay),
                      ]) ...[
                        RadioListTile<int>(
                          value: min,
                          title: Text(label),
                          dense: true,
                        ),
                        if (min != 1440) const Divider(height: 1),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Vista por defecto (RF-11)
              Text(
                l10n.agendaDefaultView,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              GlassCard(
                padding: const EdgeInsets.all(8),
                radius: 18,
                child: RadioGroup<String>(
                  groupValue: prefs.agendaView,
                  onChanged: (val) {
                    if (val == null) return;
                    unawaited(
                      ref
                          .read(preferencesProvider.notifier)
                          .change(prefs.copyWith(agendaView: val)),
                    );
                    ref
                        .read(agendaViewModeProvider.notifier)
                        .setMode(
                          val == 'calendar'
                              ? AgendaViewMode.calendar
                              : AgendaViewMode.list,
                        );
                  },
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        value: 'list',
                        title: Text(l10n.agendaViewListDay),
                        dense: true,
                      ),
                      const Divider(height: 1),
                      RadioListTile<String>(
                        value: 'calendar',
                        title: Text(l10n.agendaViewCalendarMonth),
                        dense: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
