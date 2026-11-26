import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/email_chip.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/link_timing.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/status_hero.dart';

/// "Revisa tu correo" and its states (mockups 03 to 03e; spec 001, RF-2b to
/// RF-2e). The link opens in the browser, so the app asks the API with
/// "Ya verifiqué · Continuar", and also by itself when it comes back to the
/// foreground.
class VerifyEmailScreen extends ConsumerStatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  ConsumerState<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends ConsumerState<VerifyEmailScreen> {
  static const _toastDuration = Duration(seconds: 3);
  static const _tick = Duration(seconds: 1);

  late final AppLifecycleListener _lifecycle;
  Timer? _ticker;
  Timer? _toastTimer;
  String? _toast;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _checkSilently);
    // Redraws the countdown and the minutes left.
    _ticker = Timer.periodic(_tick, (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _ticker?.cancel();
    _toastTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(signUpControllerProvider);
    final controller = ref.read(signUpControllerProvider.notifier);

    ref.listen(signUpControllerProvider, (previous, next) {
      final resent =
          previous?.action == SignUpAction.resending &&
          next.action == null &&
          next.errorCode == null;
      if (resent) _showToast(l10n.verifyEmailResent);

      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      final message = switch (code) {
        // The countdown on the button already says when.
        ApiException.tooManyRequests => null,
        ApiException.network => l10n.errorNetwork,
        ApiException.notFound => l10n.verifyEmailRestart,
        _ => l10n.errorUnknown,
      };
      if (message != null) _showSnackBar(message);
      if (code == ApiException.notFound) context.go(AppRoutes.register);
    });

    final verification = state.verification;
    if (verification == null) return const Scaffold();

    final now = ref.read(clockProvider)();
    final resendAt = state.resendAvailableAt;
    final resendWait = resendAt == null
        ? Duration.zero
        : resendAt.difference(now);
    final resendLabel = resendWait > Duration.zero
        ? l10n.verifyEmailResendIn(LinkTiming.formatWait(resendWait))
        : null;
    final canResend = resendLabel == null && state.action == null;

    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final chip = EmailChip(label: verification.email);

    final changeEmail = TextButton(
      key: const Key('verify_change_email'),
      onPressed: state.action == null ? _changeEmail : null,
      child: Text(l10n.verifyEmailChange),
    );

    return switch (state.view) {
      VerifyEmailView.waiting => AuthScaffold(
        header: AuthHeader(onBack: _back),
        toast: _toast,
        children: [
          AuthTitle(
            hero: StatusHero(color: scheme.primary, icon: Icons.mail_outline),
            title: l10n.verifyEmailTitle,
            subtitle: state.resent
                ? l10n.verifyEmailTapLink
                : l10n.verifyEmailExpiresIn(
                    LinkTiming.minutesLeft(verification.expiresAt, now),
                  ),
            footer: chip,
          ),
          _Actions(
            children: [
              PrimaryButton(
                buttonKey: const Key('verify_continue'),
                label: l10n.verifyEmailContinue,
                busy: state.action == SignUpAction.checking,
                height: 56,
                onPressed: state.action == null ? controller.check : null,
              ),
              SecondaryButton(
                buttonKey: const Key('verify_resend'),
                label: resendLabel ?? l10n.verifyEmailResend,
                onPressed: canResend ? controller.resend : null,
              ),
              changeEmail,
            ],
          ),
        ],
      ),
      VerifyEmailView.notSeen => AuthScaffold(
        header: AuthHeader(onBack: controller.backToWaiting),
        toast: _toast,
        children: [
          AuthTitle(
            hero: StatusHero(
              color: colors.warning,
              icon: Icons.mail_outline,
              ringOpacity: 0.14,
            ),
            title: l10n.verifyEmailNotSeenTitle,
            subtitle: l10n.verifyEmailNotSeenBody,
            footer: chip,
          ),
          _Actions(
            children: [
              PrimaryButton(
                buttonKey: const Key('verify_resend'),
                label: resendLabel ?? l10n.verifyEmailResend,
                busy: state.action == SignUpAction.resending,
                height: 56,
                onPressed: canResend ? controller.resend : null,
              ),
              changeEmail,
            ],
          ),
        ],
      ),
      VerifyEmailView.expired => AuthScaffold(
        toast: _toast,
        children: [
          AuthTitle(
            hero: StatusHero(color: colors.danger, icon: Icons.schedule),
            title: l10n.verifyEmailExpiredTitle,
            subtitle: l10n.verifyEmailExpiredBody,
            footer: chip,
          ),
          _Actions(
            children: [
              PrimaryButton(
                buttonKey: const Key('verify_send_new'),
                label: resendLabel ?? l10n.verifyEmailSendNew,
                busy: state.action == SignUpAction.resending,
                height: 56,
                onPressed: canResend ? controller.resend : null,
              ),
              changeEmail,
            ],
          ),
        ],
      ),
      VerifyEmailView.verified => AuthScaffold(
        children: [
          AuthTitle(
            hero: StatusHero(
              color: colors.success,
              icon: Icons.check,
              ringOpacity: 0.12,
            ),
            title: l10n.verifyEmailVerifiedTitle,
            subtitle: l10n.verifyEmailVerifiedBody,
            footer: chip,
          ),
          _Actions(
            children: [
              PrimaryButton(
                buttonKey: const Key('verify_verified_continue'),
                label: l10n.verifyEmailVerifiedContinue,
                height: 56,
                onPressed: () => context.push(AppRoutes.registerDetails),
              ),
            ],
          ),
        ],
      ),
    };
  }

  void _checkSilently() {
    final view = ref.read(signUpControllerProvider).view;
    if (view == VerifyEmailView.waiting || view == VerifyEmailView.notSeen) {
      unawaited(
        ref.read(signUpControllerProvider.notifier).check(silent: true),
      );
    }
  }

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.register);
    }
  }

  void _changeEmail() {
    ref.read(signUpControllerProvider.notifier).changeEmail();
    context.go(AppRoutes.register);
  }

  void _showToast(String message) {
    _toastTimer?.cancel();
    setState(() => _toast = message);
    _toastTimer = Timer(_toastDuration, () {
      if (mounted) setState(() => _toast = null);
    });
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

/// The buttons under the title, 10 px apart.
class _Actions extends StatelessWidget {
  const _Actions({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          children[i],
        ],
      ],
    );
  }
}
