import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "Let's map your money." (mockup 05; spec 007, RF-2 and RF-12): the main
/// currency, with the country's one suggested. Saving it seeds the initial
/// categories.
class OnboardingCurrencyScreen extends ConsumerStatefulWidget {
  const OnboardingCurrencyScreen({super.key});

  @override
  ConsumerState<OnboardingCurrencyScreen> createState() =>
      _OnboardingCurrencyScreenState();
}

class _OnboardingCurrencyScreenState
    extends ConsumerState<OnboardingCurrencyScreen> {
  static const _shortList = 6;

  var _showAll = false;

  /// The currency chosen when the list loaded: it goes right after the
  /// suggested one so it is in sight. Tapping another one does not reorder
  /// the tiles, or the tapped one would jump to another cell (BUG-017).
  String? _pinned;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    if (state.currencies.isNotEmpty) _pinned ??= state.currencyCode;
    final options = _ordered(state);
    final visible = _showAll ? options : options.take(_shortList).toList();
    final suggested = state.currencies
        .where((c) => c.code == state.suggestedCurrency)
        .firstOrNull;
    final country = state.country;

    return OnboardingScaffold(
      step: OnboardingStep.currency,
      onBack: () =>
          context.go(AppRoutes.onboardingStep(OnboardingStep.country)),
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        PrimaryButton(
          buttonKey: const Key('onboarding_currency_continue'),
          label: l10n.onboardingContinue,
          busy: state.saving,
          height: 56,
          onPressed: state.currencyCode == null || state.saving
              ? null
              : () async {
                  final saved = await controller.saveCurrency();
                  if (saved && context.mounted) {
                    context.go(
                      AppRoutes.onboardingStep(OnboardingStep.accounts),
                    );
                  }
                },
        ),
      ],
      children: [
        const _MapHero(),
        const SizedBox(height: 22),
        Semantics(
          header: true,
          child: Text(
            l10n.onboardingCurrencyTitle,
            style: const TextStyle(
              fontSize: 27,
              height: 1.12,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.8,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.onboardingCurrencySubtitle,
          style: TextStyle(fontSize: 14, color: colors.mutedText),
        ),
        if (suggested != null && country != null) ...[
          const SizedBox(height: 14),
          SurfaceCard(
            radius: 18,
            padding: const EdgeInsets.fromLTRB(12, 6, 4, 6),
            child: Row(
              children: [
                OnboardingTile(
                  color: colors.success,
                  text: country.code,
                  size: 32,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.onboardingCurrencySuggestion(
                      country.name,
                      suggested.name,
                      suggested.symbol,
                    ),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(
                    AppRoutes.onboardingStep(OnboardingStep.country),
                  ),
                  child: Text(l10n.onboardingCurrencyChange),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth < 300 ? 2 : 3;
            final width = (constraints.maxWidth - 10 * (columns - 1)) / columns;
            return Semantics(
              container: true,
              child: Wrap(
                spacing: 10,
                runSpacing: 12,
                children: [
                  for (final option in visible)
                    SizedBox(
                      width: width,
                      child: _CurrencyTile(
                        option: option,
                        selected: option.code == state.currencyCode,
                        suggested: option.code == state.suggestedCurrency,
                        badge: l10n.onboardingCurrencySuggestedBadge,
                        onTap: () => controller.selectCurrency(option.code),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              l10n.onboardingCurrencyFreePlan,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: colors.mutedText,
              ),
            ),
            if (options.length > _shortList)
              TextButton(
                key: const Key('onboarding_currency_see_all'),
                // "Ver menos" hides the rest, so the chosen one is pinned
                // again to stay in sight.
                onPressed: () => setState(() {
                  _showAll = !_showAll;
                  if (!_showAll) _pinned = state.currencyCode;
                }),
                child: Text(
                  _showAll
                      ? l10n.onboardingCurrencySeeLess
                      : l10n.onboardingCurrencySeeAll(options.length),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, size: 16, color: scheme.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l10n.onboardingCurrencyNoConversion,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// The suggested currency first, then the pinned one, then the rest in
  /// the API's order (Mis monedas first).
  List<CurrencyOption> _ordered(OnboardingState state) {
    final active = state.currencies.where((c) => c.isActive).toList();
    int rank(CurrencyOption c) => c.code == state.suggestedCurrency
        ? 0
        : c.code == _pinned
        ? 1
        : 2;
    final indexed = active.asMap().entries.toList()
      ..sort((a, b) {
        final byRank = rank(a.value).compareTo(rank(b.value));
        return byRank != 0 ? byRank : a.key.compareTo(b.key);
      });
    return [for (final entry in indexed) entry.value];
  }
}

class _CurrencyTile extends StatelessWidget {
  const _CurrencyTile({
    required this.option,
    required this.selected,
    required this.suggested,
    required this.badge,
    required this.onTap,
  });

  final CurrencyOption option;
  final bool selected;
  final bool suggested;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final foreground = selected ? scheme.onPrimary : scheme.onSurface;
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      label: '${option.name}, ${option.code}${suggested ? ', $badge' : ''}',
      excludeSemantics: true,
      // passthrough: the tile takes the cell's width; a loose Stack would
      // shrink it to its text and the badge would stick out.
      child: Stack(
        clipBehavior: Clip.none,
        fit: StackFit.passthrough,
        children: [
          SelectableSurface(
            inkKey: Key('onboarding_currency_${option.code}'),
            selected: selected,
            color: colors.cardFill,
            selectedColor: scheme.primary,
            borderColor: colors.cardBorder,
            selectedBorderColor: scheme.primary,
            selectedBorderWidth: 1,
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 76),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      option.symbol,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: foreground,
                      ),
                    ),
                    Text(
                      option.code,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                        color: foreground.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (suggested)
            Positioned(
              top: -9,
              left: 0,
              right: 0,
              child: Center(
                // No `alignment`: it would stretch the badge to the tile.
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.success,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    badge,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.4,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The mockup's map card: a dotted route between two coins and a pin.
class _MapHero extends StatelessWidget {
  const _MapHero();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    return ExcludeSemantics(
      child: SurfaceCard(
        radius: 32,
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: 132,
          child: CustomPaint(
            painter: _RoutePainter(
              route: colors.mutedText.withValues(alpha: 0.6),
              coinA: colors.success,
              coinB: colors.warning,
            ),
            child: Align(
              alignment: const Alignment(0.86, -0.5),
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  Icons.location_on_outlined,
                  color: scheme.onPrimary,
                  size: 28,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  _RoutePainter({
    required this.route,
    required this.coinA,
    required this.coinB,
  });

  final Color route;
  final Color coinA;
  final Color coinB;

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(double x, double y) =>
        Offset(size.width * x / 350, size.height * y / 132);
    final path = Path()
      ..moveTo(at(44, 108).dx, at(44, 108).dy)
      ..cubicTo(
        at(90, 50).dx,
        at(90, 50).dy,
        at(120, 32).dx,
        at(120, 32).dy,
        at(152, 54).dx,
        at(152, 54).dy,
      )
      ..cubicTo(
        at(190, 80).dx,
        at(190, 80).dy,
        at(240, 92).dx,
        at(240, 92).dy,
        at(296, 44).dx,
        at(296, 44).dy,
      );
    final dot = Paint()..color = route;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 12) {
        canvas.drawCircle(metric.getTangentForOffset(d)!.position, 2, dot);
      }
    }
    canvas
      ..drawCircle(at(45, 116), 19, Paint()..color = coinA)
      ..drawCircle(at(152, 60), 16, Paint()..color = coinB);
  }

  @override
  bool shouldRepaint(_RoutePainter oldDelegate) =>
      oldDelegate.route != route ||
      oldDelegate.coinA != coinA ||
      oldDelegate.coinB != coinB;
}
