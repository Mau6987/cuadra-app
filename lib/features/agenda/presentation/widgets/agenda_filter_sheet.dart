import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_activity_labels.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';

Future<void> showAgendaFilterSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => const _AgendaFilterSheet(),
  );
}

class _AgendaFilterSheet extends ConsumerStatefulWidget {
  const _AgendaFilterSheet();

  @override
  ConsumerState<_AgendaFilterSheet> createState() => _AgendaFilterSheetState();
}

class _AgendaFilterSheetState extends ConsumerState<_AgendaFilterSheet> {
  late Set<String> _selectedTypes;
  late String _selectedCalendar;

  @override
  void initState() {
    super.initState();
    _selectedTypes = Set.from(ref.read(agendaActivityTypeFiltersProvider));
    _selectedCalendar = ref.read(agendaCalendarFilterProvider);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.agendaFilters,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedTypes.clear();
                      _selectedCalendar = 'my';
                    });
                  },
                  child: Text(
                    l10n.agendaClearFilters,
                    style: TextStyle(color: colors.mutedText),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              l10n.agendaActivityTypeLabel,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final type in ActivityTypeVisuals.allTypes)
                  FilterChip(
                    key: Key('agenda_filter_type_$type'),
                    label: Text(agendaActivityTypeLabel(l10n, type)),
                    selected: _selectedTypes.contains(type),
                    avatar: Icon(
                      ActivityTypeVisuals.iconFor(type),
                      size: 16,
                      color: _selectedTypes.contains(type)
                          ? Colors.white
                          : ActivityTypeVisuals.colorFor(type),
                    ),
                    selectedColor: ActivityTypeVisuals.colorFor(type),
                    labelStyle: TextStyle(
                      color: _selectedTypes.contains(type)
                          ? Colors.white
                          : theme.textTheme.bodyMedium?.color,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTypes.add(type);
                        } else {
                          _selectedTypes.remove(type);
                        }
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              l10n.agendaCalendars,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              radius: 16,
              child: RadioGroup<String>(
                groupValue: _selectedCalendar,
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCalendar = val);
                },
                child: Column(
                  children: [
                    RadioListTile<String>(
                      value: 'my',
                      title: Text(l10n.agendaMyCalendar),
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    const Divider(height: 1),
                    RadioListTile<String>(
                      value: 'google',
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      enabled: false, // Deshabilitado en fase 1
                      title: Row(
                        children: [
                          Text(l10n.agendaGoogleCalendar),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.warning.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              l10n.agendaComingSoon,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: colors.onWarning,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              buttonKey: const Key('agenda_filter_apply'),
              label: l10n.agendaApplyFilters,
              onPressed: () {
                ref
                    .read(agendaActivityTypeFiltersProvider.notifier)
                    .setFilters(_selectedTypes);
                ref
                    .read(agendaCalendarFilterProvider.notifier)
                    .setCalendar(_selectedCalendar);
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
