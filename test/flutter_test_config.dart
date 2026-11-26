import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Runs before every test file: a phone from Bolivia, so the default
/// language ("Sistema" → español) keeps every screen in Spanish
/// (spec 001, RF-19).
Future<void> testExecutable(Future<void> Function() testMain) async {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  binding.platformDispatcher.localeTestValue = const Locale('es', 'BO');
  binding.platformDispatcher.localesTestValue = const [Locale('es', 'BO')];
  await testMain();
}
