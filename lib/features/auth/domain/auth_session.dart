import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';

part 'auth_session.freezed.dart';
part 'auth_session.g.dart';

@freezed
abstract class AuthUser with _$AuthUser {
  const factory AuthUser({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    String? displayName,
  }) = _AuthUser;

  factory AuthUser.fromJson(Map<String, dynamic> json) =>
      _$AuthUserFromJson(json);
}

/// Body of a successful register or login response.
///
/// Register returns the profile too; login and refresh return only tokens.
@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    required String accessToken,
    required String refreshToken,
    @JsonKey(name: 'profile') AuthUser? user,
    @Default(UserPreferences()) UserPreferences preferences,
  }) = _AuthSession;

  factory AuthSession.fromJson(Map<String, dynamic> json) =>
      _$AuthSessionFromJson(json);
}
