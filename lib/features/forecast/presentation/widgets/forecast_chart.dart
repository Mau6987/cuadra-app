import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// One line of a [ForecastChart]: the balances the API gave, left to right.
@immutable
class ForecastLine {
  const ForecastLine(this.values, {required this.color, this.dashed = false});

  final List<Decimal> values;
  final Color color;
  final bool dashed;
}

/// The mockups' Forecast line ("Forecast", "Escenarios · What If?"): the
/// projected balance at each point, with its [labels] below. The amounts
/// only place the dots; every number shown comes from the API.
class ForecastChart extends StatelessWidget {
  const ForecastChart({
    required this.lines,
    required this.labels,
    required this.semanticsLabel,
    this.highlight,
    this.height = 130,
    super.key,
  });

  /// All of the same length as [labels].
  final List<ForecastLine> lines;
  final List<String> labels;
  final String semanticsLabel;

  /// The point drawn bigger and with a guide (the horizon picked).
  final int? highlight;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final ink = scheme.onSurface;
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: Column(
        children: [
          SizedBox(
            height: height,
            width: double.infinity,
            child: CustomPaint(
              painter: _ForecastPainter(
                lines: lines,
                highlight: highlight,
                ink: ink,
                fill: scheme.surface,
                zero: colors.divider,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              for (final (i, label) in labels.indexed)
                Expanded(
                  child: Text(
                    label,
                    textAlign: i == 0
                        ? TextAlign.start
                        : i == labels.length - 1
                        ? TextAlign.end
                        : TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: i == highlight
                          ? FontWeight.w800
                          : FontWeight.w600,
                      color: i == highlight ? ink : colors.mutedText,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ForecastPainter extends CustomPainter {
  _ForecastPainter({
    required this.lines,
    required this.highlight,
    required this.ink,
    required this.fill,
    required this.zero,
  });

  final List<ForecastLine> lines;
  final int? highlight;
  final Color ink;

  /// Inside the highlighted dot: white in light, the surface in dark.
  final Color fill;
  final Color zero;

  @override
  void paint(Canvas canvas, Size size) {
    final all = [for (final line in lines) ...line.values];
    if (all.isEmpty) return;
    // A ratio for the drawing only; the amounts are the API's.
    final values = all.map((v) => v.toDouble()).toList();
    var low = values.reduce((a, b) => a < b ? a : b);
    var high = values.reduce((a, b) => a > b ? a : b);
    if (high == low) {
      high += 1;
      low -= 1;
    }
    const pad = 10.0;
    final count = lines.first.values.length;
    double x(int i) => count < 2
        ? size.width / 2
        : pad + (size.width - 2 * pad) * i / (count - 1);
    double y(double v) =>
        pad + (size.height - 2 * pad) * (1 - (v - low) / (high - low));

    if (low < 0 && high > 0) {
      canvas.drawLine(
        Offset(0, y(0)),
        Offset(size.width, y(0)),
        Paint()
          ..color = zero
          ..strokeWidth = 1.5,
      );
    }

    final guide = highlight;
    if (guide != null && guide < count) {
      _dashed(
        canvas,
        Offset(x(guide), 4),
        Offset(x(guide), size.height - 4),
        Paint()
          ..color = ink.withValues(alpha: 0.25)
          ..strokeWidth = 1,
        dash: 3,
        gap: 4,
      );
    }

    for (final line in lines) {
      final points = [
        for (final (i, v) in line.values.indexed) Offset(x(i), y(v.toDouble())),
      ];
      final paint = Paint()
        ..color = line.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = line.dashed ? 2 : 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      for (var i = 1; i < points.length; i++) {
        if (line.dashed) {
          _dashed(canvas, points[i - 1], points[i], paint, dash: 5, gap: 5);
        } else {
          canvas.drawLine(points[i - 1], points[i], paint);
        }
      }
      if (line.dashed) continue;
      for (final (i, point) in points.indexed) {
        if (i == guide) {
          canvas
            ..drawCircle(point, 7, Paint()..color = fill)
            ..drawCircle(
              point,
              7,
              Paint()
                ..color = ink
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3,
            );
        } else {
          canvas.drawCircle(point, i == 0 ? 4 : 5, Paint()..color = line.color);
        }
      }
    }
  }

  void _dashed(
    Canvas canvas,
    Offset from,
    Offset to,
    Paint paint, {
    required double dash,
    required double gap,
  }) {
    final length = (to - from).distance;
    if (length == 0) return;
    final step = (to - from) / length;
    for (var d = 0.0; d < length; d += dash + gap) {
      final end = d + dash < length ? d + dash : length;
      canvas.drawLine(from + step * d, from + step * end, paint);
    }
  }

  @override
  bool shouldRepaint(_ForecastPainter oldDelegate) =>
      oldDelegate.lines != lines ||
      oldDelegate.highlight != highlight ||
      oldDelegate.ink != ink ||
      oldDelegate.fill != fill ||
      oldDelegate.zero != zero;
}
