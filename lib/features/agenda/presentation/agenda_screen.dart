import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/main_nav_bar.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_error_text.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_providers.dart';
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_calendar_view.dart';
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_day_view.dart';
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_filter_sheet.dart';
import 'package:moneymap_app/features/agenda/presentation/widgets/agenda_list_view.dart';
import 'package:moneymap_app/features/voice/presentation/voice_fab.dart';

class AgendaScreen extends ConsumerWidget {
  const AgendaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);
    final viewMode = ref.watch(agendaViewModeProvider);
    final chip = ref.watch(agendaChipFilterProvider);
    final eventsAsync = ref.watch(agendaEventsProvider);

    return Scaffold(
      body: GlassBackground(
        child: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: () async {
              ref
                ..invalidate(agendaEventsProvider)
                ..invalidate(upcomingAgendaEventsProvider);
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Barra superior con título y acciones
                        Row(
                          children: [
                            Text(
                              l10n.navAgenda,
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              icon: const Icon(Icons.sync),
                              tooltip: l10n.agendaSync,
                              onPressed: () =>
                                  context.push(AppRoutes.agendaSync),
                            ),
                            IconButton(
                              icon: const Icon(Icons.tune_outlined),
                              tooltip: l10n.agendaFilters,
                              onPressed: () => showAgendaFilterSheet(context),
                            ),
                            IconButton(
                              icon: const Icon(Icons.settings_outlined),
                              tooltip: l10n.agendaSettingsTooltip,
                              onPressed: () =>
                                  context.push(AppRoutes.agendaSettings),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        // Selector de Vista (Lista / Calendario / Día)
                        _ViewModeSelector(
                          current: viewMode,
                          onChanged: (mode) {
                            ref
                                .read(agendaViewModeProvider.notifier)
                                .setMode(mode);
                          },
                        ),
                        const SizedBox(height: 12),
                        // Chips de filtrado: Todo / Actividades / Pagos
                        _FilterChipsRow(
                          current: chip,
                          onChanged: (selected) {
                            ref
                                .read(agendaChipFilterProvider.notifier)
                                .setChip(selected);
                          },
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverToBoxAdapter(
                    child: eventsAsync.when(
                      data: (events) {
                        return switch (viewMode) {
                          AgendaViewMode.list => AgendaListView(events: events),
                          AgendaViewMode.calendar => AgendaCalendarView(
                            events: events,
                          ),
                          AgendaViewMode.day => AgendaDayView(events: events),
                        };
                      },
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(40),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      error: (err, _) => Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Text(
                              agendaErrorText(l10n, err),
                              style: TextStyle(color: colors.danger),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            PrimaryButton(
                              label: l10n.commonRetry,
                              onPressed: () =>
                                  ref.invalidate(agendaEventsProvider),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            key: const Key('agenda_new'),
            heroTag: 'agenda_add_fab',
            onPressed: () => context.push(AppRoutes.agendaNew),
            tooltip: l10n.agendaCreate,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 12),
          const VoiceFab(),
        ],
      ),
      bottomNavigationBar: const MainNavBar(current: MainTab.agenda),
    );
  }
}

class _ViewModeSelector extends StatelessWidget {
  const _ViewModeSelector({required this.current, required this.onChanged});

  final AgendaViewMode current;
  final ValueChanged<AgendaViewMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);

    return GlassCard(
      padding: const EdgeInsets.all(4),
      radius: 16,
      child: Row(
        children: [
          _ModeItem(
            label: l10n.agendaViewList,
            selected: current == AgendaViewMode.list,
            onTap: () => onChanged(AgendaViewMode.list),
            colors: colors,
            theme: theme,
          ),
          _ModeItem(
            label: l10n.agendaViewCalendar,
            selected: current == AgendaViewMode.calendar,
            onTap: () => onChanged(AgendaViewMode.calendar),
            colors: colors,
            theme: theme,
          ),
          _ModeItem(
            label: l10n.agendaViewDay,
            selected: current == AgendaViewMode.day,
            onTap: () => onChanged(AgendaViewMode.day),
            colors: colors,
            theme: theme,
          ),
        ],
      ),
    );
  }
}

class _ModeItem extends StatelessWidget {
  const _ModeItem({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.colors,
    required this.theme,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final MoneyMapColors colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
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
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected
                  ? colors.onSegmentSelected
                  : theme.textTheme.bodyMedium?.color,
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterChipsRow extends StatelessWidget {
  const _FilterChipsRow({required this.current, required this.onChanged});

  final String current;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      ('all', l10n.agendaFilterAll),
      ('activities', l10n.agendaFilterActivities),
      ('payments', l10n.agendaFilterPayments),
    ];

    return Wrap(
      spacing: 8,
      children: [
        for (final (key, label) in items)
          ChoiceChip(
            label: Text(label),
            selected: current == key,
            onSelected: (_) => onChanged(key),
          ),
      ],
    );
  }
}
