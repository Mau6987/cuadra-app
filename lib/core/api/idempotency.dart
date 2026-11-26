import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A new random `Idempotency-Key` for each write that registers money
/// (a movement, a contribution); its retries reuse it.
final idempotencyKeyProvider = Provider<String Function()>((ref) {
  final random = Random.secure();
  return () => List.generate(
    16,
    (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
});
