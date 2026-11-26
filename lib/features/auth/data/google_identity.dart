import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:moneymap_app/core/api/api_exception.dart';

/// The Web OAuth client of Google Cloud: the audience of the ID token the
/// API checks (its `GOOGLE_CLIENT_ID`). On Android, Google finds the app's
/// own client by the package name and the SHA-1, so that one is not here.
const googleServerClientId = String.fromEnvironment('GOOGLE_SERVER_CLIENT_ID');

/// Gets the person's Google ID token (spec 008, RF-8).
abstract interface class GoogleIdentity {
  /// The ID token, or null if the person closed Google's sheet (RF-11).
  /// Throws [ApiException] [ApiException.googleUnavailable] when Google
  /// cannot be used on this build or device.
  Future<String?> idToken();
}

/// Over the `google_sign_in` plugin (Credential Manager on Android).
class PluginGoogleIdentity implements GoogleIdentity {
  PluginGoogleIdentity({GoogleSignIn? signIn})
    : _signIn = signIn ?? GoogleSignIn.instance;

  final GoogleSignIn _signIn;
  Future<void>? _initialized;

  @override
  Future<String?> idToken() async {
    // Without the Web client the token has no audience the API accepts.
    if (googleServerClientId.isEmpty) {
      throw const ApiException(ApiException.googleUnavailable);
    }
    try {
      await (_initialized ??= _signIn.initialize(
        serverClientId: googleServerClientId,
      ));
      if (!_signIn.supportsAuthenticate()) {
        throw const ApiException(ApiException.googleUnavailable);
      }
      final account = await _signIn.authenticate();
      return account.authentication.idToken;
    } on GoogleSignInException catch (error) {
      return switch (error.code) {
        GoogleSignInExceptionCode.canceled ||
        GoogleSignInExceptionCode.interrupted => null,
        _ => throw const ApiException(ApiException.googleUnavailable),
      };
    }
  }
}

/// Demo mode: no Google sheet, a fixed token after a short wait.
class DemoGoogleIdentity implements GoogleIdentity {
  const DemoGoogleIdentity({this.latency = const Duration(milliseconds: 600)});

  static const token = 'demo-google-id-token';

  final Duration latency;

  @override
  Future<String?> idToken() async {
    await Future<void>.delayed(latency);
    return token;
  }
}

final googleIdentityProvider = Provider<GoogleIdentity>(
  (ref) => PluginGoogleIdentity(),
);
