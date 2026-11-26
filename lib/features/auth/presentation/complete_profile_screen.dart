import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_controller.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_state.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/auth_scaffold.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/email_chip.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/terms_checkbox.dart';

/// "Completa tu perfil" (spec 001, RF-7 and RF-8): a new person who came
/// with Google or Apple confirms the name it gave and accepts the terms.
/// The provider already verified the email, so there is no link.
class CompleteProfileScreen extends ConsumerStatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  ConsumerState<CompleteProfileScreen> createState() =>
      _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends ConsumerState<CompleteProfileScreen> {
  late final CompleteProfileState _initial = ref.read(
    completeProfileControllerProvider,
  );
  late final _firstName = TextEditingController(text: _initial.firstName);
  late final _lastName = TextEditingController(text: _initial.lastName);
  late final _email = TextEditingController(text: _initial.email);

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(completeProfileControllerProvider);
    final controller = ref.read(completeProfileControllerProvider.notifier);
    final submitting = state.status != CompleteProfileStatus.editing;
    final email = state.registration?.email;
    final providerName = state.registration?.provider == OAuthProvider.apple
        ? l10n.loginApple
        : l10n.loginGoogle;

    ref.listen(completeProfileControllerProvider, (previous, next) {
      if (next.status == CompleteProfileStatus.success &&
          previous?.status != CompleteProfileStatus.success) {
        controller.reset();
        context.go(AppRoutes.onboarding);
        return;
      }
      final code = next.errorCode;
      if (code == null || code == previous?.errorCode) return;
      _showSnackBar(switch (code) {
        ApiException.network => l10n.errorNetwork,
        ApiException.invalidRegistrationToken => l10n.profileErrorExpired(
          providerName,
        ),
        ApiException.termsOutdated => l10n.registerErrorTermsOutdated,
        ApiException.emailTaken => l10n.registerEmailTaken,
        ApiException.emailRequired => l10n.profileErrorEmailRequired,
        _ => l10n.errorUnknown,
      });
      // The 15 minutes passed: Google or Apple has to be done again.
      if (code == ApiException.invalidRegistrationToken) _goBack();
    });

    return AuthScaffold(
      header: AuthHeader(title: l10n.profileTitle, onBack: _goBack),
      children: [
        if (email != null)
          Center(
            child: EmailChip(
              label: l10n.profileEmailFrom(email, providerName),
              verified: true,
            ),
          ),
        AutofillGroup(
          child: SurfaceCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (state.asksEmail) ...[
                  LabeledField(
                    label: l10n.registerEmailLabel,
                    child: TextField(
                      key: const Key('profile_email'),
                      controller: _email,
                      enabled: !submitting,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      autofillHints: const [AutofillHints.email],
                      onChanged: controller.setEmail,
                      decoration: InputDecoration(
                        hintText: l10n.registerEmailHint,
                        errorText:
                            state.email.trim().isNotEmpty && !state.isEmailValid
                            ? l10n.registerEmailInvalid
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                LabeledField(
                  label: l10n.registerFirstNameLabel,
                  child: TextField(
                    key: const Key('profile_first_name'),
                    controller: _firstName,
                    enabled: !submitting,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.givenName],
                    onChanged: controller.setFirstName,
                    decoration: InputDecoration(
                      hintText: l10n.registerFirstNameHint,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                LabeledField(
                  label: l10n.registerLastNameLabel,
                  child: TextField(
                    key: const Key('profile_last_name'),
                    controller: _lastName,
                    enabled: !submitting,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.familyName],
                    onChanged: controller.setLastName,
                    decoration: InputDecoration(
                      hintText: l10n.registerLastNameHint,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                TermsCheckbox(
                  value: state.acceptedTerms,
                  onChanged: submitting
                      ? null
                      : (accepted) =>
                            controller.setAcceptedTerms(accepted: accepted),
                  onOpenTerms: () => _showSnackBar(l10n.commonComingSoon),
                  onOpenPrivacy: () => _showSnackBar(l10n.commonComingSoon),
                ),
              ],
            ),
          ),
        ),
        PrimaryButton(
          buttonKey: const Key('profile_submit'),
          label: l10n.registerSubmit,
          busy: submitting,
          height: 56,
          onPressed: state.canSubmit ? controller.submit : null,
        ),
      ],
    );
  }

  void _goBack() {
    ref.read(completeProfileControllerProvider.notifier).reset();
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
