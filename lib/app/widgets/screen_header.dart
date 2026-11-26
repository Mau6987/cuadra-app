import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The mockups' header for a pushed screen: a circle of glass to go back,
/// the title, and an optional circle of glass on the right ("+" in
/// "Cuentas").
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    required this.title,
    this.backKey,
    this.action,
    this.showBack = true,
    super.key,
  });

  final String title;
  final Key? backKey;

  /// Usually a [GlassIconButton].
  final Widget? action;

  /// Off on a tab's root screen, which has nothing to go back to.
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (showBack) ...[
          GlassIconButton(
            key: backKey,
            icon: Icons.chevron_left,
            tooltip: AppLocalizations.of(context).commonBack,
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(AppRoutes.home),
          ),
          const SizedBox(width: 14),
        ],
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.7,
              ),
            ),
          ),
        ),
        if (action != null) ...[const SizedBox(width: 10), action!],
      ],
    );
  }
}

/// The mockup's `.g.ib`: a 44 px circle of glass with an icon.
class GlassIconButton extends StatelessWidget {
  const GlassIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.color,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 22,
      padding: EdgeInsets.zero,
      child: IconButton(
        tooltip: tooltip,
        onPressed: onPressed,
        color: color,
        style: IconButton.styleFrom(fixedSize: const Size.square(44)),
        icon: Icon(icon),
      ),
    );
  }
}
