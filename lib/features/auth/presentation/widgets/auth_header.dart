import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// Top of the sign-up screens: a 44 px card-style back button and, when
/// given, the title at 28 px (mockups 02 to 04).
class AuthHeader extends StatelessWidget {
  const AuthHeader({required this.onBack, this.title, super.key});

  final VoidCallback onBack;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final title = this.title;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: colors.cardShadows,
            ),
            child: IconButton.filled(
              key: const Key('auth_back'),
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              style: IconButton.styleFrom(
                backgroundColor: colors.cardFill,
                foregroundColor: scheme.onSurface,
                fixedSize: const Size.square(44),
                side: BorderSide(color: colors.cardBorder),
              ),
              icon: const Icon(Icons.chevron_left),
              onPressed: onBack,
            ),
          ),
          if (title != null) ...[
            const SizedBox(width: 14),
            Expanded(
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
