import 'package:flutter/material.dart';

/// The mockup's main action: an accent pill with a soft accent shadow
/// (`0 10px 22px -10px` at 50 %), and a spinner while [busy]. Disabled, it
/// keeps the accent at 40 %.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    this.busy = false,
    this.height = 54,
    this.buttonKey,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool busy;
  final double height;

  /// Key for the inner [FilledButton], so tests and Maestro can find it.
  final Key? buttonKey;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final enabled = onPressed != null;
    final key = buttonKey;
    return Semantics(
      // The key's name, so Maestro finds the button by id.
      identifier: key is ValueKey<String> ? key.value : null,
      child: _pill(scheme, enabled),
    );
  }

  Widget _pill(ColorScheme scheme, bool enabled) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(height / 2),
        boxShadow: enabled
            ? [
                BoxShadow(
                  color: scheme.primary.withValues(alpha: 0.5),
                  blurRadius: 22,
                  spreadRadius: -10,
                  offset: const Offset(0, 10),
                ),
              ]
            : null,
      ),
      child: FilledButton(
        key: buttonKey,
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          minimumSize: Size.fromHeight(height),
          // The mockup dims the accent to 40 % instead of turning it grey.
          disabledBackgroundColor: scheme.primary.withValues(alpha: 0.4),
          disabledForegroundColor: scheme.onPrimary,
        ),
        child: busy
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: scheme.onPrimary,
                  semanticsLabel: label,
                ),
              )
            : Text(label),
      ),
    );
  }
}
