import 'package:flutter/material.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

/// The app's card: a pane of liquid glass ([GlassCard]) on every screen,
/// from login to the Map.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 28,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) =>
      GlassCard(padding: padding, radius: radius, child: child);
}
