import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/demo/demo_mode.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/email_chip.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/link_timing.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/status_hero.dart';

/// "Revisa tu correo" for the password reset (spec 009, RF-3 and RF-4): the
/// 6-digit code that went to the email. The digits open the password screen;
/// the API only checks them when the new password is saved. The code lives
/// 30 minutes and a new one can be asked a minute after each send.
class ResetCheckEmailScreen extends ConsumerStatefulWidget {
  const ResetCheckEmailScreen({super.key});

  @override
  ConsumerState<ResetCheckEmailScreen> createState() =>
      _ResetCheckEmailScreenState();
}

class _ResetCheckEmailScreenState extends ConsumerState<ResetCheckEmailScreen> {
  static const _toastDuration = Duration(seconds: 3);
  static const _tick = Duration(seconds: 1);

  late final _codeController = TextEditingController(
    text: ref.read(passwordResetControllerProvider).code,
  );
  Timer? _ticker;
  Timer? _toastTimer;
  String? _toast;

  @override
  void initState() {
    super.initState();
    // Redraws the countdown and the minutes left.
    _ticker = Timer.periodic(_tick, (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _codeController.dispose();
    _ticker?.cancel();
    _toastTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(passwordResetControllerProvider);
    final demo = ref.watch(demoModeProvider);
    final controller = ref.read(passwordResetControllerProvider.notifier);

    ref.listen(passwordResetControllerProvider, (previous, next) {
      if (next.codeAccepted && !(previous?.codeAccepted ?? false)) {
        context.go(AppRoutes.forgotPasswordNew);
        return;
      }
      final resent =
          previous?.action == PasswordResetAction.resending &&
          next.action == null &&
          next.errorCode == null;
      if (resent) _showToast(l10n.resetCodeResent);

      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      if (code == ApiException.invalidResetCode) {
        // The digits were refused: an empty field is quicker to retype.
        _codeController.clear();
        // Shown under the field.
        return;
      }
      final message = switch (code) {
        ApiException.tooManyRequests => l10n.loginErrorRateLimited,
        ApiException.network => l10n.errorNetwork,
        _ => l10n.errorUnknown,
      };
      _showSnackBar(message);
    });

    if (!state.codeSent) return const Scaffold();

    final now = ref.read(clockProvider)();
    final resendAt = state.resendAvailableAt;
    final resendWait = resendAt == null
        ? Duration.zero
        : resendAt.difference(now);
    final resendLabel = resendWait > Duration.zero
        ? l10n.verifyEmailResendIn(LinkTiming.formatWait(resendWait))
        : null;
    final canResend = resendLabel == null && state.action == null;
    final wrongCode = state.errorCode == ApiException.invalidResetCode;

    final scheme = Theme.of(context).colorScheme;
    final chip = EmailChip(label: state.email);

    final changeEmail = TextButton(
      key: const Key('reset_change_email'),
      onPressed: state.action == null ? _changeEmail : null,
      child: Text(l10n.verifyEmailChange),
    );

    final children = <Widget>[
      AuthTitle(
        hero: StatusHero(color: scheme.primary, icon: Icons.mail_outline),
        title: l10n.verifyEmailTitle,
        subtitle: l10n.resetExpiresIn(
          LinkTiming.minutesLeft(state.codeExpiresAt!, now),
        ),
        footer: chip,
      ),
      _codeCard(l10n, controller, wrongCode, demo),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            buttonKey: const Key('reset_verify'),
            label: l10n.resetVerifyCode,
            busy: state.action == PasswordResetAction.verifying,
            height: 56,
            onPressed: state.canVerifyCode ? controller.verifyCode : null,
          ),
          const SizedBox(height: 10),
          SecondaryButton(
            buttonKey: const Key('reset_resend'),
            label: resendLabel ?? l10n.resetResendCode,
            onPressed: canResend ? controller.resend : null,
          ),
          const SizedBox(height: 10),
          changeEmail,
        ],
      ),
    ];

    return AuthScaffold(
      header: AuthHeader(onBack: _back),
      toast: _toast,
      children: children,
    );
  }

  Widget _codeCard(
    AppLocalizations l10n,
    PasswordResetController controller,
    bool wrongCode,
    bool demo,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return SurfaceCard(
      child: LabeledField(
        label: l10n.resetCodeLabel,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              identifier: 'reset_code',
              child: TextField(
                key: const Key('reset_code'),
                controller: _codeController,
                autofocus: true,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(
                    PasswordResetState.codeLength,
                  ),
                ],
                onChanged: controller.setCode,
                onSubmitted: (_) => controller.verifyCode(),
                decoration: InputDecoration(
                  hintText: l10n.resetCodeHint,
                  error: wrongCode ? const SizedBox.shrink() : null,
                ),
              ),
            ),
            if (wrongCode) ...[
              const SizedBox(height: 8),
              InlineMessage(l10n.resetCodeInvalid),
            ],
            if (demo) ...[
              const SizedBox(height: 10),
              Text(
                l10n.resetDemoCode,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _back() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.forgotPassword);
    }
  }

  void _changeEmail() {
    ref.read(passwordResetControllerProvider.notifier).changeEmail();
    context.go(AppRoutes.forgotPassword);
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
