import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';

/// A rounded square with initials or an icon, tinted by [color].
class OnboardingTile extends StatelessWidget {
  const OnboardingTile({
    required this.color,
    this.text,
    this.icon,
    this.size = 40,
    super.key,
  });

  final Color color;
  final String? text;
  final IconData? icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final foreground = dark ? Color.lerp(color, Colors.white, 0.35)! : color;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color.withValues(alpha: dark ? 0.24 : 0.14),
          borderRadius: BorderRadius.circular(size * 0.32),
        ),
        child: icon != null
            ? Icon(icon, size: size * 0.5, color: foreground)
            : Text(
                text ?? '',
                maxLines: 1,
                style: TextStyle(
                  fontSize: size * 0.3,
                  fontWeight: FontWeight.w800,
                  color: foreground,
                ),
              ),
      ),
    );
  }
}

/// Up to three letters for a bank's tile: "BNB", "Banco Unión" → "BU".
String bankInitials(String name) {
  final words = name.split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  if (words.isEmpty) return '';
  if (words.length == 1) {
    final word = words.first;
    return word.substring(0, word.length < 3 ? word.length : 3).toUpperCase();
  }
  return words.take(3).map((w) => w[0]).join().toUpperCase();
}

/// `422 onboarding_incomplete`: a step the API needs is missing. Asks the
/// status again and opens the first missing step (the steps sit on top of
/// the gate, so going back to it would not ask again).
Future<void> resumeAtMissingStep(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  final router = GoRouter.of(context);
  final OnboardingStep? step;
  try {
    step = await ref.read(onboardingControllerProvider.notifier).start();
  } on ApiException {
    return;
  }
  messenger.showSnackBar(
    SnackBar(content: Text(l10n.onboardingErrorIncomplete)),
  );
  router.go(step == null ? AppRoutes.home : AppRoutes.onboardingStep(step));
}

/// The error text for an API `code` of an onboarding step.
String onboardingErrorText(AppLocalizations l10n, String code) =>
    switch (code) {
      ApiException.network => l10n.errorNetwork,
      ApiException.planLimit => l10n.onboardingErrorPlanLimit,
      ApiException.currencyUnavailable => l10n.onboardingErrorCurrency,
      ApiException.invalidAmount => l10n.onboardingErrorAmount,
      ApiException.validationError => l10n.onboardingErrorValidation,
      ApiException.onboardingIncomplete => l10n.onboardingErrorIncomplete,
      ApiException.notFound => l10n.onboardingErrorCategory,
      _ => l10n.errorUnknown,
    };

/// The text for an [AmountError], or null when there is none.
String? amountErrorText(AppLocalizations l10n, AmountError? error) =>
    switch (error) {
      null => null,
      AmountError.invalid => l10n.onboardingAmountInvalid,
      AmountError.tooLarge => l10n.onboardingAmountTooLarge,
      AmountError.zero => l10n.onboardingAmountZero,
    };

/// The text for a [NameError]; [required] says what is missing.
String? nameErrorText(
  AppLocalizations l10n,
  NameError? error, {
  required String required,
}) => switch (error) {
  null => null,
  NameError.required => required,
  NameError.tooLong => l10n.onboardingNameTooLong,
  NameError.noText => l10n.nameNeedsText,
};

/// A tile the user picks (a currency, a bank, an income type): its fill and
/// edge fade in 180 ms instead of jumping, the tap gives a light haptic tick
/// and the ripple stays inside the rounded shape.
class SelectableSurface extends StatelessWidget {
  const SelectableSurface({
    required this.selected,
    required this.color,
    required this.selectedColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.onTap,
    required this.child,
    this.radius = 22,
    this.borderWidth = 1,
    this.selectedBorderWidth = 1.5,
    this.inkKey,
    super.key,
  });

  final bool selected;
  final Color color;
  final Color selectedColor;
  final Color borderColor;
  final Color selectedBorderColor;
  final VoidCallback? onTap;
  final Widget child;
  final double radius;
  final double borderWidth;
  final double selectedBorderWidth;

  /// Key for the tappable area, so tests and Maestro can find it.
  final Key? inkKey;

  static const duration = Duration(milliseconds: 180);

  @override
  Widget build(BuildContext context) {
    final onTap = this.onTap;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final shape = BorderRadius.circular(radius);
    return AnimatedContainer(
      duration: reduceMotion ? Duration.zero : duration,
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: selected ? selectedColor : color,
        borderRadius: shape,
        border: Border.all(
          color: selected ? selectedBorderColor : borderColor,
          width: selected ? selectedBorderWidth : borderWidth,
        ),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          key: inkKey,
          borderRadius: shape,
          onTap: onTap == null
              ? null
              : () {
                  unawaited(HapticFeedback.selectionClick());
                  onTap();
                },
          child: child,
        ),
      ),
    );
  }
}
