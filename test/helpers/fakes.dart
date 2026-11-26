import 'package:decimal/decimal.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/data/google_identity.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';
import 'package:moneymap_app/features/auth/domain/auth_session.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/auth/domain/oauth.dart';
import 'package:moneymap_app/features/auth/domain/register_request.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.errorCode});

  /// When set, [register] and [login] throw an [ApiException] with this code.
  String? errorCode;

  /// When set, the email verification calls throw an [ApiException] with
  /// this code (and [retryAfter], for `too_many_requests`).
  String? verificationErrorCode;
  Duration? retryAfter;

  /// What [getEmailVerification] answers.
  EmailVerificationStatus checkStatus = EmailVerificationStatus.verified;

  final requests = <RegisterRequest>[];
  final loginRequests = <LoginRequest>[];
  final startedEmails = <String>[];
  int checks = 0;
  int resends = 0;

  static final sentAt = DateTime(2026, 10, 15, 21);

  static const session = AuthSession(
    accessToken: 'access',
    refreshToken: 'refresh',
    user: AuthUser(
      id: 'u1',
      email: 'ana@correo.com',
      firstName: 'Ana',
      lastName: 'Rojas',
    ),
    preferences: UserPreferences(
      theme: AppThemePreference.dark,
      accentColor: '#4049C9',
    ),
  );

  EmailVerification verification({
    EmailVerificationStatus status = EmailVerificationStatus.pending,
  }) => EmailVerification(
    id: 'v1',
    email: startedEmails.isEmpty ? 'ana@correo.com' : startedEmails.last,
    status: status,
    expiresAt: sentAt.add(const Duration(minutes: 5)),
    resendAvailableAt: sentAt.add(const Duration(minutes: 1)),
  );

  @override
  Future<EmailVerification> startEmailVerification(String email) async {
    _throwVerificationError();
    startedEmails.add(email);
    return verification();
  }

  @override
  Future<EmailVerification> getEmailVerification(String id) async {
    checks++;
    _throwVerificationError();
    return verification(status: checkStatus);
  }

  @override
  Future<EmailVerification> resendEmailVerification(String id) async {
    resends++;
    _throwVerificationError();
    return verification();
  }

  @override
  Future<AuthSession> register(RegisterRequest request) async {
    requests.add(request);
    final code = errorCode;
    if (code != null) throw ApiException(code, statusCode: 409);
    return session;
  }

  /// What [signInWithGoogle] answers; a session by default.
  OAuthResult googleResult = const OAuthSignedIn(session);

  /// When set, [signInWithGoogle] and [completeOAuth] throw this code.
  String? oauthErrorCode;

  final googleTokens = <String>[];
  final completions = <OAuthCompletion>[];

  @override
  Future<OAuthResult> signInWithGoogle(String idToken) async {
    googleTokens.add(idToken);
    final code = oauthErrorCode;
    if (code != null) throw ApiException(code, statusCode: 401);
    return googleResult;
  }

  /// What [signInWithApple] answers; a session by default.
  OAuthResult appleResult = const OAuthSignedIn(session);
  final appleTokens = <String>[];

  @override
  Future<OAuthResult> signInWithApple(String idToken) async {
    appleTokens.add(idToken);
    final code = oauthErrorCode;
    if (code != null) throw ApiException(code, statusCode: 401);
    return appleResult;
  }

  @override
  Future<AuthSession> completeOAuth(OAuthCompletion completion) async {
    completions.add(completion);
    final code = oauthErrorCode;
    if (code != null) throw ApiException(code, statusCode: 401);
    return session;
  }

  final loggedOut = <String>[];

  /// When set, `logout` throws an [ApiException] with this code.
  String? logoutErrorCode;

  final deletionRequests = <(String?, String?)>[];
  final appleDeletionTokens = <String>[];

  /// When set, `requestDeletion` throws an [ApiException] with this code.
  String? deletionErrorCode;

  @override
  Future<DateTime> requestDeletion({
    String? password,
    String? googleIdToken,
    String? appleIdToken,
  }) async {
    deletionRequests.add((password, googleIdToken));
    if (appleIdToken != null) appleDeletionTokens.add(appleIdToken);
    final code = deletionErrorCode;
    if (code != null) throw ApiException(code);
    return DateTime(2026, 11, 14);
  }

  @override
  Future<void> logout(String refreshToken) async {
    loggedOut.add(refreshToken);
    final code = logoutErrorCode;
    if (code != null) throw ApiException(code);
  }

  @override
  Future<AuthSession> login(LoginRequest request) async {
    loginRequests.add(request);
    final code = errorCode;
    if (code != null) throw ApiException(code, statusCode: 401);
    return session;
  }

  void _throwVerificationError() {
    final code = verificationErrorCode;
    if (code != null) throw ApiException(code, retryAfter: retryAfter);
  }
}

/// The password reset API in memory (spec 009).
class FakePasswordResetRepository implements PasswordResetRepository {
  /// When set, every call throws an [ApiException] with this code (and
  /// [retryAfter], for `too_many_requests`).
  String? errorCode;
  Duration? retryAfter;

  /// The only code [confirm] accepts.
  static const expectedCode = '123456';

  /// When set, even the right code answers `invalid_reset_code`.
  bool codeRejected = false;

  final startedEmails = <String>[];
  final verifiedCodes = <String>[];
  final confirmedCodes = <String>[];
  final savedPasswords = <String>[];
  int resends = 0;

  @override
  Future<void> requestCode(String email) async {
    _throw();
    if (startedEmails.isNotEmpty) resends++;
    startedEmails.add(email);
  }

  @override
  Future<void> verifyCode({required String email, required String code}) async {
    verifiedCodes.add(code);
    _throw();
    if (code != expectedCode || codeRejected) {
      throw const ApiException(ApiException.invalidResetCode, statusCode: 401);
    }
  }

  @override
  Future<void> confirm({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    confirmedCodes.add(code);
    _throw();
    if (code != expectedCode || codeRejected) {
      throw const ApiException(ApiException.invalidResetCode, statusCode: 401);
    }
    savedPasswords.add(newPassword);
  }

  void _throw() {
    final code = errorCode;
    if (code != null) throw ApiException(code, retryAfter: retryAfter);
  }
}

/// Google's sheet in tests: a token, or null as if the person closed it.
class FakeGoogleIdentity implements GoogleIdentity {
  String? token = 'google-id-token';

  /// When set, [idToken] throws an [ApiException] with this code.
  String? errorCode;

  @override
  Future<String?> idToken() async {
    final code = errorCode;
    if (code != null) throw ApiException(code);
    return token;
  }
}

/// The onboarding API in memory: records what each step sends and fails the
/// next call when [failNext] is set.
class FakeOnboardingRepository implements OnboardingRepository {
  /// What `GET /v1/onboarding` answers.
  OnboardingStatus nextStatus = const OnboardingStatus(completed: false);

  /// When set, the next call throws an [ApiException] with this code.
  String? failNext;

  /// When set, the next card (not cash) fails with this code.
  String? failCard;

  final savedCurrencies = <String>[];
  final accounts = <NewAccount>[];
  final rules = <NewRecurringRule>[];
  int completions = 0;

  static const categoryList = [
    Category(
      id: 'c-salary',
      name: 'Salario',
      type: 'income',
      icon: 'payments',
      color: '#16A34A',
      templateKey: CategoryKeys.salary,
    ),
    Category(
      id: 'c-freelance',
      name: 'Trabajo independiente',
      type: 'income',
      icon: 'work',
      color: '#059669',
      templateKey: CategoryKeys.freelance,
    ),
    Category(
      id: 'c-family',
      name: 'Mesada familiar',
      type: 'income',
      icon: 'family_restroom',
      color: '#0891B2',
      templateKey: CategoryKeys.familySupport,
    ),
    Category(
      id: 'c-other-income',
      name: 'Otros ingresos',
      type: 'income',
      icon: 'add_card',
      color: '#64748B',
      templateKey: CategoryKeys.otherIncome,
    ),
    Category(
      id: 'c-housing',
      name: 'Vivienda y alquiler',
      type: 'expense',
      icon: 'home',
      color: '#7C3AED',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.housing,
    ),
    Category(
      id: 'c-utilities',
      name: 'Servicios básicos',
      type: 'expense',
      icon: 'bolt',
      color: '#6D28D9',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.utilities,
    ),
    Category(
      id: 'c-transport',
      name: 'Transporte',
      type: 'expense',
      icon: 'directions_bus',
      color: '#2563EB',
      moneyFlowGroup: 'needs',
      templateKey: CategoryKeys.transport,
    ),
    Category(
      id: 'c-other-expense',
      name: 'Otros gastos',
      type: 'expense',
      icon: 'more_horiz',
      color: '#64748B',
      moneyFlowGroup: 'lifestyle',
      templateKey: CategoryKeys.otherExpense,
    ),
  ];

  void _maybeFail() {
    final code = failNext;
    if (code == null) return;
    failNext = null;
    throw ApiException(code);
  }

  @override
  Future<OnboardingStatus> status() async {
    _maybeFail();
    return nextStatus;
  }

  @override
  Future<List<Country>> countries() async => const [
    Country(code: 'BO', name: 'Bolivia', currency: 'BOB'),
    Country(code: 'CL', name: 'Chile', currency: 'CLP'),
    Country(code: 'PY', name: 'Paraguay', currency: 'PYG'),
  ];

  /// Bolivia's catalog; a test can add banks to see "Otros".
  List<Institution> bolivianBanks = const [
    Institution(
      code: 'bo.bnb',
      name: 'Banco Nacional de Bolivia',
      shortName: 'BNB',
      kind: 'bank',
    ),
    Institution(
      code: 'bo.union',
      name: 'Banco Unión',
      shortName: 'Banco Unión',
      kind: 'bank',
    ),
  ];

  @override
  Future<List<Institution>> institutions(String countryCode) async =>
      countryCode == 'BO' ? bolivianBanks : const [];

  @override
  Future<List<CurrencyOption>> currencies() async => const [
    CurrencyOption(code: 'BOB', name: 'Boliviano', symbol: 'Bs', decimals: 2),
    CurrencyOption(code: 'USD', name: 'Dólar', symbol: r'$', decimals: 2),
    CurrencyOption(
      code: 'CLP',
      name: 'Peso chileno',
      symbol: r'$',
      decimals: 0,
    ),
    CurrencyOption(code: 'PYG', name: 'Guaraní', symbol: '₲', decimals: 0),
  ];

  @override
  Future<void> saveMainCurrency(String currency) async {
    _maybeFail();
    savedCurrencies.add(currency);
  }

  @override
  Future<List<Category>> categories({String? type}) async => categoryList;

  @override
  Future<String> createAccount(NewAccount account) async {
    _maybeFail();
    final cardCode = failCard;
    if (account.type == 'card' && cardCode != null) {
      failCard = null;
      throw ApiException(cardCode);
    }
    accounts.add(account);
    return 'a${accounts.length}';
  }

  /// Opening balances corrected after creating the account (BUG-036).
  final openingUpdates = <(String, String)>[];

  @override
  Future<void> updateOpeningBalance(
    String accountId,
    Money openingBalance,
  ) async {
    _maybeFail();
    openingUpdates.add((accountId, openingBalance.toApi()));
  }

  @override
  Future<void> createRecurringRule(NewRecurringRule rule) async {
    _maybeFail();
    rules.add(rule);
  }

  @override
  Future<OnboardingSummary> complete({required int decimals}) async {
    _maybeFail();
    completions++;
    Money money(String amount) =>
        Money(Decimal.parse(amount), 'BOB', decimals: decimals);
    return OnboardingSummary(
      income: money('3000'),
      committed: money('700'),
      balance: money('2500'),
      safeToSpend: money('1800'),
    );
  }
}

/// The phone's face or fingerprint: none set up unless a test says so.
class FakeBiometricAuth implements BiometricAuth {
  BiometricKind? kind;

  /// What the next checks answer.
  bool passes = true;
  int asked = 0;

  @override
  Future<BiometricKind?> availableKind() async => kind;

  @override
  Future<bool> authenticate(String reason) async {
    asked++;
    return passes;
  }
}

/// Apple's sheet in tests: [credential] answers what [next] says.
class FakeAppleIdentity implements AppleIdentity {
  /// Null: the person closed the sheet.
  ProviderCredential? next = (
    idToken: 'apple-token',
    firstName: 'Ana',
    lastName: 'Rojas',
  );

  /// When true, Apple cannot be used on this device.
  bool unavailable = false;

  @override
  Future<ProviderCredential?> credential() async {
    if (unavailable) {
      throw const ApiException(ApiException.appleUnavailable);
    }
    return next;
  }
}
