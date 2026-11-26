import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/main_nav_bar.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/map/presentation/widgets/accounts_summary.dart';
import 'package:moneymap_app/features/map/presentation/widgets/budgets_card.dart';
import 'package:moneymap_app/features/map/presentation/widgets/currency_color.dart';
import 'package:moneymap_app/features/map/presentation/widgets/forecast_card.dart';
import 'package:moneymap_app/features/map/presentation/widgets/money_flow_card.dart';
import 'package:moneymap_app/features/map/presentation/widgets/money_story_card.dart';
import 'package:moneymap_app/features/map/presentation/widgets/past_month.dart';
import 'package:moneymap_app/features/map/presentation/widgets/safe_to_spend_card.dart';
import 'package:moneymap_app/features/notifications/presentation/inbox_controller.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/recurring/presentation/widgets/due_payments_card.dart';
import 'package:moneymap_app/features/voice/presentation/voice_fab.dart';

/// The Map (mockups "10 · Map" and "10d · Map · sin datos"; spec 004 and
/// spec 003): the month of one currency with Safe to Spend on top.
///
/// The mockup's "Todas" tab added currencies together with an exchange
/// rate; here it shows each currency's Map apart, never a total.
class MapScreen extends ConsumerWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencies = ref.watch(mapCurrenciesProvider);
    final selectedCode = ref.watch(selectedMapCurrencyProvider);

    Future<void> refresh() async {
      ref
        ..invalidate(mapCurrenciesProvider)
        ..invalidate(mapOverviewProvider)
        ..invalidate(mapForecastProvider);
      await ref.read(mapCurrenciesProvider.future);
    }

    return Scaffold(
      extendBody: true,
      bottomNavigationBar: const MainNavBar(current: MainTab.map),
      floatingActionButton: const VoiceFab(),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // MM-185: the bar stays on top while the Map scrolls under it.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
              child: _Header(period: _period(ref, currencies, selectedCode)),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: refresh,
                child: ListView(
                  key: const Key('map_list'),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 120),
                  children: switch (currencies) {
                    AsyncData(value: final list) when list.isEmpty => [
                      const _EmptySafeToSpendCard(label: null),
                    ],
                    AsyncData(value: final list)
                        when list.length > 1 &&
                            selectedCode == allMapCurrencies =>
                      [_AllCurrencies(currencies: list)],
                    AsyncData(value: final list) => _content(
                      list,
                      list.firstWhere(
                        (c) => c.code == selectedCode,
                        orElse: () => list.first,
                      ),
                    ),
                    AsyncError() => [_ErrorCard(onRetry: refresh)],
                    _ => [const _Loading()],
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The period for the bar's month chip: the picked currency's, or the
  /// main one's in "Todas"; none while loading or without accounts.
  DateTime? _period(
    WidgetRef ref,
    AsyncValue<List<MapCurrency>> currencies,
    String? selectedCode,
  ) {
    final list = currencies.value;
    if (list == null || list.isEmpty) return null;
    final currency = selectedCode == allMapCurrencies
        ? list.first
        : list.firstWhere(
            (c) => c.code == selectedCode,
            orElse: () => list.first,
          );
    return ref
        .watch(mapOverviewProvider(currency))
        .value
        ?.safeToSpend
        .periodStartsOn;
  }

  List<Widget> _content(List<MapCurrency> currencies, MapCurrency selected) => [
    _Overview(currencies: currencies, selected: selected),
  ];
}

/// Everything below the bar for the [selected] currency.
class _Overview extends ConsumerWidget {
  const _Overview({required this.currencies, required this.selected});

  final List<MapCurrency> currencies;
  final MapCurrency selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overview = ref.watch(mapOverviewProvider(selected));
    final color = currencyColor(context, currencies.indexOf(selected));
    // BUG-025: a past month picked on the chip shows its summary.
    final month = ref.watch(mapMonthProvider);
    if (month != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (currencies.length > 1)
            _CurrencyTabs(currencies: currencies, selected: selected),
          const SizedBox(height: 12),
          PastMonthView(currency: selected, month: month),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Spec 004: one currency needs no picker.
        if (currencies.length > 1) ...[
          _CurrencyTabs(currencies: currencies, selected: selected),
        ],
        const SizedBox(height: 12),
        switch (overview) {
          AsyncData(:final value) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // What is due today, with "Pagar" (pedido de QA, 2026-10-30).
              const DuePaymentsCard(),
              // RF-5 and mockup "10d · Map · sin datos". With money in the
              // accounts (a new user's opening balances) the card shows what
              // is available, not "—" (BUG-038).
              if (value.position.hasNoMovements) ...[
                if (value.position.isEmpty)
                  _EmptySafeToSpendCard(label: value.currency.label)
                else
                  _SafeToSpendCard(overview: value, color: color),
                AccountsSummary(currency: value.currency),
                const _SetupCard(),
              ] else ...[
                _SafeToSpendCard(overview: value, color: color),
                // Efectivo and Tarjeta, unfolding the other accounts.
                AccountsSummary(currency: value.currency),
                BudgetsCard(currency: value.currency),
                ForecastCard(currency: value.currency),
                MoneyFlowCard(currency: value.currency),
                const MoneyStoryCard(),
              ],
            ],
          ),
          // RF-15: an error with a retry, never a Map in zeros.
          AsyncError() => _ErrorCard(
            onRetry: () async => ref.invalidate(mapOverviewProvider(selected)),
          ),
          _ => const _Loading(),
        },
      ],
    );
  }
}

/// The "Todas" view: every currency's Safe to Spend and month, one below
/// the other and never added up (spec 004, RF-3; spec 003, RF-11).
class _AllCurrencies extends ConsumerWidget {
  const _AllCurrencies({required this.currencies});

  final List<MapCurrency> currencies;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return Column(
      key: const Key('map_all'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _CurrencyTabs(currencies: currencies, selected: null),
        const SizedBox(height: 10),
        Text(
          l10n.mapAllNote,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colors.mutedText,
          ),
        ),
        for (final (i, currency) in currencies.indexed)
          _CurrencyBlock(
            key: Key('map_all_${currency.code}'),
            currency: currency,
            color: currencyColor(context, i),
          ),
      ],
    );
  }
}

/// One currency in the "Todas" view: its name and its Safe to Spend card,
/// or the empty card if its month has no movements.
class _CurrencyBlock extends ConsumerWidget {
  const _CurrencyBlock({
    required this.currency,
    required this.color,
    super.key,
  });

  final MapCurrency currency;
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final overview = ref.watch(mapOverviewProvider(currency));
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    currency.isMain
                        ? l10n.mapAllMainTitle(currency.code, currency.name)
                        : l10n.mapAllTitle(currency.code, currency.name),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          switch (overview) {
            AsyncData(:final value) when value.position.isEmpty =>
              _EmptySafeToSpendCard(label: currency.label),
            AsyncData(:final value) => _SafeToSpendCard(
              overview: value,
              color: color,
            ),
            AsyncError() => _ErrorCard(
              onRetry: () async =>
                  ref.invalidate(mapOverviewProvider(currency)),
            ),
            _ => Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: CircularProgressIndicator(color: colors.mutedText),
              ),
            ),
          },
        ],
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.period});

  /// The first day of the current period, from the API.
  final DateTime? period;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final period = this.period;
    final initials = ref.watch(mapProfileProvider).value?.initials ?? '';
    final privateMode = ref.watch(preferencesProvider).privateMode;
    final unread = ref.watch(unreadNoticesProvider).value ?? 0;
    final hidden = ref.watch(amountsHiddenProvider);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          _RoundButton(
            key: const Key('map_profile'),
            tooltip: l10n.mapProfile,
            onPressed: () => context.push(AppRoutes.settings),
            fill: colors.avatarFill,
            child: initials.isEmpty
                ? Icon(
                    Icons.person_outline,
                    size: 20,
                    color: colors.onAvatarFill,
                  )
                : Text(
                    initials,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: colors.onAvatarFill,
                    ),
                  ),
          ),
          const SizedBox(width: 8),
          _RoundButton(
            key: const Key('map_all_screens'),
            tooltip: l10n.menuOpen,
            onPressed: () => context.push(AppRoutes.allScreens),
            child: const Icon(Icons.apps_rounded, size: 20),
          ),
          const SizedBox(width: 10),
          // The chip takes the free width and only cuts the month when
          // there is truly no room (a Spacer beside it took half, MM-181).
          if (period != null)
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                // BUG-025: the chip opens the last months.
                child: GlassCard(
                  key: const Key('map_month_chip'),
                  radius: 18,
                  onTap: () => showMonthPicker(context, ref),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 9,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.calendar_today_outlined, size: 15),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          monthChip(
                            context,
                            ref.watch(mapMonthProvider) ?? period,
                          ),
                          key: const Key('map_period'),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          else
            const Spacer(),
          const SizedBox(width: 8),
          // Spec 001, RF-15: the eye reveals what private mode hides,
          // until the app reopens.
          if (privateMode) ...[
            _RoundButton(
              key: Key(hidden ? 'map_show_amounts' : 'map_hide_amounts'),
              tooltip: hidden ? l10n.mapShowAmounts : l10n.mapHideAmounts,
              onPressed: () =>
                  ref.read(amountsRevealedProvider.notifier).toggle(),
              child: Icon(
                hidden
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
          ],
          _RoundButton(
            key: const Key('map_notices'),
            tooltip: l10n.mapNotices,
            onPressed: () => context.push(AppRoutes.notices),
            // BUG-022: how many are unread, as the web shows it.
            child: Badge(
              key: const Key('map_unread'),
              isLabelVisible: unread > 0,
              label: Text(unread > 9 ? '9+' : '$unread'),
              child: Icon(
                unread > 0
                    ? Icons.notifications_active_outlined
                    : Icons.notifications_none,
                size: 20,
                semanticLabel: unread > 0
                    ? l10n.mapNoticesUnread(unread)
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Oct 2026", as the mockup's chip: the short month, capitalized.
String monthChip(BuildContext context, DateTime month) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final text = DateFormat('MMM y', locale).format(month).replaceAll('.', '');
  return text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({
    required this.tooltip,
    required this.onPressed,
    required this.child,
    this.fill,
    super.key,
  });

  final String tooltip;
  final VoidCallback onPressed;

  /// A solid circle (the avatar); without it, a circle of glass.
  final Color? fill;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 22,
      padding: EdgeInsets.zero,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        style: IconButton.styleFrom(
          backgroundColor: fill ?? Colors.transparent,
          fixedSize: const Size.square(44),
        ),
        icon: child,
      ),
    );
  }
}

/// One tab per currency with accounts, the main one first. There is no
/// "all currencies" tab: nothing on the Map adds them up (RF-3).
class _CurrencyTabs extends ConsumerWidget {
  const _CurrencyTabs({required this.currencies, required this.selected});

  final List<MapCurrency> currencies;

  /// `null` while the "Todas" view is on.
  final MapCurrency? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tabs = [
      for (final (i, currency) in currencies.indexed)
        _CurrencyTab(
          key: Key('map_currency_${currency.code}'),
          code: currency.code,
          dot: currencyColor(context, i),
          selected: currency == selected,
          onTap: () => ref
              .read(selectedMapCurrencyProvider.notifier)
              .select(currency.code),
        ),
      // Last, so the main currency stays first (RF-3).
      _CurrencyTab(
        key: const Key('map_currency_ALL'),
        code: l10n.mapAllCurrencies,
        dot: null,
        selected: selected == null,
        onTap: () => ref.read(selectedMapCurrencyProvider.notifier).selectAll(),
      ),
    ];
    return Semantics(
      container: true,
      label: l10n.mapCurrencies,
      explicitChildNodes: true,
      child: GlassCard(
        radius: 22,
        padding: const EdgeInsets.all(4),
        // Up to four share the width; more scroll sideways.
        child: tabs.length <= 4
            ? Row(
                spacing: 2,
                children: [for (final tab in tabs) Expanded(child: tab)],
              )
            : SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (final tab in tabs) SizedBox(width: 82, child: tab),
                  ],
                ),
              ),
      ),
    );
  }
}

class _CurrencyTab extends StatelessWidget {
  const _CurrencyTab({
    required this.code,
    required this.dot,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String code;

  /// `null` for "Todas", which has no color of its own.
  final Color? dot;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final foreground = selected ? colors.onSegmentSelected : colors.mutedText;
    // The mockup's `.ctab`: a 36 px pill, ink when picked; the dot gets a
    // white ring (`box-shadow: 0 0 0 2px #fff`).
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 36),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: selected ? colors.segmentSelected : null,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (dot != null) ...[
                Container(
                  width: selected ? 12 : 8,
                  height: selected ? 12 : 8,
                  decoration: BoxDecoration(
                    color: dot,
                    shape: BoxShape.circle,
                    border: selected
                        ? Border.all(color: colors.onSegmentSelected, width: 2)
                        : null,
                  ),
                ),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  code,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: foreground,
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

/// Safe to Spend as the main number (spec 003, RF-1), with the month's
/// income, expenses and savings (spec 004, RF-2). A tap opens where the
/// number comes from (spec 003, RF-3).
class _SafeToSpendCard extends StatelessWidget {
  const _SafeToSpendCard({required this.overview, required this.color});

  final MapOverview overview;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final sts = overview.safeToSpend;
    final position = overview.position;
    final label = overview.currency.label;

    return SafeToSpendCard(
      total: sts.currentBalance,
      payables: sts.pendingRecurring,
      symbol: label,
      color: color,
      ringKey: const Key('map_safe_to_spend'),
      totalKey: const Key('map_total_amount'),
      onOpenRing: () => context.push(
        Uri(
          path: AppRoutes.safeToSpend,
          queryParameters: {'currency': overview.currency.code},
        ).toString(),
      ),
      trailing: _PeriodChip(safeToSpend: sts),
      stats: [
        SafeToSpendStat(
          icon: Icons.south_west,
          tint: colors.success,
          label: l10n.mapIncome,
          child: MoneyText(
            position.income,
            symbol: label,
            prefix: '+',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
        SafeToSpendStat(
          icon: Icons.north_east,
          tint: colors.danger,
          label: l10n.mapExpenses,
          child: MoneyText(
            position.expenses,
            symbol: label,
            prefix: '−',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
        // The period's fixed payments still to pay, the red of the ring. A
        // tap opens them, to add or edit what is paid every month.
        SafeToSpendStat(
          key: const Key('map_payables'),
          icon: Icons.receipt_long_outlined,
          tint: colors.danger,
          label: l10n.mapPayables,
          onTap: () => context.push(AppRoutes.recurringExpenses),
          child: MoneyText(
            sts.pendingRecurring,
            symbol: label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
          ),
        ),
      ],
      below: [
        if (sts.isNegative) ...[
          const SizedBox(height: 12),
          Text(
            l10n.mapNegative,
            key: const Key('map_negative'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: scheme.error,
            ),
          ),
        ],
        const SizedBox(height: 12),
        Divider(height: 1, color: colors.divider),
        const SizedBox(height: 10),
        // The mockup's footer, without the exchange rate it showed for the
        // other currencies (constitution: no rates).
        Text(
          overview.currency.isMain
              ? l10n.mapMainCurrency
              : overview.currency.name,
          key: const Key('map_currency_name'),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: colors.mutedText,
          ),
        ),
      ],
    );
  }
}

/// "Vas bien · quedan 14 días" (the web Map's status chip): the days left in
/// the period, and "Vas bien" only while Safe to Spend is not negative.
class _PeriodChip extends ConsumerWidget {
  const _PeriodChip({required this.safeToSpend});

  final SafeToSpend safeToSpend;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final days = safeToSpend.daysLeft(ref.watch(clockProvider)());
    final onTrack = !safeToSpend.isNegative;
    // Its own width, up to 60 % of the screen: inside a Flexible it only
    // got half the row and "quedan 5 días" was cut (MM-181).
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * 0.6,
      ),
      child: Container(
        key: const Key('map_period_status'),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: onTrack
              ? colors.successContainer
              : colors.danger.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          onTrack ? l10n.mapStatusOnTrack(days) : l10n.mapStatusDaysLeft(days),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: onTrack ? colors.onSuccessContainer : scheme.error,
          ),
        ),
      ),
    );
  }
}

/// The Map before the first movement (mockup "10d · Map · sin datos"): a
/// dotted ring with "Bs —" and an invitation instead of the numbers. With
/// no [label] there are no accounts yet, so no currency either.
class _EmptySafeToSpendCard extends StatelessWidget {
  const _EmptySafeToSpendCard({required this.label});

  final String? label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final label = this.label;
    return GlassCard(
      key: const Key('map_empty'),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      child: Row(
        children: [
          SizedBox.square(
            dimension: 100,
            child: CustomPaint(
              painter: _DottedRingPainter(color: colors.divider),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FittedBox(
                      child: Text(
                        label == null
                            ? l10n.mapNoAmount
                            : '$label ${l10n.mapNoAmount}',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: colors.mutedText,
                        ),
                      ),
                    ),
                    FittedBox(
                      child: Text(
                        l10n.safeToSpendTitle,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: colors.mutedText,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.mapEmptyTitle,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  label == null ? l10n.mapNoAccounts : l10n.mapEmptyBody,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Completa tu mapa" in the empty Map: the three steps that fill it, with
/// the ones already done checked. The first movement is never done here:
/// this card only shows while the month has none.
class _SetupCard extends ConsumerWidget {
  const _SetupCard();

  static const _steps = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setup = ref.watch(mapSetupProvider).value;
    if (setup == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final done = [setup.hasIncome, setup.hasFixedExpenses].where((d) => d);
    // The mockup keeps a sliver of green at zero (`width: 4%`).
    final progress = done.isEmpty ? 0.04 : done.length / _steps;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: GlassCard(
        key: const Key('map_setup'),
        radius: 24,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.mapSetupTitle,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  l10n.mapSetupProgress(done.length, _steps),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                color: colors.success,
                backgroundColor: colors.fieldFill,
              ),
            ),
            _SetupStep(
              key: const Key('map_setup_income'),
              icon: Icons.calendar_today_outlined,
              label: l10n.mapSetupIncome,
              done: setup.hasIncome,
              location: AppRoutes.recurringIncome,
            ),
            _SetupStep(
              key: const Key('map_setup_expenses'),
              icon: Icons.home_outlined,
              label: l10n.mapSetupFixedExpenses,
              done: setup.hasFixedExpenses,
              location: AppRoutes.recurringExpenses,
            ),
            _SetupStep(
              key: const Key('map_setup_first_expense'),
              icon: Icons.edit_outlined,
              label: l10n.mapSetupFirstExpense,
              done: false,
              location: AppRoutes.quickAdd,
            ),
          ],
        ),
      ),
    );
  }
}

class _SetupStep extends StatelessWidget {
  const _SetupStep({
    required this.icon,
    required this.label,
    required this.done,
    required this.location,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool done;
  final String location;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final tint = done ? colors.onSuccessContainer : scheme.primary;
    return Semantics(
      button: !done,
      label: done ? '$label, ${l10n.mapSetupDone}' : null,
      excludeSemantics: done,
      child: InkWell(
        onTap: done ? null : () => context.push(location),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: colors.divider)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: done
                      ? colors.success.withValues(alpha: 0.14)
                      : scheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(done ? Icons.check : icon, size: 17, color: tint),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: done ? colors.mutedText : null,
                  ),
                ),
              ),
              if (!done)
                Icon(Icons.chevron_right, size: 18, color: colors.mutedText),
            ],
          ),
        ),
      ),
    );
  }
}

/// The empty ring: 6 px dashes with 8 px gaps (the mockup's
/// `stroke-dasharray="6 8"`).
class _DottedRingPainter extends CustomPainter {
  _DottedRingPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.5;
    final radius = size.shortestSide / 2 - stroke / 2 - 3;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: radius,
    );
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final scale = radius / 56;
    final dash = 6 * scale / radius;
    final step = 14 * scale / radius;
    for (var angle = 0.0; angle < 2 * math.pi; angle += step) {
      canvas.drawArc(rect, angle - math.pi / 2, dash, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DottedRingPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.onRetry});

  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GlassCard(
      key: const Key('map_error'),
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.mapError,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            buttonKey: const Key('map_retry'),
            label: l10n.mapRetry,
            height: 48,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(48),
    child: Center(child: CircularProgressIndicator()),
  );
}

/// The ring around the total: its [segments] one after the other from the
/// top, over the [track].
