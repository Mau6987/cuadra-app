import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// The mockup's `.msg` under a field: 13 px bold with an icon, coral for an
/// error and green for a check that passed ("Las contraseñas coinciden").
class InlineMessage extends StatelessWidget {
  const InlineMessage(this.text, {this.success = false, super.key});

  final String text;
  final bool success;

  @override
  Widget build(BuildContext context) {
    final color = success
        ? context.moneyMapColors.onSuccessContainer
        : Theme.of(context).colorScheme.error;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(
              success ? Icons.check : Icons.error_outline,
              size: 16,
              color: color,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
