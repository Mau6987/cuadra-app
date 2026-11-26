import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

/// One option of a [SegmentedChoice].
class SegmentOption<T> {
  const SegmentOption(this.value, this.label, {this.icon, this.color});

  final T value;
  final String label;
  final IconData? icon;

  /// The fill when selected; the ink pill when null ("Efectivo · Tarjeta").
  /// Quick Add uses coral for "Gasto" and green for "Ingreso".
  final Color? color;
}

/// The mockups' `.seg` row on glass: equal options, the selected one
/// filled.
class SegmentedChoice<T> extends StatelessWidget {
  const SegmentedChoice({
    required this.options,
    required this.selected,
    required this.onChanged,
    this.label,
    super.key,
  });

  final List<SegmentOption<T>> options;
  final T selected;
  final ValueChanged<T>? onChanged;

  /// What a screen reader calls the group ("Tipo de cuenta").
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      container: true,
      child: GlassCard(
        radius: 25,
        padding: const EdgeInsets.all(4),
        child: Row(
          children: [
            for (final option in options)
              Expanded(
                child: _Segment(option: option, parent: this),
              ),
          ],
        ),
      ),
    );
  }
}

class _Segment<T> extends StatelessWidget {
  const _Segment({required this.option, required this.parent});

  final SegmentOption<T> option;
  final SegmentedChoice<T> parent;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final on = option.value == parent.selected;
    final fill = option.color ?? colors.segmentSelected;
    final foreground = !on
        ? colors.mutedText
        : option.color == null
        ? colors.onSegmentSelected
        : Colors.white;
    final onChanged = parent.onChanged;
    return Semantics(
      button: true,
      selected: on,
      excludeSemantics: true,
      label: option.label,
      child: InkWell(
        key: ValueKey('segment_${option.value}'),
        borderRadius: BorderRadius.circular(21),
        onTap: on || onChanged == null ? null : () => onChanged(option.value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: const BoxConstraints(minHeight: 42),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: on ? fill : null,
            borderRadius: BorderRadius.circular(21),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (option.icon != null) ...[
                Icon(option.icon, size: 16, color: foreground),
                const SizedBox(width: 6),
              ],
              Flexible(
                child: Text(
                  option.label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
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
