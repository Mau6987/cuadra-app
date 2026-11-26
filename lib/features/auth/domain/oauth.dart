import 'package:moneymap_app/features/auth/domain/auth_session.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';

/// What a provider's sheet gives: the ID token the API checks and, when
/// the provider shares it outside the token (Apple, only the first time),
/// the name.
typedef ProviderCredential = ({
  String idToken,
  String? firstName,
  String? lastName,
});

/// The sign-in providers of spec 008, RF-8.
enum OAuthProvider { google, apple }

/// What `POST /v1/auth/oauth/{provider}` answers (spec 008, RF-9 and RF-10).
sealed class OAuthResult {
  const OAuthResult();

  factory OAuthResult.fromJson(Map<String, dynamic> json) =>
      json['registration_required'] == true
      ? OAuthRegistrationRequired(
          registrationToken: json['registration_token'] as String,
          email: _blankToNull(json['email']),
          firstName: _blankToNull(json['first_name']),
          lastName: _blankToNull(json['last_name']),
        )
      : OAuthSignedIn(AuthSession.fromJson(json));

  static String? _blankToNull(Object? value) {
    final text = (value as String?)?.trim();
    return text == null || text.isEmpty ? null : text;
  }
}

/// The email already had an account (or was linked): the session.
final class OAuthSignedIn extends OAuthResult {
  const OAuthSignedIn(this.session);

  final AuthSession session;
}

/// A new person: "Completa tu perfil" with what the provider gave. The
/// [registrationToken] lasts 15 minutes and travels signed.
final class OAuthRegistrationRequired extends OAuthResult {
  const OAuthRegistrationRequired({
    required this.registrationToken,
    this.email,
    this.firstName,
    this.lastName,
    this.provider = OAuthProvider.google,
  });

  final String registrationToken;

  /// Who the person came with, for "{email} · Apple" and "Vuelve a entrar
  /// con Apple".
  final OAuthProvider provider;

  /// Null when the provider did not give it: then the user writes it.
  final String? email;
  final String? firstName;
  final String? lastName;
}

/// Body of `POST /v1/auth/oauth/complete` (spec 001, RF-8).
class OAuthCompletion {
  const OAuthCompletion({
    required this.registrationToken,
    required this.firstName,
    required this.lastName,
    this.email,
    this.termsVersion = currentTermsVersion,
  });

  final String registrationToken;
  final String firstName;
  final String lastName;

  /// Only when the provider did not give one.
  final String? email;
  final String termsVersion;

  Map<String, dynamic> toJson() => {
    'registration_token': registrationToken,
    'first_name': firstName,
    'last_name': lastName,
    'email': ?email,
    'terms_version': termsVersion,
  };
}
