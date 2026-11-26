import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// The email being verified, as a pill: a white card chip, or a green one
/// with a check once it is verified ("ana@correo.com verificado").
class EmailChip extends StatelessWidget {
  const EmailChip({required this.label, this.verified = false, super.key});

  final String label;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final foreground = verified
        ? colors.onSuccessContainer
        : Theme.of(context).colorScheme.onSurface;
    return Container(
      constraints: const BoxConstraints(minHeight: 34),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: verified ? colors.successContainer : colors.cardFill,
        borderRadius: BorderRadius.circular(17),
        border: verified ? null : Border.all(color: colors.cardBorder),
        boxShadow: verified ? null : colors.cardShadows,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (verified) ...[
            Icon(Icons.check, size: 14, color: foreground),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: verified ? 12 : 14,
                fontWeight: FontWeight.w700,
                color: foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
