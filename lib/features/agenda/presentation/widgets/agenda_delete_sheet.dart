import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/agenda/domain/agenda_event.dart';

Future<bool> showAgendaDeleteSheet(
  BuildContext context, {
  required AgendaEvent event,
}) async {
  final deleted = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) => _AgendaDeleteSheet(event: event),
  );
  return deleted ?? false;
}

class _AgendaDeleteSheet extends StatelessWidget {
  const _AgendaDeleteSheet({required this.event});

  final AgendaEvent event;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<MoneyMapColors>() ?? MoneyMapColors.light;
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.agendaDeleteTitle,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.agendaDeleteBody(event.title),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.mutedText,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton(
              key: const Key('agenda_delete_confirm'),
              onPressed: () => Navigator.of(context).pop(true),
              style: FilledButton.styleFrom(backgroundColor: colors.danger),
              child: Text(l10n.agendaDelete),
            ),
            const SizedBox(height: 10),
            TextButton(
              key: const Key('agenda_delete_cancel'),
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(
                l10n.agendaCancel,
                style: TextStyle(color: colors.mutedText),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
