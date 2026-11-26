import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';
import 'package:moneymap_app/features/auth/presentation/register_controller.dart';
import 'package:moneymap_app/features/auth/presentation/register_state.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/email_chip.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/password_strength_bar.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/password_visibility_toggle.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/terms_checkbox.dart';

enum _Field { firstName, lastName, password }

/// "Tus datos" (mockup 04; spec 001, RF-2f to RF-6). The mockup has a single
/// "Nombre": the last name is here because the API asks for it.
class RegisterDetailsScreen extends ConsumerStatefulWidget {
  const RegisterDetailsScreen({super.key});

  @override
  ConsumerState<RegisterDetailsScreen> createState() =>
      _RegisterDetailsScreenState();
}

class _RegisterDetailsScreenState extends ConsumerState<RegisterDetailsScreen> {
  final Map<_Field, FocusNode> _focusNodes = {
    for (final field in _Field.values) field: FocusNode(),
  };

  /// Fields the user has left at least once; only those show "required".
  final _touched = <_Field>{};
  var _obscurePassword = true;
  var _obscureConfirmation = true;

  @override
  void initState() {
    super.initState();
    for (final entry in _focusNodes.entries) {
      entry.value.addListener(() {
        if (!entry.value.hasFocus && !_touched.contains(entry.key)) {
          setState(() => _touched.add(entry.key));
        }
      });
    }
  }

  @override
  void dispose() {
    for (final node in _focusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(registerControllerProvider);
    final controller = ref.read(registerControllerProvider.notifier);
    final email = ref.watch(signUpControllerProvider).verification?.email;

    ref.listen(registerControllerProvider, (previous, next) {
      if (next.status == RegisterStatus.success &&
          previous?.status != RegisterStatus.success) {
        context.go(AppRoutes.onboarding);
        return;
      }
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      _onError(l10n, code);
    });

    final submitting = state.status != RegisterStatus.editing;

    return AuthScaffold(
      header: AuthHeader(title: l10n.detailsTitle, onBack: _goBack),
      children: [
        if (email != null)
          Center(
            child: EmailChip(
              label: l10n.detailsEmailVerified(email),
              verified: true,
            ),
          ),
        AutofillGroup(
          child: SurfaceCard(
            child: _buildForm(l10n, state, controller, submitting),
          ),
        ),
        PrimaryButton(
          buttonKey: const Key('register_submit'),
          label: l10n.registerSubmit,
          busy: submitting,
          height: 56,
          onPressed: state.canSubmit ? _submit : null,
        ),
      ],
    );
  }

  Widget _buildForm(
    AppLocalizations l10n,
    RegisterState state,
    RegisterController controller,
    bool submitting,
  ) {
    final mismatch =
        state.passwordConfirmation.isNotEmpty && !state.passwordsMatch;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LabeledField(
          label: l10n.registerFirstNameLabel,
          child: TextField(
            key: const Key('register_first_name'),
            focusNode: _focusNodes[_Field.firstName],
            enabled: !submitting,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.givenName],
            onChanged: controller.setFirstName,
            decoration: InputDecoration(
              hintText: l10n.registerFirstNameHint,
              errorText: _requiredError(
                l10n,
                _Field.firstName,
                isValid: state.isFirstNameValid,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        LabeledField(
          label: l10n.registerLastNameLabel,
          child: TextField(
            key: const Key('register_last_name'),
            focusNode: _focusNodes[_Field.lastName],
            enabled: !submitting,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.familyName],
            onChanged: controller.setLastName,
            decoration: InputDecoration(
              hintText: l10n.registerLastNameHint,
              errorText: _requiredError(
                l10n,
                _Field.lastName,
                isValid: state.isLastNameValid,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        LabeledField(
          label: l10n.registerPasswordLabel,
          child: TextField(
            key: const Key('register_password'),
            focusNode: _focusNodes[_Field.password],
            enabled: !submitting,
            obscureText: _obscurePassword,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            onChanged: controller.setPassword,
            decoration: InputDecoration(
              errorText: _passwordError(l10n, state),
              suffixIcon: PasswordVisibilityToggle(
                obscured: _obscurePassword,
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        PasswordStrengthBar(strength: state.passwordStrength),
        const SizedBox(height: 14),
        LabeledField(
          label: l10n.registerPasswordConfirmLabel,
          child: TextField(
            key: const Key('register_password_confirmation'),
            enabled: !submitting,
            obscureText: _obscureConfirmation,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            onChanged: controller.setPasswordConfirmation,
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
        if (state.passwordConfirmation.isNotEmpty) ...[
          const SizedBox(height: 8),
          InlineMessage(
            state.passwordsMatch
                ? l10n.registerPasswordsMatch
                : l10n.registerPasswordsDontMatch,
            success: state.passwordsMatch,
          ),
        ],
        const SizedBox(height: 4),
        TermsCheckbox(
          value: state.acceptedTerms,
          onChanged: submitting
              ? null
              : (value) => controller.setAcceptedTerms(accepted: value),
          // Legal URLs are pending (see spec 001 open questions).
          onOpenTerms: () => _showSnackBar(l10n.commonComingSoon),
          onOpenPrivacy: () => _showSnackBar(l10n.commonComingSoon),
        ),
      ],
    );
  }

  String? _requiredError(
    AppLocalizations l10n,
    _Field field, {
    required bool isValid,
  }) =>
      _touched.contains(field) && !isValid ? l10n.registerErrorRequired : null;

  String? _passwordError(AppLocalizations l10n, RegisterState state) {
    if (!_touched.contains(_Field.password) || state.isPasswordValid) {
      return null;
    }
    return state.password.isEmpty
        ? l10n.registerErrorRequired
        : l10n.registerErrorPasswordShort(RegisterValidation.minPasswordLength);
  }

  void _submit() {
    TextInput.finishAutofillContext();
    unawaited(ref.read(registerControllerProvider.notifier).submit());
  }

  void _onError(AppLocalizations l10n, String code) {
    switch (code) {
      case ApiException.verificationExpired:
        _showSnackBar(l10n.registerErrorVerificationExpired);
        context.go(AppRoutes.registerVerify);
      case ApiException.emailNotVerified:
        _showSnackBar(l10n.registerErrorEmailNotVerified);
        context.go(AppRoutes.registerVerify);
      case ApiException.notFound:
        _showSnackBar(l10n.verifyEmailRestart);
        context.go(AppRoutes.register);
      case ApiException.emailTaken:
        final email = ref.read(signUpControllerProvider).email.trim();
        context.go(
          Uri(
            path: AppRoutes.login,
            queryParameters: {'email': email},
          ).toString(),
        );
      default:
        _showSnackBar(switch (code) {
          ApiException.termsOutdated => l10n.registerErrorTermsOutdated,
          ApiException.tooManyRequests => l10n.loginErrorRateLimited,
          ApiException.network => l10n.errorNetwork,
          _ => l10n.errorUnknown,
        });
    }
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.registerVerify);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}
