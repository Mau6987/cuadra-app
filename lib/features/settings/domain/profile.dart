import 'package:flutter/foundation.dart' show immutable;

/// What the user does, for "Ocupación" (spec 001, RF-11).
enum Occupation {
  student('student'),
  employee('employee'),
  selfEmployed('self_employed'),
  entrepreneur('entrepreneur'),
  unemployed('unemployed'),
  retired('retired'),
  other('other');

  Occupation(this.api);

  final String api;

  static Occupation? fromApi(String? value) =>
      values.where((o) => o.api == value).firstOrNull;
}

/// The user's profile from `GET /v1/me` (spec 001, RF-10 and RF-11).
@immutable
class Profile {
  const Profile({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.displayName,
    this.countryCode,
    this.city,
    this.occupation,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    email: json['email'] as String? ?? '',
    firstName: json['first_name'] as String? ?? '',
    lastName: json['last_name'] as String? ?? '',
    displayName: json['display_name'] as String? ?? '',
    countryCode: json['country_code'] as String?,
    city: json['city'] as String?,
    occupation: Occupation.fromApi(json['occupation'] as String?),
  );

  final String email;
  final String firstName;
  final String lastName;

  /// How the app calls the user ("Hola, Majo").
  final String displayName;
  final String? countryCode;
  final String? city;
  final Occupation? occupation;

  String get fullName => '$firstName $lastName'.trim();

  /// "AL" for Ana López, as the mockup's avatar.
  String get initials {
    String first(String text) {
      final trimmed = text.trim();
      return trimmed.isEmpty
          ? ''
          : String.fromCharCode(trimmed.runes.first).toUpperCase();
    }

    return '${first(firstName)}${first(lastName)}';
  }

  /// `PATCH /v1/me` with only what changed against [before] (RF-11). An
  /// emptied optional field goes as null, which clears it.
  Map<String, Object?> changesFrom(Profile before) {
    String? clean(String? text) {
      final trimmed = text?.trim() ?? '';
      return trimmed.isEmpty ? null : trimmed;
    }

    return {
      if (firstName.trim() != before.firstName) 'first_name': firstName.trim(),
      if (lastName.trim() != before.lastName) 'last_name': lastName.trim(),
      if (displayName.trim() != before.displayName)
        'display_name': displayName.trim(),
      if (clean(countryCode) != before.countryCode)
        'country_code': clean(countryCode),
      if (clean(city) != before.city) 'city': clean(city),
      if (occupation != before.occupation) 'occupation': occupation?.api,
    };
  }
}
