import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/session_manager.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_validation.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_state.dart';

/// "Completa tu perfil" after Google (spec 001, RF-7 and RF-8). Not
/// auto-disposed: the login fills it before the screen opens.
class CompleteProfileController extends Notifier<CompleteProfileState> {
  @override
  CompleteProfileState build() => const CompleteProfileState();

  /// What Google gave, already written and editable (RF-7).
  void start(OAuthRegistrationRequired registration) =>
      state = CompleteProfileState(
        registration: registration,
        firstName: registration.firstName ?? '',
        lastName: registration.lastName ?? '',
        email: registration.email ?? '',
      );

  void setFirstName(String value) =>
      state = state.copyWith(firstName: value, errorCode: null);

  void setLastName(String value) =>
      state = state.copyWith(lastName: value, errorCode: null);

  void setEmail(String value) =>
      state = state.copyWith(email: value, errorCode: null);

  void setAcceptedTerms({required bool accepted}) =>
      state = state.copyWith(acceptedTerms: accepted, errorCode: null);

  /// "Crear cuenta". Ignored while invalid or already submitting.
  Future<void> submit() async {
    final registration = state.registration;
    if (registration == null || !state.canSubmit) return;
    state = state.copyWith(
      status: CompleteProfileStatus.submitting,
      errorCode: null,
    );
    try {
      final session = await ref
          .read(authRepositoryProvider)
          .completeOAuth(
            OAuthCompletion(
              registrationToken: registration.registrationToken,
              firstName: RegisterValidation.cleanName(state.firstName),
              lastName: RegisterValidation.cleanName(state.lastName),
              email: state.asksEmail ? state.email.trim() : null,
            ),
          );
      await ref.read(sessionManagerProvider).start(session);
      if (!ref.mounted) return;
      state = state.copyWith(status: CompleteProfileStatus.success);
    } on ApiException catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: CompleteProfileStatus.editing,
        errorCode: error.code,
      );
    } on Exception {
      if (!ref.mounted) return;
      state = state.copyWith(
        status: CompleteProfileStatus.editing,
        errorCode: ApiException.unknown,
      );
    }
  }

  /// The account exists or the flow was left: nothing of it is needed.
  void reset() => state = const CompleteProfileState();
}

final NotifierProvider<CompleteProfileController, CompleteProfileState>
completeProfileControllerProvider =
    NotifierProvider<CompleteProfileController, CompleteProfileState>(
      CompleteProfileController.new,
    );
