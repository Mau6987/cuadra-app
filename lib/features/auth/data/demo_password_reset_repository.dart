import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/auth/data/demo_auth_repository.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_state.dart';

/// Fake [PasswordResetRepository] for demo mode (spec 009, "Modo demo").
///
/// The same special emails as the sign-up: `sinred@demo.com` → no
/// connection, `pendiente@demo.com` → the code never matches, so no
/// password can be set, `expirado@demo.com` → the code expired until a new
/// one is asked for. Anything else: [demoCode] confirms on the first try.
/// Asking again within a minute answers like the rate limit.
class DemoPasswordResetRepository implements PasswordResetRepository {
  DemoPasswordResetRepository({
    this.latency = const Duration(milliseconds: 800),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now;

  /// The only code [confirm] accepts, shown on the screen.
  static const demoCode = '123456';

  static const _resendCooldown = Duration(minutes: 1);

  /// Simulated network delay, so loading states are visible.
  final Duration latency;
  final DateTime Function() _now;

  final _sentAt = <String, DateTime>{};
  final _requests = <String, int>{};

  @override
  Future<void> requestCode(String email) async {
    await Future<void>.delayed(latency);
    final normalized = _normalize(email);
    if (normalized == DemoAuthRepository.offlineEmail) {
      throw const ApiException(ApiException.network);
    }
    final sentAt = _sentAt[normalized];
    final wait = sentAt == null
        ? Duration.zero
        : sentAt.add(_resendCooldown).difference(_now());
    if (wait > Duration.zero) {
      throw ApiException(
        ApiException.tooManyRequests,
        statusCode: 429,
        retryAfter: Duration(seconds: wait.inSeconds + 1),
      );
    }
    _sentAt[normalized] = _now();
    _requests[normalized] = (_requests[normalized] ?? 0) + 1;
  }

  @override
  Future<void> verifyCode({required String email, required String code}) async {
    await Future<void>.delayed(latency);
    _check(_normalize(email), code);
  }

  @override
  Future<void> confirm({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    await Future<void>.delayed(latency);
    final normalized = _normalize(email);
    _check(normalized, code);
    _sentAt.remove(normalized);
    _requests.remove(normalized);
  }

  /// What the API checks in verify and confirm: the code in force, unused
  /// and in time.
  void _check(String normalized, String code) {
    if (normalized == DemoAuthRepository.offlineEmail) {
      throw const ApiException(ApiException.network);
    }
    final sentAt = _sentAt[normalized];
    final expired =
        normalized == DemoAuthRepository.expiredEmail &&
        (_requests[normalized] ?? 0) < 2;
    final rejected =
        sentAt == null ||
        expired ||
        _now().isAfter(sentAt.add(PasswordResetState.codeLifetime)) ||
        normalized == DemoAuthRepository.pendingEmail ||
        code != demoCode;
    if (rejected) {
      throw const ApiException(ApiException.invalidResetCode, statusCode: 401);
    }
  }

  String _normalize(String email) => email.trim().toLowerCase();
}
