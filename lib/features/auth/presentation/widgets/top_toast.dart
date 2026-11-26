import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// The mockup's `.toast`: a dark pill near the top with a green check
/// ("Link reenviado"). Place it in a [Stack]; it hides when [message] is null.
class TopToast extends StatelessWidget {
  const TopToast({required this.message, super.key});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: message == null
          ? const SizedBox.shrink()
          : Semantics(
              key: ValueKey(message),
              liveRegion: true,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: scheme.onSurface,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: colors.shadow.withValues(alpha: 0.5),
                      blurRadius: 30,
                      spreadRadius: -12,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.check, size: 18, color: colors.success),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        message,
                        style: TextStyle(
                          color: scheme.surface,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
