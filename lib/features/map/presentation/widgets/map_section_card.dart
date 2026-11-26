import 'package:flutter/material.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

/// A card of the Map below Safe to Spend (Presupuestos, Money
/// Flow): a pane of glass with a title, its icon and an optional
/// [trailing]; the whole card opens [onTap].
class MapSectionCard extends StatelessWidget {
  const MapSectionCard({
    required this.onTap,
    required this.child,
    this.icon,
    this.title,
    this.trailing,
    super.key,
  });

  /// Without a [title] the card has no title row.
  final IconData? icon;
  final String? title;
  final VoidCallback onTap;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: GlassCard(
        radius: 26,
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (title case final title?) ...[
              Row(
                children: [
                  if (icon case final icon?) ...[
                    Icon(icon, size: 17),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  if (trailing case final trailing?)
                    Flexible(
                      // Tight: a short amount still sits on the right.
                      fit: FlexFit.tight,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerRight,
                        child: trailing,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
