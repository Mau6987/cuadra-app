import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';

/// How many months back the month chip offers (BUG-025).
const _monthsBack = 12;

/// "Octubre 2026", capitalized.
String monthTitle(BuildContext context, DateTime month) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final text = DateFormat('MMMM y', locale).format(month);
  return text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}

/// BUG-025: the month chip opens the last months; the current one goes back
/// to the period, another one shows that month's summary.
Future<void> showMonthPicker(BuildContext context, WidgetRef ref) {
  final now = ref.read(clockProvider)();
  final current = DateTime(now.year, now.month);
  final shown = ref.read(mapMonthProvider);
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (var i = 0; i < _monthsBack; i++)
              Builder(
                builder: (context) {
                  final month = DateTime(current.year, current.month - i);
                  final selected = shown == null ? i == 0 : shown == month;
                  return ListTile(
                    key: Key(
                      'map_month_${DateFormat('yyyy-MM').format(month)}',
                    ),
                    title: Text(
                      i == 0
                          ? l10n.mapThisMonth(monthTitle(context, month))
                          : monthTitle(context, month),
                    ),
                    trailing: selected ? const Icon(Icons.check) : null,
                    onTap: () {
                      final months = ref.read(mapMonthProvider.notifier);
                      i == 0 ? months.backToNow() : months.open(month);
                      Navigator.of(context).pop();
                    },
                  );
                },
              ),
          ],
        ),
      );
    },
  );
}

/// BUG-025: what one past month looked like in [currency], from the API,
/// with the way to its movements and back to now. Safe to Spend, "Por
/// pagar" and the Forecast belong to the current period, so they are not
/// here.
class PastMonthView extends ConsumerWidget {
  const PastMonthView({required this.currency, required this.month, super.key});

  final MapCurrency currency;
  final DateTime month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final period = DateFormat('yyyy-MM').format(month);
    final position = ref.watch(mapMonthPositionProvider((currency, period)));
    return Column(
      key: const Key('map_past_month'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          monthTitle(context, month),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.mapPastMonthNote,
          style: TextStyle(fontSize: 12, color: colors.mutedText),
        ),
        const SizedBox(height: 12),
        switch (position) {
          AsyncData(:final value) => GlassCard(
            radius: 26,
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Line(l10n.mapIncome, value.income, currency, prefix: '+'),
                _Line(l10n.mapExpenses, value.expenses, currency, prefix: '−'),
                _Line(l10n.mapFlowGoals, value.saved, currency),
                const Divider(height: 20),
                _Line(l10n.mapPastMonthBalance, value.balance, currency),
              ],
            ),
          ),
          AsyncError() => RetryCard(
            message: l10n.mapError,
            onRetry: () =>
                ref.invalidate(mapMonthPositionProvider((currency, period))),
          ),
          _ => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
        },
        const SizedBox(height: 14),
        // "Si quiere más detalle": the month's movements, already filtered.
        PrimaryButton(
          buttonKey: const Key('map_past_month_movements'),
          label: l10n.mapPastMonthMovements(monthTitle(context, month)),
          onPressed: () {
            final today = ref.read(clockProvider)();
            ref
                .read(movementsQueryProvider.notifier)
                .apply(
                  const MovementsQuery().withDates(
                    MovementsDates.range,
                    today: today,
                    from: month,
                    to: DateTime(month.year, month.month + 1, 0),
                  ),
                );
            context.go(AppRoutes.movements);
          },
        ),
        const SizedBox(height: 8),
        TextButton(
          key: const Key('map_back_to_now'),
          onPressed: () => ref.read(mapMonthProvider.notifier).backToNow(),
          child: Text(l10n.mapBackToNow),
        ),
      ],
    );
  }
}

class _Line extends StatelessWidget {
  const _Line(this.label, this.money, this.currency, {this.prefix = ''});

  final String label;
  final Money money;
  final MapCurrency currency;
  final String prefix;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        MoneyText(
          money,
          symbol: currency.label,
          prefix: prefix,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ],
    ),
  );
}
