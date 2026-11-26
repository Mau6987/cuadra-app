import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';

/// Four 5 px segments under the password that fill with its strength, as in
/// the mockup "Tus datos": coral when weak, amber when fair, green after.
class PasswordStrengthBar extends StatelessWidget {
  const PasswordStrengthBar({required this.strength, super.key});

  final PasswordStrength strength;

  static const _segments = 4;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final fill = switch (strength) {
      PasswordStrength.weak => colors.danger,
      PasswordStrength.fair => colors.warning,
      PasswordStrength.good ||
      PasswordStrength.strong ||
      PasswordStrength.none => colors.success,
    };
    final label = switch (strength) {
      PasswordStrength.none => null,
      PasswordStrength.weak => l10n.registerPasswordStrengthWeak,
      PasswordStrength.fair => l10n.registerPasswordStrengthFair,
      PasswordStrength.good => l10n.registerPasswordStrengthGood,
      PasswordStrength.strong => l10n.registerPasswordStrengthStrong,
    };

    return Semantics(
      label: label == null
          ? null
          : l10n.registerPasswordStrengthSemantics(
              label,
              strength.level,
              _segments,
            ),
      liveRegion: true,
      child: Row(
        children: [
          for (var i = 1; i <= _segments; i++) ...[
            if (i > 1) const SizedBox(width: 6),
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 5,
                decoration: BoxDecoration(
                  color: i <= strength.level ? fill : colors.fieldFill,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
