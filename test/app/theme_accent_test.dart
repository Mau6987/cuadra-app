import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/theme.dart';

void main() {
  test('BUG-007 the dark theme follows the chosen accent', () {
    const teal = Color(0xFF0E7C86);

    final dark = AppTheme.dark(accent: teal).colorScheme.primary;

    expect(dark, isNot(AppTheme.dark().colorScheme.primary));
    // Lighter than the accent itself, so it reads on the dark ground.
    expect(dark.computeLuminance(), greaterThan(teal.computeLuminance()));
    expect(AppTheme.light(accent: teal).colorScheme.primary, teal);
  });
}
