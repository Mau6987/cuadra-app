import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/auth/presentation/login_controller.dart';
import 'package:moneymap_app/features/auth/presentation/login_state.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/money_map_logo.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/social_button.dart';

/// Sign-in screen, which is also the entry point without a session
/// (spec 003, RF-1 to RF-7). Sign in with Apple is offered only on iOS
/// (spec 008, RF-8; see [showsAppleSignIn]).
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({this.initialEmail, super.key});

  /// Prefilled email, e.g. after `email_taken` on registration (RF-2).
  final String? initialEmail;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late final TextEditingController _emailController;
  final _passwordController = TextEditingController();
  var _obscurePassword = true;

  bool get _hasInitialEmail =>
      widget.initialEmail != null && widget.initialEmail!.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
    if (_hasInitialEmail) {
      // Providers can't be modified during build; seed the state right after.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref
              .read(loginControllerProvider.notifier)
              .startWithEmail(widget.initialEmail!);
        }
      });
    }
  }

  /// Spec 008, RF-13: offers the face or fingerprint once, then RF-1 of
  /// spec 007: the gate opens the Map or the pending step.
  Future<void> _enter() async {
    try {
      await offerBiometricUnlock(context, ref);
    } on PlatformException {
      // The keychain or the biometric service failed: the unlock is
      // optional, so the sign-in goes on without it.
    }
    if (mounted) context.go(AppRoutes.onboarding);
  }

  /// RF-14: a saved session with the unlock on opens "Hola, {nombre}" by
  /// itself, once per run of the app (RF-17 comes back here on purpose).
  void _openUnlockOnce(AsyncValue<SavedUnlock?> saved) {
    if (saved.value == null || _hasInitialEmail) return;
    if (ref.read(unlockShownProvider)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ref.read(unlockShownProvider)) return;
      ref.read(unlockShownProvider.notifier).mark();
      context.go(AppRoutes.unlock);
    });
  }

  /// BUG-001: a sign-up that was waiting for its email link goes on where
  /// it was, once per run, if the app has no session to open.
  void _resumeSignUpOnce(AsyncValue<bool> resume) {
    if (resume.value != false || _hasInitialEmail) return;
    if (ref.read(unlockShownProvider)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || ref.read(unlockShownProvider)) return;
      ref.read(unlockShownProvider.notifier).mark();
      final resumed = await ref
          .read(signUpControllerProvider.notifier)
          .resume();
      if (!resumed || !mounted) return;
      final verified =
          ref.read(signUpControllerProvider).verification?.status ==
          EmailVerificationStatus.verified;
      context.go(
        verified ? AppRoutes.registerDetails : AppRoutes.registerVerify,
      );
    });
  }

  /// BUG-053: a saved session without the unlock opens the app directly,
  /// once per run (a sign-out clears the tokens, so it does not loop).
  void _resumeOnce(AsyncValue<bool> resume) {
    if (resume.value != true || _hasInitialEmail) return;
    if (ref.read(unlockShownProvider)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || ref.read(unlockShownProvider)) return;
      ref.read(unlockShownProvider.notifier).mark();
      context.go(AppRoutes.onboarding);
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = context.moneyMapColors;
    final state = ref.watch(loginControllerProvider);
    final controller = ref.read(loginControllerProvider.notifier);
    final submitting = state.status != LoginStatus.editing;
    final savedUnlock = ref.watch(savedUnlockProvider);
    _openUnlockOnce(savedUnlock);
    final resumeSession = ref.watch(resumeSessionProvider);
    _resumeOnce(resumeSession);
    if (ref.watch(savedUnlockProvider).value == null) {
      _resumeSignUpOnce(resumeSession);
    }

    ref.listen(loginControllerProvider, (previous, next) {
      if (next.status == LoginStatus.success &&
          previous?.status != LoginStatus.success) {
        unawaited(_enter());
        return;
      }
      if (next.status == LoginStatus.profileRequired) {
        controller.profileOpened();
        unawaited(context.push(AppRoutes.registerCompleteProfile));
        return;
      }
      if (next.password.isEmpty && _passwordController.text.isNotEmpty) {
        _passwordController.clear();
      }
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      if (code == ApiException.network) {
        _showSnackBar(l10n.errorNetwork);
      } else if (code == ApiException.googleUnavailable) {
        _showSnackBar(l10n.loginErrorGoogleUnavailable);
      } else if (code == ApiException.appleUnavailable) {
        _showSnackBar(l10n.loginErrorAppleUnavailable);
      } else if (code == ApiException.appleRejected) {
        _showSnackBar(l10n.loginErrorApple);
      } else if (code == ApiException.invalidProviderToken) {
        _showSnackBar(l10n.loginErrorGoogle);
      } else if (_inlineError(l10n, code) == null) {
        _showSnackBar(l10n.errorUnknown);
      }
    });

    final inlineError = state.errorCode == null
        ? null
        : _inlineError(l10n, state.errorCode!);

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, viewport) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ConstrainedBox(
              // Fills the screen so "¿Nuevo aquí?" sits at the bottom, as in
              // the mockup, and scrolls when the text is large.
              constraints: BoxConstraints(minHeight: viewport.maxHeight),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 16),
                        Center(
                          child: MoneyMapLogo(
                            semanticLabel: l10n.loginLogoLabel,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Semantics(
                          header: true,
                          // One word: shrinks to fit instead of breaking.
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              l10n.appTitle,
                              maxLines: 1,
                              style: const TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l10n.appTagline,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: colors.mutedText,
                          ),
                        ),
                        const SizedBox(height: 28),
                        AutofillGroup(
                          child: SurfaceCard(
                            radius: 30,
                            child: _buildForm(
                              l10n,
                              theme,
                              state,
                              controller,
                              submitting: submitting,
                              inlineError: inlineError,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              const Expanded(child: Divider()),
                              ConstrainedBox(
                                // One line normally; wraps only with
                                // large text.
                                constraints: const BoxConstraints(
                                  maxWidth: 200,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Text(
                                    l10n.loginOrContinueWith,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: colors.mutedText,
                                    ),
                                  ),
                                ),
                              ),
                              const Expanded(child: Divider()),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: SocialButton(
                                key: const Key('login_google'),
                                letter: 'G',
                                label: l10n.loginGoogle,
                                semanticLabel: l10n.loginGoogleSemantics,
                                // Spec 008, RF-8 to RF-11.
                                onPressed: submitting
                                    ? null
                                    : controller.signInWithGoogle,
                              ),
                            ),
                            // App Store rule 4.8: offering Google on iOS
                            // requires Sign in with Apple; Android does not
                            // need it, so it is not shown there.
                            if (showsAppleSignIn) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: SocialButton(
                                  key: const Key('login_apple'),
                                  letter: 'A',
                                  label: l10n.loginApple,
                                  semanticLabel: l10n.loginAppleSemantics,
                                  onPressed: submitting
                                      ? null
                                      : controller.signInWithApple,
                                ),
                              ),
                            ],
                          ],
                        ),
                        // RF-18: only with a saved session and the unlock on.
                        if (savedUnlock.value case (_, final kind)?) ...[
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            key: const Key('login_biometric'),
                            icon: Icon(
                              kind == BiometricKind.face
                                  ? Icons.face_outlined
                                  : Icons.fingerprint,
                            ),
                            label: Text(l10n.loginBiometric),
                            onPressed: submitting
                                ? null
                                : () => context.go(AppRoutes.unlock),
                          ),
                        ],
                        const Spacer(),
                        const SizedBox(height: 20),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              l10n.loginNewHere,
                              style: TextStyle(
                                fontSize: 14,
                                color: colors.mutedText,
                              ),
                            ),
                            TextButton(
                              key: const Key('login_create_account'),
                              onPressed: submitting
                                  ? null
                                  : () => context.push(AppRoutes.register),
                              child: Text(l10n.loginCreateAccount),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(
    AppLocalizations l10n,
    ThemeData theme,
    LoginState state,
    LoginController controller, {
    required bool submitting,
    required String? inlineError,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LabeledField(
          label: l10n.loginEmailLabel,
          child: Semantics(
            identifier: 'login_email',
            child: TextField(
              key: const Key('login_email'),
              controller: _emailController,
              enabled: !submitting,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autocorrect: false,
              autofillHints: const [AutofillHints.email],
              onChanged: controller.setEmail,
              decoration: InputDecoration(
                hintText: l10n.loginEmailHint,
                prefixIcon: const Icon(Icons.mail_outline, size: 20),
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        LabeledField(
          label: l10n.loginPasswordLabel,
          child: Semantics(
            identifier: 'login_password',
            child: TextField(
              key: const Key('login_password'),
              controller: _passwordController,
              autofocus: _hasInitialEmail,
              enabled: !submitting,
              obscureText: _obscurePassword,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onChanged: controller.setPassword,
              onSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline, size: 20),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword
                      ? l10n.passwordShow
                      : l10n.passwordHide,
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 20,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
            ),
          ),
        ),
        if (inlineError != null) ...[
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Row(
              children: [
                Icon(
                  Icons.error_outline,
                  size: 18,
                  color: theme.colorScheme.error,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    inlineError,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            key: const Key('login_forgot_password'),
            onPressed: submitting ? null : _forgotPassword,
            child: Text(l10n.registerForgotPassword),
          ),
        ),
        const SizedBox(height: 6),
        PrimaryButton(
          buttonKey: const Key('login_submit'),
          label: l10n.loginSubmit,
          busy: submitting,
          onPressed: state.canSubmit ? _submit : null,
        ),
      ],
    );
  }

  String? _inlineError(AppLocalizations l10n, String code) => switch (code) {
    ApiException.invalidCredentials => l10n.loginErrorInvalidCredentials,
    ApiException.tooManyRequests => l10n.loginErrorRateLimited,
    _ => null,
  };

  void _submit() {
    if (!ref.read(loginControllerProvider).canSubmit) return;
    TextInput.finishAutofillContext();
    unawaited(ref.read(loginControllerProvider.notifier).submit());
  }

  /// Spec 009: with the email already typed, if there is one.
  void _forgotPassword() {
    ref
        .read(passwordResetControllerProvider.notifier)
        .start(email: _emailController.text);
    unawaited(context.push(AppRoutes.forgotPassword));
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
