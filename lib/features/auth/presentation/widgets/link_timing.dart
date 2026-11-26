/// Time texts of the screens that wait for a link (the sign-up's and the
/// password reset's).
abstract final class LinkTiming {
  /// "0:59", as in the mockup's "Reenviar en 0:59".
  static String formatWait(Duration wait) {
    final seconds = (wait.inMilliseconds / 1000).ceil();
    final minutes = seconds ~/ 60;
    return '$minutes:${(seconds % 60).toString().padLeft(2, '0')}';
  }

  /// Whole minutes left, never below one while the screen still waits.
  static int minutesLeft(DateTime expiresAt, DateTime now) {
    final seconds = expiresAt.difference(now).inSeconds;
    return seconds <= 60 ? 1 : (seconds / 60).ceil();
  }
}
