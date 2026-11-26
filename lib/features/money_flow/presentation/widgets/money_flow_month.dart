import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// "Oct", or "Oct 2025" for a month of another year.
String moneyFlowMonthLabel(BuildContext context, DateTime month, DateTime now) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final pattern = month.year == now.year ? 'MMM' : 'MMM y';
  final text = DateFormat(pattern, locale).format(month).replaceAll('.', '');
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

/// The mockup's "Oct ▾" pill: the month shown; a tap picks another one.
class MoneyFlowMonthPill extends StatelessWidget {
  const MoneyFlowMonthPill({
    required this.month,
    required this.now,
    required this.onChanged,
    super.key,
  });

  /// The month shown; null is the current period.
  final DateTime? month;
  final DateTime now;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) {
    final current = DateTime(now.year, now.month);
    return GlassCard(
      radius: 19,
      padding: EdgeInsets.zero,
      onTap: () async {
        final picked = await showModalBottomSheet<DateTime>(
          context: context,
          showDragHandle: true,
          isScrollControlled: true,
          builder: (_) => _MonthSheet(selected: month ?? current, now: now),
        );
        if (picked == null) return;
        onChanged(picked == current ? null : picked);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              moneyFlowMonthLabel(context, month ?? current, now),
              key: const Key('money_flow_month'),
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.expand_more, size: 16),
          ],
        ),
      ),
    );
  }
}

/// The last twelve months, the current one first.
class _MonthSheet extends StatelessWidget {
  const _MonthSheet({required this.selected, required this.now});

  final DateTime selected;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final months = [
      for (var i = 0; i < 12; i++) DateTime(now.year, now.month - i),
    ];
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(
                l10n.moneyFlowMonth,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final month in months)
                    ListTile(
                      key: Key('money_flow_month_${month.year}_${month.month}'),
                      title: Text(
                        toBeginningOfSentenceCase(
                          DateFormat(
                            'MMMM y',
                            Localizations.localeOf(context).toLanguageTag(),
                          ).format(month),
                        ),
                      ),
                      selected: month == selected,
                      trailing: month == selected
                          ? const Icon(Icons.check_rounded)
                          : null,
                      onTap: () => Navigator.of(context).pop(month),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
