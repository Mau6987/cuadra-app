import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/status_hero.dart';

/// "¿Olvidaste tu contraseña?" (spec 009, RF-1 and RF-2): the email the code
/// goes to. It never says whether the email has an account.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  late final _emailController = TextEditingController(
    text: ref.read(passwordResetControllerProvider).email,
  );
  final _emailFocus = FocusNode();

  /// The field was left or submitted once: only then the format error shows.
  var _touched = false;

  @override
  void initState() {
    super.initState();
    _emailFocus.addListener(() {
      if (!_emailFocus.hasFocus && !_touched) setState(() => _touched = true);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(passwordResetControllerProvider);
    final controller = ref.read(passwordResetControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;

    ref.listen(passwordResetControllerProvider, (previous, next) {
      final sent =
          previous?.action == PasswordResetAction.sending &&
          next.action == null &&
          next.errorCode == null &&
          next.codeSent;
      if (sent) {
        unawaited(context.push(AppRoutes.forgotPasswordCheck));
        return;
      }
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      _showSnackBar(switch (code) {
        ApiException.network => l10n.errorNetwork,
        ApiException.tooManyRequests => l10n.loginErrorRateLimited,
        _ => l10n.errorUnknown,
      });
    });

    final invalid =
        _touched && state.email.trim().isNotEmpty && !state.isEmailValid;
    final sending = state.action == PasswordResetAction.sending;

    return AuthScaffold(
      header: AuthHeader(onBack: _goBack),
      children: [
        AuthTitle(
          hero: StatusHero(color: scheme.primary, icon: Icons.lock_reset),
          title: l10n.resetEmailTitle,
          subtitle: l10n.resetEmailSubtitle,
        ),
        SurfaceCard(
          child: LabeledField(
            label: l10n.registerEmailLabel,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  identifier: 'reset_email',
                  child: TextField(
                    key: const Key('reset_email'),
                    controller: _emailController,
                    focusNode: _emailFocus,
                    enabled: !sending,
                    autofocus: state.email.isEmpty,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.send,
                    autocorrect: false,
                    autofillHints: const [AutofillHints.email],
                    onChanged: controller.setEmail,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: l10n.registerEmailHint,
                      prefixIcon: const Icon(Icons.mail_outline, size: 20),
                      error: invalid ? const SizedBox.shrink() : null,
                    ),
                  ),
                ),
                if (invalid) ...[
                  const SizedBox(height: 8),
                  InlineMessage(l10n.registerEmailInvalid),
                ],
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PrimaryButton(
              buttonKey: const Key('reset_send_code'),
              label: l10n.resetSendCode,
              busy: sending,
              height: 56,
              onPressed: state.canSendCode ? _send : null,
            ),
            const SizedBox(height: 4),
            TextButton(
              key: const Key('reset_back_to_login'),
              onPressed: sending ? null : _goBack,
              child: Text(l10n.resetBackToLogin),
            ),
          ],
        ),
      ],
    );
  }

  void _send() {
    setState(() => _touched = true);
    unawaited(ref.read(passwordResetControllerProvider.notifier).sendCode());
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.login);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
