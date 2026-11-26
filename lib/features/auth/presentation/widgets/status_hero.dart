import 'package:flutter/material.dart';

/// The mockup's `.hero`: an icon on a 72 px tile inside two soft rings of
/// the same color (indigo while waiting, green when verified, amber when
/// not seen yet, coral when expired).
class StatusHero extends StatelessWidget {
  const StatusHero({
    required this.color,
    required this.icon,
    this.ringOpacity = 0.1,
    super.key,
  });

  final Color color;
  final IconData icon;
  final double ringOpacity;

  @override
  Widget build(BuildContext context) {
    final ring = BoxDecoration(
      shape: BoxShape.circle,
      color: color.withValues(alpha: ringOpacity),
    );
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: 140,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(child: DecoratedBox(decoration: ring)),
            Positioned.fill(
              left: 18,
              top: 18,
              right: 18,
              bottom: 18,
              child: DecoratedBox(decoration: ring),
            ),
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(icon, size: 32, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
