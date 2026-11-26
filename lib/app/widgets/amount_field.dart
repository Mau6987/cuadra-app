import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moneymap_app/app/theme.dart';

/// Lets through digits and one decimal separator, with at most [decimals]
/// digits after it; none when the currency has no decimals (CLP, PYG).
class AmountInputFormatter extends TextInputFormatter {
  AmountInputFormatter(this.decimals);

  final int decimals;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    final pattern = decimals == 0
        ? RegExp(r'^[\d.]*$')
        : RegExp(
            '^\\d*([.,]\\d{0,$decimals})?\$|^[\\d.]*(,\\d{0,$decimals})?\$',
          );
    return pattern.hasMatch(text) ? newValue : oldValue;
  }
}

/// A money field: the currency symbol before the number and a numeric
/// keyboard. [label] is what a screen reader says.
class AmountField extends StatefulWidget {
  const AmountField({
    required this.value,
    required this.symbol,
    required this.decimals,
    required this.label,
    required this.onChanged,
    this.fieldKey,
    this.enabled = true,
    this.fontSize = 20,
    this.textAlign = TextAlign.right,
    this.hint = '0',
    this.errorText,
    this.onBlur,
    super.key,
  });

  final String value;
  final String symbol;
  final int decimals;
  final String label;
  final ValueChanged<String> onChanged;
  final Key? fieldKey;
  final bool enabled;
  final double fontSize;
  final TextAlign textAlign;
  final String hint;

  /// Shown under the field and announced (the error sits next to its field).
  final String? errorText;

  /// When the field loses focus (the simulator restores the formatted amount).
  final VoidCallback? onBlur;

  @override
  State<AmountField> createState() => _AmountFieldState();
}

class _AmountFieldState extends State<AmountField> {
  late final _controller = TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(AmountField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) _controller.text = widget.value;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final muted = context.moneyMapColors.mutedText;
    final key = widget.fieldKey;
    return Semantics(
      label: widget.label,
      // The key's name, so Maestro finds the field by id.
      identifier: key is ValueKey<String> ? key.value : null,
      child: TextField(
        key: widget.fieldKey,
        controller: _controller,
        enabled: widget.enabled,
        keyboardType: TextInputType.numberWithOptions(
          decimal: widget.decimals > 0,
        ),
        inputFormatters: [AmountInputFormatter(widget.decimals)],
        textAlign: widget.textAlign,
        onChanged: widget.onChanged,
        onTapOutside: (_) {
          FocusScope.of(context).unfocus();
          widget.onBlur?.call();
        },
        onEditingComplete: () {
          FocusScope.of(context).unfocus();
          widget.onBlur?.call();
        },
        style: TextStyle(
          fontSize: widget.fontSize,
          fontWeight: FontWeight.w800,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
        decoration: InputDecoration(
          hintText: widget.hint,
          errorText: widget.errorText,
          errorMaxLines: 3,
          prefixIcon: Padding(
            padding: const EdgeInsets.only(left: 14, right: 6),
            child: Text(
              widget.symbol,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: muted,
              ),
            ),
          ),
          prefixIconConstraints: const BoxConstraints(),
        ),
      ),
    );
  }
}
