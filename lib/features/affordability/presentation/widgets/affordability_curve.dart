import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/money/money.dart';

/// The balance projection of Can I Afford It? (spec 005, RF-14): from the
/// balance today to the month the purchase fits, with the price as a dashed
/// line. The values come from the API; the curve is only a drawing.
class AffordabilityCurve extends StatelessWidget {
  const AffordabilityCurve({
    required this.values,
    required this.amount,
    required this.startLabel,
    required this.endLabel,
    required this.savingsLabel,
    required this.priceLabel,
    required this.semanticsLabel,
    super.key,
  });

  /// The projected balances, oldest first.
  final List<Money> values;
  final Money amount;
  final String startLabel;
  final String endLabel;
  final String savingsLabel;
  final String priceLabel;
  final String semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Column(
        children: [
          SizedBox(
            height: 118,
            width: double.infinity,
            child: CustomPaint(
              key: const Key('afford_curve'),
              painter: _CurvePainter(
                values: [for (final value in values) value.amount.toDouble()],
                amount: amount.amount.toDouble(),
                line: colors.success,
                price: colors.warning,
                fill: colors.success.withValues(alpha: 0.18),
                surface: scheme.surface,
                ink: scheme.onSurface,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                startLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
              const Spacer(),
              Text(
                endLabel,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _Legend(color: colors.success, label: savingsLabel),
              const SizedBox(width: 16),
              _Legend(color: colors.warning, label: priceLabel, dashed: true),
            ],
          ),
        ],
      ),
    );
  }
}

class _CurvePainter extends CustomPainter {
  _CurvePainter({
    required this.values,
    required this.amount,
    required this.line,
    required this.price,
    required this.fill,
    required this.surface,
    required this.ink,
  });

  final List<double> values;
  final double amount;
  final Color line;
  final Color price;

  /// The color under the line, faded to transparent at the bottom.
  final Color fill;
  final Color surface;
  final Color ink;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final all = [...values, amount, 0.0];
    var low = all.reduce(math.min);
    var high = all.reduce(math.max);
    if (high == low) {
      high += 1;
      low -= 1;
    }
    const pad = 10.0;
    final count = values.length;
    double x(int i) => count < 2
        ? size.width / 2
        : pad + (size.width - 2 * pad) * i / (count - 1);
    double y(double value) =>
        pad + (size.height - 2 * pad) * (1 - (value - low) / (high - low));

    final points = [for (var i = 0; i < count; i++) Offset(x(i), y(values[i]))];
    final path = _smooth(points);

    // The area under the curve, darker at the top.
    final area = Path.from(path)
      ..lineTo(points.last.dx, size.height)
      ..lineTo(points.first.dx, size.height)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [fill, fill.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );

    // The price as a dashed line.
    _dashed(
      canvas,
      Offset(0, y(amount)),
      Offset(size.width, y(amount)),
      Paint()
        ..color = price
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Today and the estimated month.
    void dot(Offset at, double radius, Paint paint) =>
        canvas.drawCircle(at, radius, paint);
    dot(points.first, 4, Paint()..color = line);
    dot(points.last, 7, Paint()..color = surface);
    dot(
      points.last,
      7,
      Paint()
        ..color = ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  /// A Catmull-Rom curve through [points], so the projection does not look
  /// like a ruler even when the monthly steps are uneven.
  Path _smooth(List<Offset> points) {
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (var i = 0; i < points.length - 1; i++) {
      final p0 = points[i == 0 ? 0 : i - 1];
      final p1 = points[i];
      final p2 = points[i + 1];
      final p3 = points[i + 2 < points.length ? i + 2 : points.length - 1];
      final c1 = Offset(
        p1.dx + (p2.dx - p0.dx) / 6,
        p1.dy + (p2.dy - p0.dy) / 6,
      );
      final c2 = Offset(
        p2.dx - (p3.dx - p1.dx) / 6,
        p2.dy - (p3.dy - p1.dy) / 6,
      );
      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }
    return path;
  }

  void _dashed(Canvas canvas, Offset from, Offset to, Paint paint) {
    final length = (to - from).distance;
    if (length == 0) return;
    final step = (to - from) / length;
    for (var d = 0.0; d < length; d += 11) {
      final end = d + 6 < length ? d + 6 : length;
      canvas.drawLine(from + step * d, from + step * end, paint);
    }
  }

  @override
  bool shouldRepaint(_CurvePainter oldDelegate) =>
      oldDelegate.values != values ||
      oldDelegate.amount != amount ||
      oldDelegate.line != line ||
      oldDelegate.price != price ||
      oldDelegate.fill != fill ||
      oldDelegate.surface != surface ||
      oldDelegate.ink != ink;
}

class _Legend extends StatelessWidget {
  const _Legend({
    required this.color,
    required this.label,
    this.dashed = false,
  });

  final Color color;
  final String label;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (dashed)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++)
                Container(
                  width: 5,
                  height: 3,
                  margin: EdgeInsets.only(left: i == 0 ? 0 : 2),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
            ],
          )
        else
          Container(
            width: 16,
            height: 3,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        const SizedBox(width: 6),
        Text(
          label,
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
