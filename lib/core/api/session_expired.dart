import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Counts how many times the session was lost (spec 003, RF-20).
///
/// The API layer bumps it when the refresh token no longer works; the app
/// listens and sends the user back to the sign-in screen.
class SessionExpired extends Notifier<int> {
  @override
  int build() => 0;

  void notify() => state++;
}

final NotifierProvider<SessionExpired, int> sessionExpiredProvider =
    NotifierProvider<SessionExpired, int>(SessionExpired.new);
