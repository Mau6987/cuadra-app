import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';

/// The color of the n-th currency in the tabs, the rings and the cards, as
/// in the mockup: green, indigo and amber, then grey.
Color currencyColor(BuildContext context, int index) {
  final colors = context.moneyMapColors;
  return switch (index) {
    0 => colors.success,
    1 => Theme.of(context).colorScheme.primary,
    2 => colors.warning,
    _ => colors.mutedText,
  };
}
