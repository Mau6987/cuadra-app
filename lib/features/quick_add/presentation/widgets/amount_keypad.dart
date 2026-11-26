import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/quick_add/domain/amount_entry.dart';

/// The mockup's keypad: 1 to 9, the comma, 0 and delete. The comma is off
/// in a currency without decimals.
class AmountKeypad extends StatelessWidget {
  const AmountKeypad({required this.onKey, required this.decimals, super.key});

  final ValueChanged<AmountKey> onKey;
  final int decimals;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget key(String text, AmountKey value, {String? label, String? id}) =>
        _Key(
          key: Key('keypad_${id ?? text}'),
          text: text,
          label: label ?? text,
          onTap: () => onKey(value),
        );
    return Semantics(
      container: true,
      label: l10n.quickAddKeypad,
      child: Column(
        children: [
          for (final row in const [
            [1, 2, 3],
            [4, 5, 6],
            [7, 8, 9],
          ])
            _Row([for (final d in row) key('$d', DigitKey(d))]),
          _Row([
            if (decimals > 0)
              key(
                ',',
                const DecimalSeparatorKey(),
                label: l10n.quickAddComma,
                id: 'comma',
              )
            else
              const SizedBox.shrink(),
            key('0', const DigitKey(0)),
            _Key(
              key: const Key('keypad_delete'),
              icon: Icons.backspace_outlined,
              label: l10n.quickAddDelete,
              onTap: () => onKey(const DeleteKey()),
            ),
          ]),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.children);

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      children: [
        for (final (i, child) in children.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: child),
        ],
      ],
    ),
  );
}

class _Key extends StatelessWidget {
  const _Key({
    required this.label,
    required this.onTap,
    this.text,
    this.icon,
    super.key,
  });

  final String? text;
  final IconData? icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final key = this.key;
    return Semantics(
      button: true,
      label: label,
      // The key's name, so Maestro finds the key by id.
      identifier: key is ValueKey<String> ? key.value : null,
      excludeSemantics: true,
      child: Material(
        color: colors.cardFill,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            unawaited(HapticFeedback.selectionClick());
            onTap();
          },
          child: SizedBox(
            height: 50,
            child: Center(
              child: icon != null
                  ? Icon(icon, size: 22)
                  : Text(
                      text!,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
