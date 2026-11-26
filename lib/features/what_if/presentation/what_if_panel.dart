import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';
import 'package:moneymap_app/features/what_if/presentation/what_if_providers.dart';

/// "What If?" of the "Escenarios" tab as the web simulator (backend spec 009,
/// RF-20 to RF-23): the period's expenses, income and goals with a slider and
/// an amount each. The total is calculated here, instantly, in one currency.
/// Nothing is saved.
class WhatIfPanel extends ConsumerStatefulWidget {
  const WhatIfPanel({required this.catalog, super.key});

  final CurrencyCatalog catalog;

  @override
  ConsumerState<WhatIfPanel> createState() => _WhatIfPanelState();
}

class _WhatIfPanelState extends ConsumerState<WhatIfPanel> {
  WhatIfPeriod _period = WhatIfPeriod.monthly;
  CurrencyInfo? _currency;
  String? _accountId;

  /// What the user moved or typed; the missing ones keep their base.
  final Map<String, Decimal> _amounts = {};

  /// The raw text while a field is focused, like the web.
  final Map<String, String> _drafts = {};

  CurrencyInfo get _selected =>
      _currency ?? widget.catalog.main ?? widget.catalog.pickerOrder.first;

  WhatIfQuery get _query => WhatIfQuery(
    currency: _selected.code,
    period: _period,
    accountId: _accountId,
    decimals: _selected.decimals,
  );

  void _clear() {
    _amounts.clear();
    _drafts.clear();
  }

  void _change(VoidCallback change) => setState(() {
    change();
    _clear();
  });

  void _setAmount(WhatIfRow row, Decimal amount) => setState(() {
    _amounts[row.key] = amount;
    _drafts[row.key] = _format(amount);
  });

  void _type(WhatIfRow row, String text) {
    final value = MoneyFormat.parse(text, decimals: _selected.decimals);
    setState(() {
      _drafts[row.key] = text;
      if (value != null && value >= Decimal.zero) {
        _amounts[row.key] = value;
      }
    });
  }

  void _leave(WhatIfRow row) => setState(() => _drafts.remove(row.key));

  void _reset() => setState(_clear);

  String _format(Decimal amount) => MoneyFormat.number(
    Money(amount, _selected.code, decimals: _selected.decimals),
    dropZeroDecimals: true,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = _selected;
    final accounts =
        ref.watch(accountsOverviewProvider).value?.accounts ??
        const <Account>[];
    final sources = [
      for (final account in accounts)
        if (account.currency == currency.code) account,
    ];
    final mapCurrencies =
        ref.watch(mapCurrenciesProvider).value ?? const <MapCurrency>[];
    final mapCurrency = mapCurrencies
        .where((row) => row.code == currency.code)
        .firstOrNull;
    final Decimal? today;
    if (_accountId != null) {
      today = sources
          .where((account) => account.id == _accountId)
          .firstOrNull
          ?.balance
          .amount;
    } else if (mapCurrency == null) {
      today = null;
    } else {
      today = ref
          .watch(mapOverviewProvider(mapCurrency))
          .value
          ?.safeToSpend
          .currentBalance
          .amount;
    }
    final baseAsync = ref.watch(whatIfBaseProvider(_query));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _selectors(l10n, currency, sources),
        const SizedBox(height: 12),
        ...switch (baseAsync) {
          AsyncData(:final value) => _body(l10n, value, today),
          AsyncError(:final error) => [
            RetryCard(
              message: accountErrorText(l10n, error),
              retryKey: const Key('what_if_retry'),
              onRetry: () => ref.invalidate(whatIfBaseProvider(_query)),
            ),
          ],
          _ => const [LoadingBlock()],
        },
      ],
    );
  }

  Widget _selectors(
    AppLocalizations l10n,
    CurrencyInfo currency,
    List<Account> sources,
  ) {
    final colors = context.moneyMapColors;
    final labelStyle = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: colors.mutedText,
    );
    return GlassCard(
      radius: 26,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.whatIfPeriod, style: labelStyle),
          const SizedBox(height: 6),
          SegmentedChoice<WhatIfPeriod>(
            options: [
              SegmentOption(WhatIfPeriod.monthly, l10n.whatIfPeriodMonth),
              SegmentOption(
                WhatIfPeriod.semiMonthly,
                l10n.whatIfPeriodSemiMonthly,
              ),
              SegmentOption(WhatIfPeriod.weekly, l10n.whatIfPeriodWeekly),
            ],
            selected: _period,
            onChanged: (value) {
              if (value != _period) _change(() => _period = value);
            },
          ),
          const SizedBox(height: 12),
          Text(l10n.whatIfCurrency, style: labelStyle),
          const SizedBox(height: 6),
          OutlinedButton(
            key: const Key('what_if_currency'),
            onPressed: () async {
              final picked = await pickCurrency(
                context,
                widget.catalog.mine,
                selected: currency.code,
              );
              if (picked != null && picked.code != currency.code) {
                _change(() {
                  _currency = picked;
                  _accountId = null;
                });
              }
            },
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(46),
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${currency.code} · ${currency.name}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                const Icon(Icons.expand_more, size: 18),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(l10n.whatIfSource, style: labelStyle),
          const SizedBox(height: 6),
          Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: colors.fieldFill,
              border: Border.all(color: colors.fieldBorder),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String?>(
                key: const Key('what_if_source'),
                value: _accountId,
                isExpanded: true,
                borderRadius: BorderRadius.circular(16),
                items: [
                  DropdownMenuItem<String?>(
                    child: Text(l10n.whatIfAllAccounts),
                  ),
                  for (final account in sources)
                    DropdownMenuItem<String?>(
                      value: account.id,
                      child: Text(
                        account.last4 == null
                            ? account.name
                            : '${account.name} ••${account.last4}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (value) {
                  if (value != _accountId) {
                    _change(() => _accountId = value);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _body(AppLocalizations l10n, WhatIfBase base, Decimal? today) {
    final rows = whatIfRowsOf(base);
    final total = whatIfTotalOf(rows, _amounts);
    final real = whatIfTotalOf(rows, const <String, Decimal>{});
    final difference = total - real;
    final changed = _amounts.entries.any(
      (entry) =>
          rows.any((row) => row.key == entry.key && row.base != entry.value),
    );
    final general = today == null ? null : today + difference;
    final categories =
        ref.watch(categoriesProvider).value ?? const <TransactionCategory>[];
    final hidden = ref.watch(amountsHiddenProvider);
    final decimals = _selected.decimals;
    final symbol = widget.catalog.labelOf(base.currency);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final day = DateFormat('d MMM', locale);
    Money money(Decimal amount) =>
        Money(amount, base.currency, decimals: decimals);
    Widget group(WhatIfRowKind kind) {
      final groupRows = [
        for (final row in rows)
          if (row.kind == kind) row,
      ];
      final sum = whatIfSumOf(rows, _amounts, kind);
      final income = kind == WhatIfRowKind.income;
      return GlassCard(
        radius: 26,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    income ? l10n.whatIfIncomeTitle : l10n.whatIfExpensesTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: MoneyText(
                      money(sum),
                      symbol: symbol,
                      prefix: income ? '+' : '−',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: income
                            ? context.moneyMapColors.success
                            : context.moneyMapColors.danger,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            for (final row in groupRows)
              _sliderRow(l10n, base, row, categories, hidden, symbol, decimals),
          ],
        ),
      );
    }

    final goals = [
      for (final row in rows)
        if (row.kind == WhatIfRowKind.goal) row,
    ];
    return [
      _TotalCard(
        total: money(total),
        today: today == null ? null : money(today),
        general: general == null ? null : money(general),
        difference: money(difference),
        changed: changed,
        symbol: symbol,
        hidden: hidden,
        range: l10n.whatIfRange(
          day.format(base.startsOn).replaceAll('.', ''),
          day.format(base.endsOn).replaceAll('.', ''),
        ),
        onReset: _reset,
      ),
      const SizedBox(height: 12),
      group(WhatIfRowKind.expense),
      const SizedBox(height: 12),
      group(WhatIfRowKind.income),
      const SizedBox(height: 12),
      GlassCard(
        radius: 26,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.whatIfGoalsTitle,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
            ),
            if (goals.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.whatIfNoGoals,
                  style: TextStyle(
                    fontSize: 13,
                    color: context.moneyMapColors.mutedText,
                  ),
                ),
              )
            else
              for (final row in goals)
                _sliderRow(
                  l10n,
                  base,
                  row,
                  categories,
                  hidden,
                  symbol,
                  decimals,
                ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      Text(
        l10n.whatIfNothingSaved,
        style: TextStyle(fontSize: 11, color: context.moneyMapColors.mutedText),
      ),
    ];
  }

  Widget _sliderRow(
    AppLocalizations l10n,
    WhatIfBase base,
    WhatIfRow row,
    List<TransactionCategory> categories,
    bool hidden,
    String symbol,
    int decimals,
  ) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final category = _categoryOf(row, categories);
    final others = row.others;
    final name = others
        ? row.kind == WhatIfRowKind.expense
              ? l10n.whatIfOtherExpenses
              : l10n.whatIfOtherIncome
        : (category?.name ?? row.name ?? l10n.whatIfNoCategory);
    final accent = switch (row.kind) {
      WhatIfRowKind.expense => colors.danger,
      WhatIfRowKind.income => colors.success,
      WhatIfRowKind.goal => scheme.primary,
    };
    final icon = switch (row.kind) {
      WhatIfRowKind.goal => Icons.track_changes,
      _ when others => Icons.more_horiz,
      _ => categoryIcon(category?.icon ?? ''),
    };
    final glyphColor = category == null
        ? accent
        : categoryColor(context, category.color);
    final amount = whatIfAmountOf(row, _amounts);
    final position = whatIfPositionFor(row, amount);
    final note = row.kind == WhatIfRowKind.goal
        ? _goalNote(l10n, base, row, amount)
        : null;
    final noteColor = note == l10n.whatIfGoalNever
        ? colors.danger
        : colors.mutedText;
    final money = Money(amount, base.currency, decimals: decimals);
    return Padding(
      key: Key('what_if_row_${row.key}'),
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: glyphColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 20, color: glyphColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (note != null)
                      Text(
                        note,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: noteColor,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 120,
                child: AmountField(
                  fieldKey: Key('what_if_amount_${row.key}'),
                  value: hidden ? '' : (_drafts[row.key] ?? _format(amount)),
                  symbol: symbol,
                  decimals: decimals,
                  label: l10n.whatIfAmountOf(name),
                  fontSize: 15,
                  hint: hidden ? '•••' : '0',
                  enabled: !hidden,
                  onChanged: (text) => _type(row, text),
                  onBlur: () => _leave(row),
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: accent,
              inactiveTrackColor: colors.divider,
              thumbColor: accent,
              overlayColor: accent.withValues(alpha: 0.12),
              trackHeight: 4,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              tickMarkShape: SliderTickMarkShape.noTickMark,
            ),
            child: Semantics(
              label: l10n.whatIfSlider(
                name,
                hidden ? l10n.moneyHidden : _format(amount),
              ),
              child: Slider(
                key: Key('what_if_slider_${row.key}'),
                value: position.toDouble(),
                max: whatIfSliderMax.toDouble(),
                divisions: whatIfSliderMax,
                semanticFormatterCallback: (_) => l10n.whatIfSlider(
                  name,
                  hidden
                      ? l10n.moneyHidden
                      : MoneyFormat.withSymbol(money, symbol),
                ),
                onChanged: (value) => _setAmount(
                  row,
                  whatIfAmountAt(row, value.round(), decimals),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  TransactionCategory? _categoryOf(
    WhatIfRow row,
    List<TransactionCategory> categories,
  ) {
    if (row.kind == WhatIfRowKind.goal) return null;
    final id = row.key.substring(row.key.indexOf(':') + 1);
    for (final category in categories) {
      if (category.id == id) return category;
    }
    final name = row.name?.trim().toLowerCase();
    if (name == null) return null;
    for (final category in categories) {
      if (category.name.trim().toLowerCase() == name) return category;
    }
    return null;
  }

  String? _goalNote(
    AppLocalizations l10n,
    WhatIfBase base,
    WhatIfRow row,
    Decimal amount,
  ) {
    final goal = base.goals
        .where((goal) => row.key == 'goal:${goal.goalId}')
        .firstOrNull;
    if (goal == null) return null;
    final months = whatIfGoalMonthsLeft(goal, amount, base.periodsPerYear);
    return months == null ? l10n.whatIfGoalNever : l10n.whatIfGoalWhen(months);
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({
    required this.total,
    required this.today,
    required this.general,
    required this.difference,
    required this.changed,
    required this.symbol,
    required this.hidden,
    required this.range,
    required this.onReset,
  });

  final Money total;
  final Money? today;
  final Money? general;
  final Money difference;
  final bool changed;
  final String symbol;
  final bool hidden;
  final String range;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    String amount(Money money) => hidden
        ? l10n.moneyHidden
        : MoneyFormat.withSymbol(money, symbol, dropZeroDecimals: true);
    final negative = total.isNegative;
    final moved = changed && difference.amount != Decimal.zero;
    final up = !difference.isNegative;
    return GlassCard(
      radius: 26,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 2,
            children: [
              Text(
                l10n.whatIfTotal,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                range,
                textAlign: TextAlign.end,
                style: TextStyle(fontSize: 11, color: colors.mutedText),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 10,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              MoneyText(
                total,
                key: const Key('what_if_total'),
                symbol: symbol,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: negative ? scheme.error : null,
                ),
              ),
              if (moved)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (up ? colors.success : colors.danger).withValues(
                      alpha: 0.14,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    l10n.whatIfVsReal(
                      amount(
                        Money(
                          difference.amount.abs(),
                          total.currency,
                          decimals: total.decimals,
                        ),
                      ),
                    ),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: up ? colors.success : colors.danger,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Divider(height: 12, color: colors.divider),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 2,
            children: [
              Text(
                l10n.whatIfGeneral,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (general != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (moved && today != null)
                      Text(
                        l10n.whatIfToday(amount(today!)),
                        style: TextStyle(fontSize: 11, color: colors.mutedText),
                      ),
                    MoneyText(
                      general!,
                      key: const Key('what_if_general'),
                      symbol: symbol,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: general!.isNegative ? scheme.error : null,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (changed)
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                key: const Key('what_if_reset'),
                onPressed: onReset,
                icon: const Icon(Icons.restart_alt, size: 16),
                label: Text(l10n.whatIfReset),
              ),
            ),
        ],
      ),
    );
  }
}
