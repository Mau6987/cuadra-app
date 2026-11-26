import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/auth/data/session_manager.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';
import 'package:moneymap_app/features/settings/presentation/settings_providers.dart';
import 'package:moneymap_app/features/settings/presentation/widgets/settings_tiles.dart';

/// "Ajustes" (mockup "Ajustes"): the profile, the ways into
/// personalization, accounts, categories and notices, the security rows
/// and "Cerrar sesión" (spec 001, RF-10 to RF-17).
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _leaving = false;

  Future<void> _logout() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.settingsLogoutTitle),
        content: Text(l10n.settingsLogoutBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('settings_logout_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.settingsLogout),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _leaving = true);
    await ref.read(sessionManagerProvider).end();
    ref.invalidate(savedUnlockProvider);
    if (mounted) context.go(AppRoutes.login);
  }

  /// "Contraseña": the recovery with a code to the email (spec 009), with
  /// the account's email already written.
  void _changePassword(Profile? profile) {
    ref
        .read(passwordResetControllerProvider.notifier)
        .start(email: profile?.email ?? '');
    unawaited(context.push(AppRoutes.forgotPassword));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.placeholderSettingsTitle,
              backKey: const Key('settings_back'),
            ),
            const SizedBox(height: 16),
            switch (profile) {
              AsyncData(:final value) => ProfileHeader(
                profile: value,
                onTap: () => context.push(AppRoutes.settingsProfile),
              ),
              AsyncError(:final error) => RetryCard(
                message: accountErrorText(l10n, error),
                retryKey: const Key('settings_profile_retry'),
                onRetry: () => ref.invalidate(profileProvider),
              ),
              _ => const LoadingBlock(),
            },
            const SizedBox(height: 12),
            const SettingsShortcuts(),
            const SizedBox(height: 12),
            GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
              child: Column(
                children: [
                  SettingsRow(
                    key: const Key('settings_money'),
                    icon: Icons.currency_exchange,
                    label: l10n.moneySettingsTitle,
                    onTap: () => context.push(AppRoutes.settingsMoney),
                  ),
                  SettingsRow(
                    key: const Key('settings_plan'),
                    icon: Icons.workspace_premium_outlined,
                    label: l10n.settingsPlan,
                    onTap: () => context.push(AppRoutes.settingsPlans),
                  ),
                  SettingsRow(
                    key: const Key('settings_notifications'),
                    icon: Icons.notifications_none,
                    label: l10n.noticesSettingsTitle,
                    onTap: () => context.push(AppRoutes.settingsNotifications),
                  ),
                  const BiometricRow(),
                  SettingsRow(
                    key: const Key('settings_password'),
                    icon: Icons.key_outlined,
                    label: l10n.settingsPassword,
                    onTap: () => _changePassword(profile.value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: TextButton(
                key: const Key('settings_logout'),
                onPressed: _leaving ? null : _logout,
                child: Text(
                  l10n.settingsLogout,
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            ),
            Center(
              child: TextButton(
                key: const Key('settings_delete_account'),
                onPressed: _leaving
                    ? null
                    : () => context.push(AppRoutes.settingsDeleteAccount),
                child: Text(
                  l10n.settingsDeleteAccount,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: context.moneyMapColors.mutedText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
