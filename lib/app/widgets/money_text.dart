import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// An amount as text, or "•••" while private mode is on (spec 001;
/// spec 003, RF-12; spec 004, RF-11).
class MoneyText extends ConsumerWidget {
  const MoneyText(
    this.money, {
    required this.symbol,
    this.style,
    this.prefix = '',
    this.textAlign,
    this.dropZeroDecimals = true,
    super.key,
  });

  final Money money;
  final String symbol;
  final String prefix;
  final TextStyle? style;
  final TextAlign? textAlign;

  /// "Bs 2.500" instead of "Bs 2.500,00"; off where the mockup shows the
  /// cents ("Bs 0,00" in "Mis cuentas").
  final bool dropZeroDecimals;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidden = ref.watch(amountsHiddenProvider);
    final l10n = AppLocalizations.of(context);
    // An empty symbol leaves the bare number ("−700" between the
    // waterfall's first and last bars).
    final formatted = symbol.isEmpty
        ? MoneyFormat.number(money, dropZeroDecimals: dropZeroDecimals)
        : MoneyFormat.withSymbol(
            money,
            symbol,
            dropZeroDecimals: dropZeroDecimals,
          );
    final text = hidden ? l10n.moneyHidden : '$prefix$formatted';
    return Semantics(
      label: hidden ? l10n.moneyHiddenAmount : null,
      excludeSemantics: hidden,
      child: Text(
        text,
        textAlign: textAlign,
        style: (style ?? const TextStyle()).copyWith(
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
