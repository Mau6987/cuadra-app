import 'package:flutter/material.dart';

/// The MoneyMap logo (`assets/images/logo/logo.png`): the money pin over
/// the map, on a rounded tile like the app icon, with a soft navy shadow so
/// it floats on the glass ground.
class MoneyMapLogo extends StatelessWidget {
  const MoneyMapLogo({required this.semanticLabel, super.key});

  final String semanticLabel;

  static const asset = 'assets/images/logo/logo.png';
  static const _tile = 112.0;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(30);
    return Semantics(
      image: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox(
        height: 130,
        child: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x40112A5C),
                  blurRadius: 26,
                  spreadRadius: -8,
                  offset: Offset(0, 12),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: Image.asset(
                asset,
                width: _tile,
                height: _tile,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
