import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';

/// Layout of the onboarding steps (mockups 05a to 05f): the back button and
/// the progress bar on top, the title, the content that scrolls with large
/// text, and the actions pinned at the bottom.
class OnboardingScaffold extends StatelessWidget {
  const OnboardingScaffold({
    required this.step,
    required this.children,
    required this.actions,
    this.title,
    this.subtitle,
    this.onBack,
    this.error,
    this.centerTitle = false,
    super.key,
  });

  final OnboardingStep step;
  final String? title;
  final String? subtitle;
  final VoidCallback? onBack;
  final List<Widget> children;
  final List<Widget> actions;

  /// Shown above the actions when the last save failed (RF-11).
  final String? error;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    final subtitle = this.subtitle;
    final error = this.error;
    final muted = context.moneyMapColors.mutedText;
    final align = centerTitle ? TextAlign.center : TextAlign.start;
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  textAlign: align,
                  style: const TextStyle(
                    fontSize: 27,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
              ),
            ),
          if (subtitle != null) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                subtitle,
                textAlign: align,
                style: TextStyle(fontSize: 14, color: muted),
              ),
            ),
          ],
          if (title != null || subtitle != null) const SizedBox(height: 18),
          ...children,
        ],
      ),
    );
    final actionBar = Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (error != null) ...[
            InlineMessage(error),
            const SizedBox(height: 12),
          ],
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            actions[i],
          ],
        ],
      ),
    );
    // With normal text the actions stay pinned at the bottom, always in
    // reach (mockups). With large text they would take the whole screen, so
    // they scroll with the content instead.
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final body = largeText
        ? LayoutBuilder(
            builder: (context, viewport) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: viewport.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [content, actionBar],
                ),
              ),
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: SingleChildScrollView(child: content)),
              actionBar,
            ],
          );
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                _Header(step: step, onBack: onBack),
                Expanded(child: body),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.step, this.onBack});

  final OnboardingStep step;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final onBack = this.onBack;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            if (onBack != null) ...[
              DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: colors.cardShadows,
                ),
                child: IconButton.filled(
                  key: const Key('onboarding_back'),
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  style: IconButton.styleFrom(
                    backgroundColor: colors.cardFill,
                    foregroundColor: scheme.onSurface,
                    fixedSize: const Size.square(44),
                    side: BorderSide(color: colors.cardBorder),
                  ),
                  icon: const Icon(Icons.chevron_left),
                  onPressed: onBack,
                ),
              ),
              const SizedBox(width: 14),
            ],
            Expanded(child: StepProgress(step: step)),
          ],
        ),
      ),
    );
  }
}

/// The segmented bar: one segment per step, filled up to the current one.
/// On the result every segment turns green (mockup 05f).
class StepProgress extends StatelessWidget {
  const StepProgress({required this.step, super.key});

  final OnboardingStep step;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    const total = OnboardingStep.progressTotal;
    final done = step == OnboardingStep.ready;
    return Semantics(
      label: AppLocalizations.of(context)
          .onboardingStep(step.progress + 1, total),
      excludeSemantics: true,
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: AnimatedContainer(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 250),
                curve: Curves.easeOut,
                height: 5,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(3),
                  color: done
                      ? colors.success
                      : i <= step.progress
                      ? scheme.primary
                      : colors.divider,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
