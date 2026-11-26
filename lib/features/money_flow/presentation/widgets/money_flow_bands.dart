import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/money/money.dart';

/// One node of the flow: its band, its amount and where a tap goes.
class MoneyFlowItem {
  const MoneyFlowItem({
    required this.key,
    required this.title,
    required this.amount,
    required this.share,
    required this.color,
    required this.icon,
    required this.onTap,
    this.selected = false,
  });

  final Key key;
  final String title;
  final Money amount;
  final double share;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;
}

/// The bands and, to their right, the nodes, each centered on its band.
/// A band is never thinner than its node, so large text still fits.
class MoneyFlowBands extends StatelessWidget {
  const MoneyFlowBands({
    required this.items,
    required this.label,
    required this.income,
    super.key,
  });

  final List<MoneyFlowItem> items;
  final String label;
  final Color income;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context);
    final least = math.max(48, scaler.scale(46)).toDouble();
    final room = math.max(280, least * items.length * 1.6).toDouble();
    final free = room - _gap * (items.length - 1) - least * items.length;
    final total = items.fold<double>(0, (sum, item) => sum + item.share);
    final heights = [
      for (final item in items)
        least + (total == 0 ? 0 : free * item.share / total),
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final chart = math.min(170, constraints.maxWidth * 0.42).toDouble();
        return SizedBox(
          height: room,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ExcludeSemantics(
                child: CustomPaint(
                  size: Size(chart, room),
                  painter: _BandsPainter(
                    heights: heights,
                    colors: [for (final item in items) item.color],
                    income: income,
                    gap: _gap,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  children: [
                    for (final (i, item) in items.indexed) ...[
                      if (i > 0) const SizedBox(height: _gap),
                      SizedBox(
                        height: heights[i],
                        child: _Node(item: item, label: label),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Node extends StatelessWidget {
  const _Node({required this.item, required this.label});

  final MoneyFlowItem item;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Semantics(
      button: true,
      selected: item.selected,
      child: InkWell(
        key: item.key,
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: item.selected ? item.color.withValues(alpha: 0.1) : null,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(item.icon, size: 15, color: item.color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: MoneyText(
                        item.amount,
                        symbol: label,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: item.selected
                            ? FontWeight.w800
                            : FontWeight.w600,
                        color: item.selected ? null : colors.mutedText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The mockup's Sankey: the income bar on the left, one bar per node on
/// the right and a curved band from each piece of the income to its node.
class _BandsPainter extends CustomPainter {
  _BandsPainter({
    required this.heights,
    required this.colors,
    required this.income,
    required this.gap,
  });

  final List<double> heights;
  final List<Color> colors;
  final Color income;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    const leftBar = 12.0;
    const rightBar = 10.0;
    final right = size.width - rightBar;
    final total = heights.fold<double>(0, (sum, h) => sum + h);
    // The income bar is a little shorter than the nodes, as in the mockup.
    final span = size.height * 0.87;
    var left = (size.height - span) / 2;
    var top = 0.0;
    for (final (i, height) in heights.indexed) {
      final piece = span * height / total;
      final middle = (leftBar + right) / 2;
      final band = Path()
        ..moveTo(leftBar, left)
        ..cubicTo(middle, left, middle, top, right, top)
        ..lineTo(right, top + height)
        ..cubicTo(
          middle,
          top + height,
          middle,
          left + piece,
          leftBar,
          left + piece,
        )
        ..close();
      canvas
        ..drawPath(
          band,
          Paint()
            ..shader = LinearGradient(
              colors: [
                colors[i].withValues(alpha: 0.18),
                colors[i].withValues(alpha: 0.5),
              ],
            ).createShader(Rect.fromLTRB(leftBar, 0, right, size.height)),
        )
        ..drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(right, top, rightBar, height),
            const Radius.circular(5),
          ),
          Paint()..color = colors[i],
        );
      left += piece;
      top += height + gap;
    }
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, (size.height - span) / 2, leftBar, span),
        const Radius.circular(6),
      ),
      Paint()..color = income,
    );
  }

  @override
  bool shouldRepaint(_BandsPainter old) =>
      old.heights.join() != heights.join() ||
      old.colors.join() != colors.join() ||
      old.income != income;
}
