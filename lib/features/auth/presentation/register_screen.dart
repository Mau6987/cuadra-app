import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/status_hero.dart';

/// "Crear cuenta": the email that gets the verification link (mockups 02,
/// 02b "Correo no válido" and 02c "Correo ya registrado"; spec 001, RF-2).
class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  late final _emailController = TextEditingController(
    text: ref.read(signUpControllerProvider).email,
  );
  final _emailFocus = FocusNode();

  /// The field was left or submitted once: only then "falta algo" shows.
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
    final state = ref.watch(signUpControllerProvider);
    final controller = ref.read(signUpControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;

    ref.listen(signUpControllerProvider, (previous, next) {
      final sent =
          previous?.action == SignUpAction.sending &&
          next.action == null &&
          next.errorCode == null &&
          next.verification != null;
      if (sent) {
        unawaited(context.push(AppRoutes.registerVerify));
        return;
      }
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      final message = switch (code) {
        ApiException.emailTaken => null,
        ApiException.network => l10n.errorNetwork,
        ApiException.tooManyRequests => l10n.loginErrorRateLimited,
        ApiException.notFound => l10n.verifyEmailRestart,
        _ => l10n.errorUnknown,
      };
      if (message != null) _showSnackBar(message);
    });

    final taken = state.errorCode == ApiException.emailTaken;
    final invalid =
        _touched && state.email.trim().isNotEmpty && !state.isEmailValid;
    final sending = state.action == SignUpAction.sending;

    return AuthScaffold(
      header: AuthHeader(title: l10n.registerTitle, onBack: _goBack),
      children: [
        AuthTitle(
          hero: StatusHero(color: scheme.primary, icon: Icons.mail_outline),
          title: l10n.registerEmailTitle,
          subtitle: l10n.registerEmailSubtitle,
        ),
        SurfaceCard(
          child: LabeledField(
            label: l10n.registerEmailLabel,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  identifier: 'register_email',
                  child: TextField(
                    key: const Key('register_email'),
                    controller: _emailController,
                    focusNode: _emailFocus,
                    enabled: !sending,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.send,
                    autocorrect: false,
                    autofillHints: const [AutofillHints.email],
                    onChanged: controller.setEmail,
                    onSubmitted: (_) => _send(),
                    decoration: InputDecoration(
                      hintText: l10n.registerEmailHint,
                      prefixIcon: const Icon(Icons.mail_outline, size: 20),
                      // The message goes under, with the mockup's icon.
                      error: invalid || taken ? const SizedBox.shrink() : null,
                    ),
                  ),
                ),
                if (invalid || taken) ...[
                  const SizedBox(height: 8),
                  InlineMessage(
                    taken ? l10n.registerEmailTaken : l10n.registerEmailInvalid,
                  ),
                ],
              ],
            ),
          ),
        ),
        if (taken) const _AccountExistsCard(),
        _Actions(
          taken: taken,
          sending: sending,
          canSend: state.canSendLink,
          onSend: _send,
          onSignIn: () => context.go(
            Uri(
              path: AppRoutes.login,
              queryParameters: taken ? {'email': state.email.trim()} : null,
            ).toString(),
          ),
          onForgotPassword: () {
            ref
                .read(passwordResetControllerProvider.notifier)
                .start(email: state.email);
            unawaited(context.push(AppRoutes.forgotPassword));
          },
        ),
      ],
    );
  }

  void _send() {
    setState(() => _touched = true);
    unawaited(ref.read(signUpControllerProvider.notifier).sendLink());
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

/// Mockup 02c's card, without the owner's name: anyone can type an email,
/// so the app does not say whose account it is.
class _AccountExistsCard extends StatelessWidget {
  const _AccountExistsCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    return SurfaceCard(
      radius: 22,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: scheme.primary.withValues(alpha: 0.12),
            ),
            child: Icon(Icons.person_outline, size: 20, color: scheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.registerEmailTakenTitle,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.registerEmailTakenBody,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({
    required this.taken,
    required this.sending,
    required this.canSend,
    required this.onSend,
    required this.onSignIn,
    required this.onForgotPassword,
  });

  final bool taken;
  final bool sending;
  final bool canSend;
  final VoidCallback onSend;
  final VoidCallback onSignIn;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (taken) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PrimaryButton(
            buttonKey: const Key('register_sign_in'),
            label: l10n.registerSignIn,
            height: 56,
            onPressed: onSignIn,
          ),
          const SizedBox(height: 4),
          TextButton(
            onPressed: onForgotPassword,
            child: Text(l10n.registerForgotPassword),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PrimaryButton(
          buttonKey: const Key('register_send_link'),
          label: l10n.registerSendLink,
          busy: sending,
          height: 56,
          onPressed: canSend ? onSend : null,
        ),
        const SizedBox(height: 6),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              l10n.registerHaveAccount,
              style: TextStyle(
                fontSize: 14,
                color: context.moneyMapColors.mutedText,
              ),
            ),
            TextButton(
              onPressed: sending ? null : onSignIn,
              child: Text(l10n.registerSignIn),
            ),
          ],
        ),
      ],
    );
  }
}
