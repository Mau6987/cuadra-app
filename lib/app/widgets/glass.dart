import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

/// The mockup's liquid glass (`.g` and `.m1` in "10 · Map"): translucent
/// white over soft color blobs, blurred behind, with a white edge and a
/// sheen on top. Dark mode keeps the same shape at low light.
enum _GlassTokens {
  light(
    // A soft white with deep navy in the corners (the logo's navy and a
    // dark royal blue): blue that reads as blue, not as sky blue.
    ground: Color(0xFFE9EDF7),
    blobs: [
      Color(0xF2142680),
      Color(0xF20B1A5C),
      Color(0xE61A2E99),
      Color(0xF2091447),
    ],
    // `linear-gradient(155deg, .74, .38 52%, .52)` of white.
    fill: [Color(0xC7FFFFFF), Color(0x75FFFFFF), Color(0x94FFFFFF)],
    edge: Color(0xD1FFFFFF),
    sheen: Color(0x8CFFFFFF),
    shadow: Color(0x400B1F5C),
  ),
  dark(
    // Almost black navy, with the same deep blues in the corners.
    ground: Color(0xFF060A18),
    blobs: [
      Color(0xCC142680),
      Color(0xB30B1A5C),
      Color(0xBF1A2E99),
      Color(0xB3091447),
    ],
    fill: [Color(0x24FFFFFF), Color(0x0FFFFFFF), Color(0x17FFFFFF)],
    edge: Color(0x29FFFFFF),
    sheen: Color(0x1FFFFFFF),
    shadow: Color(0x66000000),
  );

  _GlassTokens({
    required this.ground,
    required this.blobs,
    required this.fill,
    required this.edge,
    required this.sheen,
    required this.shadow,
  });

  final Color ground;
  final List<Color> blobs;
  final List<Color> fill;
  final Color edge;
  final Color sheen;
  final Color shadow;

  static _GlassTokens of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

/// The ground the glass floats on: white with four touches of deep navy,
/// laid out like the mockup's `.m1` radial gradients.
class GlassBackground extends StatelessWidget {
  const GlassBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final tokens = _GlassTokens.of(context);
    // Center and size of each blob, from `.m1`.
    // Deep navy on the right and the bottom; the top and the left stay
    // light, where the titles and the section labels sit on the ground.
    const spots = [
      (Alignment(1.2, -0.2), 0.95),
      (Alignment(1.2, 0.7), 0.85),
      (Alignment(0.4, 1.25), 0.95),
      (Alignment(-0.6, 1.3), 0.6),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(color: tokens.ground),
      child: Stack(
        children: [
          for (final (i, (center, radius)) in spots.indexed)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: center,
                    radius: radius,
                    colors: [
                      tokens.blobs[i],
                      tokens.blobs[i].withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

/// A pane of glass: blurs what is behind it, with the mockup's white
/// gradient, edge, sheen and shadow. With [onTap] the whole pane is a
/// button.
class GlassCard extends StatelessWidget {
  const GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 28,
    this.onTap,
    this.edge,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final VoidCallback? onTap;

  /// Replaces the white edge, to mark a selected pane.
  final Color? edge;

  @override
  Widget build(BuildContext context) {
    final tokens = _GlassTokens.of(context);
    final shape = BorderRadius.circular(radius);
    Widget content = Padding(padding: padding, child: child);
    if (onTap != null) {
      content = Material(
        type: MaterialType.transparency,
        child: InkWell(borderRadius: shape, onTap: onTap, child: content),
      );
    }
    return DecoratedBox(
      // The shadow sits outside the clip, or the blur would cut it.
      decoration: BoxDecoration(
        borderRadius: shape,
        boxShadow: [
          BoxShadow(
            color: tokens.shadow,
            blurRadius: 34,
            spreadRadius: -10,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          // CSS `blur(26px)` is about a sigma of 13.
          filter: ImageFilter.blur(sigmaX: 13, sigmaY: 13),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: shape,
              gradient: LinearGradient(
                begin: const Alignment(-0.6, -1),
                end: const Alignment(0.6, 1),
                stops: const [0, 0.52, 1],
                colors: tokens.fill,
              ),
              border: Border.all(color: edge ?? tokens.edge),
            ),
            // The sheen: light caught on the top edge.
            foregroundDecoration: BoxDecoration(
              borderRadius: shape,
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0, 0.14],
                colors: [tokens.sheen, tokens.sheen.withValues(alpha: 0)],
              ),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}

/// Puts every page on the glass ground, under the platform's own
/// transition: each page is opaque while it slides, so two pages never
/// show through each other.
class GlassPageTransitionsBuilder extends PageTransitionsBuilder {
  const GlassPageTransitionsBuilder(this.platform);

  /// The transition the platform uses by default.
  final PageTransitionsBuilder platform;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => platform.buildTransitions(
    route,
    context,
    animation,
    secondaryAnimation,
    GlassBackground(child: child),
  );
}
