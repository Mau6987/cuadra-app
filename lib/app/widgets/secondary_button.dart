import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// The mockup's `.gh`: a white card pill for the second action
/// ("Reenviar link"). Disabled, its text turns grey ("Reenviar en 0:59").
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.buttonKey,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: colors.cardShadows,
      ),
      child: TextButton(
        key: buttonKey,
        onPressed: onPressed,
        style: TextButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          backgroundColor: colors.cardFill,
          disabledBackgroundColor: colors.cardFill,
          foregroundColor: scheme.onSurface,
          disabledForegroundColor: colors.mutedText,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
            side: BorderSide(color: colors.cardBorder),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: Text(label, textAlign: TextAlign.center),
      ),
    );
  }
}
