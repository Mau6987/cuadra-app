import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// Small label above an input, as in the mockup's form cards
/// (12 px semibold, muted).
class LabeledField extends StatelessWidget {
  const LabeledField({required this.label, required this.child, super.key});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final key = child.key;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: context.moneyMapColors.mutedText,
            ),
          ),
        ),
        // The field's key name, so Maestro finds it by id.
        if (key is ValueKey<String>)
          Semantics(identifier: key.value, child: child)
        else
          child,
      ],
    );
  }
}
