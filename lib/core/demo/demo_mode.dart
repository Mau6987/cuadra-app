import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Demo mode: the app runs on fake repositories to review the design without
/// a backend. Enable with `--dart-define=DEMO=true`; never ship it.
const isDemoMode = bool.fromEnvironment('DEMO');

/// Whether the UI shows the demo helpers (the reset code on the screen).
/// A provider so the tests can turn it on without a rebuild.
final demoModeProvider = Provider<bool>((ref) => isDemoMode);
