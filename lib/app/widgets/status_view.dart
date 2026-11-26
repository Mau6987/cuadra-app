import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

/// The status screens (MM-182), as in the web: a glass card with the icon
/// in its tinted square, an optional label ("Error 404"), the title, what
/// happened and what to do.
class StatusView extends StatelessWidget {
  const StatusView({
    required this.icon,
    required this.title,
    required this.body,
    required this.action,
    this.label,
    super.key,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget action;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: GlassCard(
            radius: 32,
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Icon(icon, size: 28, color: scheme.primary),
                ),
                const SizedBox(height: 18),
                if (label case final label?) ...[
                  Text(
                    label.toUpperCase(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 2.4,
                      color: scheme.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                Semantics(
                  header: true,
                  child: Text(
                    title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: colors.mutedText,
                  ),
                ),
                const SizedBox(height: 24),
                action,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
