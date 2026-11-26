import 'package:flutter/material.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The eye button of a password field: shows or hides what was typed.
class PasswordVisibilityToggle extends StatelessWidget {
  const PasswordVisibilityToggle({
    required this.obscured,
    required this.onPressed,
    super.key,
  });

  final bool obscured;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return IconButton(
      tooltip: obscured ? l10n.passwordShow : l10n.passwordHide,
      icon: Icon(
        obscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
        size: 20,
      ),
      onPressed: onPressed,
    );
  }
}
