import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';

/// "Efectivo" and "Tarjeta" side by side: each shows its main account (the
/// default one, else the first) and a tap unfolds the other accounts of
/// that kind. Only the currency of the tab. Hidden while it loads or if the
/// list fails: the Map does not depend on it.
class AccountsSummary extends ConsumerStatefulWidget {
  const AccountsSummary({required this.currency, super.key});

  final MapCurrency currency;

  @override
  ConsumerState<AccountsSummary> createState() => _AccountsSummaryState();
}

class _AccountsSummaryState extends ConsumerState<AccountsSummary> {
  /// Which kind is unfolded: `true` cards, `false` cash, `null` none.
  bool? _open;

  @override
  Widget build(BuildContext context) {
    final accounts = ref.watch(mapAccountsProvider(widget.currency)).value;
    if (accounts == null || accounts.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final cash = accounts.where((a) => !a.isCard).toList();
    final cards = accounts.where((a) => a.isCard).toList();
    final kinds = [
      if (cash.isNotEmpty) (false, cash),
      if (cards.isNotEmpty) (true, cards),
    ];
    final open = switch (_open) {
      true => cards,
      false => cash,
      null => const <MapAccount>[],
    };
    final others = open.isEmpty ? const <MapAccount>[] : _rest(open);

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        key: const Key('map_accounts'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 10,
              children: [
                for (final (isCard, list) in kinds)
                  Expanded(
                    child: _KindTile(
                      key: Key(
                        isCard ? 'map_accounts_card' : 'map_accounts_cash',
                      ),
                      isCard: isCard,
                      main: _main(list),
                      more: list.length - 1,
                      open: _open == isCard,
                      currency: widget.currency,
                      onTap: list.length < 2
                          ? null
                          : () => setState(
                              () => _open = _open == isCard ? null : isCard,
                            ),
                    ),
                  ),
              ],
            ),
          ),
          AnimatedSize(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: others.isEmpty
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: GlassCard(
                      key: const Key('map_accounts_more'),
                      radius: 24,
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                      child: Column(
                        children: [
                          for (final account in others)
                            _AccountRow(
                              key: ValueKey(account.id),
                              account: account,
                              currency: widget.currency,
                            ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              key: const Key('map_accounts_see'),
                              onPressed: () => context.push(AppRoutes.accounts),
                              child: Text(l10n.mapAccountsSeeAll),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  static MapAccount _main(List<MapAccount> list) =>
      list.firstWhere((a) => a.isDefault, orElse: () => list.first);

  static List<MapAccount> _rest(List<MapAccount> list) {
    final main = _main(list);
    return [
      for (final a in list)
        if (a != main) a,
    ];
  }
}

/// One kind: its icon and name, the main account's balance and name, and
/// how many more there are.
class _KindTile extends StatelessWidget {
  const _KindTile({
    required this.isCard,
    required this.main,
    required this.more,
    required this.open,
    required this.currency,
    required this.onTap,
    super.key,
  });

  final bool isCard;
  final MapAccount main;
  final int more;
  final bool open;
  final MapCurrency currency;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final tint = isCard ? scheme.primary : colors.onSuccessContainer;
    final subtitle = isCard
        ? l10n.mapCardShort(main.badge, main.last4 ?? '')
        : main.name;
    return Semantics(
      button: onTap != null,
      expanded: onTap == null ? null : open,
      child: GlassCard(
        radius: 24,
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        onTap: onTap,
        // The unfolded kind gets an edge of its color.
        edge: open ? tint.withValues(alpha: 0.6) : null,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isCard
                        ? scheme.primary.withValues(alpha: 0.12)
                        : colors.success.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    isCard ? Icons.credit_card : Icons.payments_outlined,
                    size: 16,
                    color: tint,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isCard ? l10n.mapCard : l10n.mapCash,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (onTap != null)
                  AnimatedRotation(
                    turns: open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.expand_more,
                      size: 20,
                      color: colors.mutedText,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: MoneyText(
                main.balance,
                symbol: currency.label,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: main.balance.amount == Decimal.zero
                      ? colors.mutedText
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: colors.mutedText,
              ),
            ),
            if (more > 0) ...[
              const SizedBox(height: 6),
              Text(
                l10n.mapAccountsMore(more),
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: tint,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// One of the other accounts once a kind is unfolded.
class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account, required this.currency, super.key});

  final MapAccount account;
  final MapCurrency currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return MergeSemantics(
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
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: account.isCard
                    ? scheme.primary.withValues(alpha: 0.12)
                    : colors.success.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: account.isCard
                  ? FittedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(3),
                        child: Text(
                          account.badge,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: scheme.primary,
                          ),
                        ),
                      ),
                    )
                  : Icon(
                      Icons.payments_outlined,
                      size: 17,
                      color: colors.onSuccessContainer,
                    ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    account.isCard
                        ? l10n.mapAccountCard(
                            account.last4 ?? '',
                            currency.code,
                          )
                        : l10n.mapAccountCash(currency.code, currency.name),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: colors.mutedText,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Flexible(
              // Tight: the amount sits on the right even when it is short.
              fit: FlexFit.tight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: MoneyText(
                  account.balance,
                  symbol: currency.label,
                  dropZeroDecimals: false,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
