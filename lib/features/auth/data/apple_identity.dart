import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

/// App Store rule 4.8: offering Google on iOS requires Sign in with Apple;
/// Android does not need it, so it is not shown there.
bool get showsAppleSignIn => defaultTargetPlatform == TargetPlatform.iOS;

/// Gets the person's Apple credential (spec 008, RF-8 with Apple). Apple
/// gives the name only the first time and never in the token.
abstract interface class AppleIdentity {
  /// Null if the person closed Apple's sheet (RF-11). Throws
  /// [ApiException] [ApiException.appleUnavailable] when Apple cannot be
  /// used on this device or build.
  Future<ProviderCredential?> credential();
}

/// Over the `sign_in_with_apple` plugin. Needs the "Sign in with Apple"
/// capability on the App ID and in Xcode (Signing & Capabilities).
class PluginAppleIdentity implements AppleIdentity {
  const PluginAppleIdentity();

  @override
  Future<ProviderCredential?> credential() async {
    try {
      if (!await SignInWithApple.isAvailable()) {
        throw const ApiException(ApiException.appleUnavailable);
      }
      final apple = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      final token = apple.identityToken;
      if (token == null) {
        throw const ApiException(ApiException.appleUnavailable);
      }
      return (
        idToken: token,
        firstName: apple.givenName,
        lastName: apple.familyName,
      );
    } on SignInWithAppleAuthorizationException catch (error) {
      if (error.code == AuthorizationErrorCode.canceled) return null;
      throw const ApiException(ApiException.appleUnavailable);
    } on SignInWithAppleException {
      throw const ApiException(ApiException.appleUnavailable);
    }
  }
}

/// Demo mode: no Apple sheet, a fixed token and a name after a short wait.
class DemoAppleIdentity implements AppleIdentity {
  const DemoAppleIdentity({this.latency = const Duration(milliseconds: 600)});

  static const token = 'demo-apple-id-token';

  final Duration latency;

  @override
  Future<ProviderCredential?> credential() async {
    await Future<void>.delayed(latency);
    return (idToken: token, firstName: 'Ana', lastName: 'Rojas');
  }
}

final appleIdentityProvider = Provider<AppleIdentity>(
  (ref) => const PluginAppleIdentity(),
);
