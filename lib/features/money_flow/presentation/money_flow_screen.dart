import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';
import 'package:moneymap_app/features/money_flow/presentation/money_flow_providers.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_categories.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_chart.dart';
import 'package:moneymap_app/features/money_flow/presentation/widgets/money_flow_month.dart';

/// The mockup "Money Flow": where the period's income went — Necesidades,
/// Estilo de vida, Metas and Disponible — in one currency and one month,
/// with a picker when the user has more than one currency (spec 004, RF-6
/// to RF-13).
class MoneyFlowScreen extends ConsumerStatefulWidget {
  const MoneyFlowScreen({this.currencyCode, super.key});

  /// The currency the Map showed (RF-17); the main one when missing.
  final String? currencyCode;

  @override
  ConsumerState<MoneyFlowScreen> createState() => _MoneyFlowScreenState();
}

class _MoneyFlowScreenState extends ConsumerState<MoneyFlowScreen> {
  String? _code;
  MoneyFlowGroup _group = MoneyFlowGroup.needs;

  /// Null: the current period.
  DateTime? _month;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(accountsOverviewProvider);
    final currencies = <CurrencyInfo>[
      for (final (currency, _)
          in overview.value?.byCurrency ?? const <(CurrencyInfo, Object)>[])
        currency,
    ];
    final currency = currencies.isEmpty
        ? null
        : currencies.firstWhere(
            (c) => c.code == (_code ?? widget.currencyCode),
            orElse: () => currencies.first,
          );
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.moneyFlowTitle,
              backKey: const Key('money_flow_back'),
              action: MoneyFlowMonthPill(
                month: _month,
                now: ref.watch(clockProvider)(),
                onChanged: (month) => setState(() => _month = month),
              ),
            ),
            const SizedBox(height: 14),
            if (currencies.length > 1) ...[
              _CurrencyChips(
                currencies: currencies,
                selected: currency!,
                onSelected: (c) => setState(() => _code = c.code),
              ),
              const SizedBox(height: 14),
            ],
            ...switch (overview) {
              AsyncError(:final error) => [_retry(l10n, error)],
              AsyncData() when currency == null => [
                Text(l10n.moneyFlowNoAccounts, textAlign: TextAlign.center),
              ],
              AsyncData() => _report(context, currency!),
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _report(BuildContext context, CurrencyInfo currency) {
    final l10n = AppLocalizations.of(context);
    final label = ref
        .watch(accountsOverviewProvider)
        .requireValue
        .catalog
        .labelOf(currency.code);
    final query = (currency, _month);
    return switch (ref.watch(moneyFlowReportProvider(query))) {
      AsyncData(:final value) => [
        MoneyFlowChart(
          report: value,
          label: label,
          selected: _group,
          onGroup: (group) => setState(() => _group = group),
        ),
        const SizedBox(height: 14),
        MoneyFlowCategories(group: _group, query: query, label: label),
      ],
      AsyncError(:final error) => [_retry(l10n, error, query)],
      _ => const [LoadingBlock()],
    };
  }

  Widget _retry(AppLocalizations l10n, Object error, [MoneyFlowKey? q]) =>
      RetryCard(
        message: accountErrorText(l10n, error),
        retryKey: const Key('money_flow_retry'),
        onRetry: () {
          ref.invalidate(accountsOverviewProvider);
          if (q != null) ref.invalidate(moneyFlowReportProvider(q));
        },
      );
}

class _CurrencyChips extends StatelessWidget {
  const _CurrencyChips({
    required this.currencies,
    required this.selected,
    required this.onSelected,
  });

  final List<CurrencyInfo> currencies;
  final CurrencyInfo selected;
  final ValueChanged<CurrencyInfo> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    children: [
      for (final currency in currencies)
        ChoiceChip(
          key: Key('money_flow_currency_${currency.code}'),
          label: Text(currency.code),
          selected: currency.code == selected.code,
          onSelected: (_) => onSelected(currency),
        ),
    ],
  );
}
