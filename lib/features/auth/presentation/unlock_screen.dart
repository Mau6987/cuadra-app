import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// "Hola, {nombre}" (spec 008, RF-14 to RF-17; mockup `login.png`, screen
/// 3): asks the system for the face or fingerprint as it opens, and goes
/// in when it passes. Failing or canceling stays here, with a retry and
/// the password.
class UnlockScreen extends ConsumerStatefulWidget {
  const UnlockScreen({super.key});

  @override
  ConsumerState<UnlockScreen> createState() => _UnlockScreenState();
}

class _UnlockScreenState extends ConsumerState<UnlockScreen> {
  bool _asked = false;
  bool _checking = false;

  Future<void> _check() async {
    if (_checking) return;
    setState(() => _checking = true);
    final reason = AppLocalizations.of(context).unlockReason;
    final passed = await ref.read(biometricAuthProvider).authenticate(reason);
    if (!mounted) return;
    setState(() => _checking = false);
    // RF-15: the gate opens the Map or the pending onboarding step.
    if (passed) {
      // Spec 001, RF-17: this run of the app starts from what the API
      // has (private mode included), not from the defaults.
      await ref.read(preferencesProvider.notifier).download();
      if (!mounted) return;
      context.go(AppRoutes.onboarding);
    }
  }

  void _askOnce() {
    if (_asked) return;
    _asked = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_check());
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final saved = ref.watch(savedUnlockProvider);
    if (saved.value != null) _askOnce();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: switch (saved) {
            AsyncData(value: (final settings, final kind)) => _Greeting(
              settings: settings,
              kind: kind,
              checking: _checking,
              onRetry: _check,
            ),
            // No unlock to offer (a fingerprint removed, the session gone):
            // the password, as the casos límite ask.
            AsyncData() || AsyncError() => Center(
              child: PrimaryButton(
                label: l10n.unlockPassword,
                onPressed: () => context.go(AppRoutes.login),
              ),
            ),
            _ => const LoadingBlock(),
          },
        ),
      ),
    );
  }
}

class _Greeting extends StatelessWidget {
  const _Greeting({
    required this.settings,
    required this.kind,
    required this.checking,
    required this.onRetry,
  });

  final UnlockSettings settings;
  final BiometricKind kind;
  final bool checking;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final name = settings.name.trim();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Spacer(),
        Center(
          child: CircleAvatar(
            radius: 40,
            backgroundColor: colors.avatarFill,
            foregroundColor: colors.onAvatarFill,
            child: settings.initial.isEmpty
                ? const Icon(Icons.person_outline, size: 36)
                : Text(
                    settings.initial,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          name.isEmpty ? l10n.unlockHelloAlone : l10n.unlockHello(name),
          key: const Key('unlock_hello'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 14),
        Icon(
          kind == BiometricKind.face ? Icons.face_outlined : Icons.fingerprint,
          size: 56,
          color: scheme.primary,
          semanticLabel: useBiometricLabel(l10n, kind),
        ),
        const SizedBox(height: 10),
        Text(
          l10n.unlockPrivacy,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: colors.mutedText),
        ),
        const Spacer(),
        PrimaryButton(
          label: useBiometricLabel(l10n, kind),
          buttonKey: const Key('unlock_retry'),
          busy: checking,
          onPressed: checking ? null : onRetry,
        ),
        const SizedBox(height: 10),
        // RF-17: the password, with the email already written.
        SecondaryButton(
          label: l10n.unlockPassword,
          buttonKey: const Key('unlock_password'),
          onPressed: () => context.go(
            Uri(
              path: AppRoutes.login,
              queryParameters: settings.email.isEmpty
                  ? null
                  : {'email': settings.email},
            ).toString(),
          ),
        ),
      ],
    );
  }
}
