import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/app.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/core/demo/demo_mode.dart';

void main() {
  runApp(
    ProviderScope(
      overrides: isDemoMode ? demoOverrides() : const [],
      child: const MoneyMapApp(),
    ),
  );
}
