import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/email_chip.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/password_strength_bar.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/password_visibility_toggle.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/status_hero.dart';

/// "Crea tu nueva contraseña" and "Contraseña actualizada" (spec 009, RF-6
/// and RF-7): the same password rules and strength bar as "Tus datos".
class NewPasswordScreen extends ConsumerStatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  ConsumerState<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends ConsumerState<NewPasswordScreen> {
  final _passwordFocus = FocusNode();

  /// The password field was left once: only then "too short" shows.
  var _touched = false;
  var _obscurePassword = true;
  var _obscureConfirmation = true;

  @override
  void initState() {
    super.initState();
    _passwordFocus.addListener(() {
      if (!_passwordFocus.hasFocus && !_touched) {
        setState(() => _touched = true);
      }
    });
  }

  @override
  void dispose() {
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(passwordResetControllerProvider);

    ref.listen(passwordResetControllerProvider, (previous, next) {
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      if (code == ApiException.invalidResetCode) {
        // The API refuses the digits together with the password (RF-3):
        // back to the empty field, which says so under itself.
        context.go(AppRoutes.forgotPasswordCheck);
        return;
      }
      _showSnackBar(switch (code) {
        ApiException.network => l10n.errorNetwork,
        ApiException.tooManyRequests => l10n.loginErrorRateLimited,
        _ => l10n.errorUnknown,
      });
    });

    return state.done ? _buildDone(l10n, state) : _buildForm(l10n, state);
  }

  Widget _buildForm(AppLocalizations l10n, PasswordResetState state) {
    final controller = ref.read(passwordResetControllerProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    final saving = state.action == PasswordResetAction.saving;
    final short =
        _touched && state.password.isNotEmpty && !state.isPasswordValid;
    final mismatch =
        state.passwordConfirmation.isNotEmpty && !state.passwordsMatch;

    return AuthScaffold(
      header: AuthHeader(onBack: () => context.go(AppRoutes.login)),
      children: [
        AuthTitle(
          hero: StatusHero(color: scheme.primary, icon: Icons.lock_outline),
          title: l10n.resetNewTitle,
          // The subtitle already says the other sessions close (RF-10).
          subtitle: l10n.resetNewSubtitle,
          footer: EmailChip(label: state.email),
        ),
        AutofillGroup(
          child: SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                LabeledField(
                  label: l10n.resetNewPasswordLabel,
                  child: Semantics(
                    identifier: 'reset_password',
                    child: TextField(
                      key: const Key('reset_password'),
                      focusNode: _passwordFocus,
                      enabled: !saving,
                      autofocus: true,
                      obscureText: _obscurePassword,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newPassword],
                      onChanged: controller.setPassword,
                      decoration: InputDecoration(
                        errorText: short
                            ? l10n.registerErrorPasswordShort(
                                RegisterValidation.minPasswordLength,
                              )
                            : null,
                        suffixIcon: PasswordVisibilityToggle(
                          obscured: _obscurePassword,
                          onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                PasswordStrengthBar(strength: state.passwordStrength),
                const SizedBox(height: 14),
                LabeledField(
                  label: l10n.registerPasswordConfirmLabel,
                  child: Semantics(
                    identifier: 'reset_password_confirmation',
                    child: TextField(
                      key: const Key('reset_password_confirmation'),
                      enabled: !saving,
                      obscureText: _obscureConfirmation,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      onChanged: controller.setPasswordConfirmation,
                      onSubmitted: (_) => controller.save(),
                      decoration: InputDecoration(
                        error: mismatch ? const SizedBox.shrink() : null,
                        suffixIcon: PasswordVisibilityToggle(
                          obscured: _obscureConfirmation,
                          onPressed: () => setState(
                            () => _obscureConfirmation = !_obscureConfirmation,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (state.passwordConfirmation.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  InlineMessage(
                    state.passwordsMatch
                        ? l10n.registerPasswordsMatch
                        : l10n.registerPasswordsDontMatch,
                    success: state.passwordsMatch,
                  ),
                ],
              ],
            ),
          ),
        ),
        PrimaryButton(
          buttonKey: const Key('reset_save'),
          label: l10n.resetSave,
          busy: saving,
          height: 56,
          onPressed: state.canSave ? controller.save : null,
        ),
      ],
    );
  }

  Widget _buildDone(AppLocalizations l10n, PasswordResetState state) {
    final colors = context.moneyMapColors;
    return AuthScaffold(
      children: [
        AuthTitle(
          hero: StatusHero(
            color: colors.success,
            icon: Icons.check,
            ringOpacity: 0.12,
          ),
          title: l10n.resetDoneTitle,
          subtitle: l10n.resetDoneBody,
          footer: EmailChip(label: state.email),
        ),
        PrimaryButton(
          buttonKey: const Key('reset_sign_in'),
          label: l10n.resetSignIn,
          height: 56,
          // The login opens with the email written (spec 008, RF-2).
          onPressed: () => context.go(
            Uri(
              path: AppRoutes.login,
              queryParameters: {'email': state.email},
            ).toString(),
          ),
        ),
      ],
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
