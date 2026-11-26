import 'dart:math' as math;

import 'package:flutter/foundation.dart' show listEquals;
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/map/domain/map_models.dart';

/// One number beside the ring: an icon in its tint, the amount and a label.
class SafeToSpendStat extends StatelessWidget {
  const SafeToSpendStat({
    required this.icon,
    required this.tint,
    required this.label,
    required this.child,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final Color tint;
  final String label;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final row = MergeSemantics(
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 16, color: tint),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(fit: BoxFit.scaleDown, child: child),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
    return onTap == null
        ? row
        : InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(11),
            child: row,
          );
  }
}

/// The Safe to Spend card of the Map (app #88 to #90): the total in the
/// middle of the ring, green for what the user has and red for what is still
/// to pay, with its numbers beside it. The Map and the end of the onboarding
/// use this same card, so they never look different again (BUG-048).
class SafeToSpendCard extends StatelessWidget {
  const SafeToSpendCard({
    required this.total,
    required this.payables,
    required this.symbol,
    required this.color,
    required this.stats,
    this.trailing,
    this.onOpenRing,
    this.ringKey,
    this.totalKey,
    this.below = const [],
    super.key,
  });

  /// What is in the accounts: the number in the middle of the ring.
  final Money total;

  /// What is still to pay: the red of the ring.
  final Money payables;
  final String symbol;

  /// The green of the ring: the currency's color on the Map.
  final Color color;
  final List<Widget> stats;

  /// Beside the title, such as the Map's period chip.
  final Widget? trailing;

  /// A tap on the ring, such as opening the breakdown.
  final VoidCallback? onOpenRing;
  final Key? ringKey;
  final Key? totalKey;

  /// Under the ring and its numbers: a warning, a footer…
  final List<Widget> below;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    // Large text: the ring goes on top and the numbers below it.
    final stacked = MediaQuery.textScalerOf(context).scale(16) > 22;
    final parts = ringShares(total.amount, payables.amount);

    final face = SizedBox.square(
      dimension: 132,
      child: CustomPaint(
        painter: SafeToSpendRingPainter(
          segments: [(parts.have, color), (parts.payables, colors.danger)],
          track: colors.divider,
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // The total in the accounts; what is free is the green part.
              FittedBox(
                child: MoneyText(
                  total,
                  key: totalKey,
                  symbol: symbol,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                    color: total.isNegative ? scheme.error : null,
                  ),
                ),
              ),
              Text(
                l10n.mapTotal,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    final ring = onOpenRing == null
        ? KeyedSubtree(key: ringKey, child: face)
        : Semantics(
            button: true,
            label: l10n.mapOpenBreakdown,
            child: InkWell(
              key: ringKey,
              customBorder: const CircleBorder(),
              onTap: onOpenRing,
              child: face,
            ),
          );

    return GlassCard(
      radius: 30,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.explore_outlined, size: 14, color: colors.mutedText),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.mapSafeToSpend,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                    color: colors.mutedText,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 8),
          if (stacked) ...[
            Center(child: ring),
            const SizedBox(height: 12),
            for (final stat in stats) ...[stat, const SizedBox(height: 10)],
          ] else
            Row(
              children: [
                ring,
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (i, stat) in stats.indexed) ...[
                        if (i > 0) const SizedBox(height: 10),
                        stat,
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ...below,
        ],
      ),
    );
  }
}

/// The ring of [SafeToSpendCard]: its slices one after the other from the top.
class SafeToSpendRingPainter extends CustomPainter {
  SafeToSpendRingPainter({required this.segments, required this.track});

  /// Each part from 0 to 1 with its color. Ratios for the drawing only; the
  /// amounts are the API's.
  final List<(double, Color)> segments;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 11.0;
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.shortestSide / 2 - stroke / 2 - 4,
    );
    Paint paint(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint(track));
    var start = -math.pi / 2;
    for (final (share, color) in segments) {
      if (share <= 0) continue;
      canvas.drawArc(rect, start, 2 * math.pi * share, false, paint(color));
      start += 2 * math.pi * share;
    }
  }

  @override
  bool shouldRepaint(SafeToSpendRingPainter oldDelegate) =>
      !listEquals(oldDelegate.segments, segments) || oldDelegate.track != track;
}
