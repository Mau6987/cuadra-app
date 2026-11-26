import 'package:dio/dio.dart';

/// Error returned by the MoneyMap API, identified by its `code`.
class ApiException implements Exception {
  const ApiException(this.code, {this.statusCode, this.retryAfter});

  /// Maps a [DioException] to the API error `code`.
  ///
  /// Connection problems map to [network]; responses without a readable
  /// code map to [unknown].
  factory ApiException.fromDio(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionError:
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const ApiException(network);
      case DioExceptionType.badResponse:
      case DioExceptionType.badCertificate:
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        final response = error.response;
        final retryAfter = int.tryParse(
          response?.headers.value('retry-after') ?? '',
        );
        return ApiException(
          _codeFrom(response?.data) ?? unknown,
          statusCode: response?.statusCode,
          retryAfter: retryAfter == null ? null : Duration(seconds: retryAfter),
        );
    }
  }

  static const network = 'network';
  static const unknown = 'unknown';
  static const emailTaken = 'email_taken';
  static const invalidCredentials = 'invalid_credentials';
  static const tooManyRequests = 'too_many_requests';
  static const termsOutdated = 'terms_outdated';
  static const validationError = 'validation_error';
  static const notFound = 'not_found';
  static const emailNotVerified = 'email_not_verified';
  static const verificationExpired = 'verification_expired';
  static const invalidResetCode = 'invalid_reset_code';
  static const invalidProviderToken = 'invalid_provider_token';
  static const emailRequired = 'email_required';
  static const invalidAmount = 'invalid_amount';
  static const onboardingIncomplete = 'onboarding_incomplete';
  static const planLimit = 'plan_limit';
  static const currencyUnavailable = 'currency_unavailable';
  static const invalidRegistrationToken = 'invalid_registration_token';
  static const accountNameTaken = 'account_name_taken';
  static const accountCurrencyLocked = 'account_currency_locked';
  static const currencyMismatch = 'currency_mismatch';
  static const goalInsufficient = 'goal_insufficient';
  static const accountInsufficient = 'account_insufficient';
  static const contributionExceedsRemaining = 'contribution_exceeds_remaining';
  static const goalClosed = 'goal_closed';
  static const accountRequired = 'account_required';
  static const goalNameTaken = 'goal_name_taken';
  static const recurringDuplicate = 'recurring_duplicate';
  static const invalidReceipt = 'invalid_receipt';
  static const goalHasSaved = 'goal_has_saved';
  static const categoryNameTaken = 'category_name_taken';
  static const categoryTypeInUse = 'category_type_in_use';
  static const categoryInUse = 'category_in_use';
  static const reauthenticationFailed = 'reauthentication_failed';
  static const budgetExists = 'budget_exists';
  static const transferCurrencyMismatch = 'transfer_currency_mismatch';
  static const currencyInUse = 'currency_in_use';

  /// Not from the API: Google cannot be used on this build or device (no Web
  /// client configured, or no Google services).
  static const googleUnavailable = 'google_unavailable';

  /// Not from the API: Sign in with Apple cannot be used on this device or
  /// build (no capability in the App ID, or not an Apple device).
  static const appleUnavailable = 'apple_unavailable';

  /// Not from the API: the API refused Apple's token
  /// (`invalid_provider_token` after Apple), told apart from Google's.
  static const appleRejected = 'apple_rejected';

  final String code;
  final int? statusCode;

  /// From `Retry-After` on a 429: how long until trying again makes sense.
  final Duration? retryAfter;

  static String? _codeFrom(Object? data) {
    if (data is! Map) return null;
    final code = data['code'];
    if (code is String) return code;
    final nested = data['error'];
    if (nested is Map && nested['code'] is String) {
      return nested['code'] as String;
    }
    return null;
  }

  @override
  String toString() => 'ApiException($code, status: $statusCode)';
}
