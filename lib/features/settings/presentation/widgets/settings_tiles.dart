import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';

/// The avatar with the initials, the name and the email; opens "Perfil".
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({required this.profile, required this.onTap, super.key});

  final Profile profile;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return GlassCard(
      key: const Key('settings_profile'),
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: colors.avatarFill,
            child: Text(
              profile.initials,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: colors.onAvatarFill,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            profile.fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
          ),
          Text(
            profile.email,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.mutedText),
          ),
        ],
      ),
    );
  }
}

/// The four tiles of the mockup: Personalización, Cuentas, Categorías and
/// Avisos.
class SettingsShortcuts extends StatelessWidget {
  const SettingsShortcuts({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final tiles = [
      (
        'personalization',
        Icons.palette_outlined,
        l10n.settingsPersonalization,
        scheme.primary,
        AppRoutes.settingsPersonalization,
      ),
      (
        'accounts',
        Icons.credit_card_outlined,
        l10n.accountsTitle,
        scheme.primary,
        AppRoutes.accounts,
      ),
      (
        'categories',
        Icons.sell_outlined,
        l10n.settingsCategories,
        colors.warning,
        AppRoutes.settingsCategories,
      ),
      (
        'notices',
        Icons.notifications_none,
        l10n.placeholderNoticesTitle,
        colors.danger,
        AppRoutes.notices,
      ),
    ];
    // Two per row, as tall as their text needs (200 % included).
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            for (final (id, icon, label, color, route) in tiles)
              SizedBox(
                width: width,
                child: GlassCard(
                  key: Key('settings_tile_$id'),
                  padding: const EdgeInsets.all(16),
                  onTap: () => context.push(route),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(icon, color: color, size: 22),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        label,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// A row of the security card, with its icon and a chevron.
class SettingsRow extends StatelessWidget {
  const SettingsRow({
    required this.icon,
    required this.label,
    this.onTap,
    this.trailing,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: colors.mutedText),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      trailing: trailing ?? Icon(Icons.chevron_right, color: colors.mutedText),
      onTap: onTap,
    );
  }
}

/// "Rostro o huella": turns the unlock of this phone on or off (spec 008,
/// RF-13). Turning it on asks for the face or the fingerprint first. Hidden
/// on a phone without either.
class BiometricRow extends ConsumerStatefulWidget {
  const BiometricRow({super.key});

  @override
  ConsumerState<BiometricRow> createState() => _BiometricRowState();
}

class _BiometricRowState extends ConsumerState<BiometricRow> {
  BiometricKind? _kind;
  bool _enabled = false;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final kind = await ref.read(biometricAuthProvider).availableKind();
    final settings = await ref.read(unlockStoreProvider).read();
    if (!mounted) return;
    setState(() {
      _kind = kind;
      _enabled = settings.enabled;
      _ready = true;
    });
  }

  Future<void> _toggle(bool on) async {
    final l10n = AppLocalizations.of(context);
    final store = ref.read(unlockStoreProvider);
    if (on) {
      final passed = await ref
          .read(biometricAuthProvider)
          .authenticate(l10n.unlockReason);
      if (!passed) return;
      var greeting = ('', '');
      try {
        greeting = await ref.read(greetingProvider)();
      } on Exception {
        // Without the name the unlock greets with "Hola".
      }
      await store.save(
        UnlockSettings(enabled: true, name: greeting.$1, email: greeting.$2),
      );
    } else {
      await disableBiometricUnlock(store);
    }
    ref.invalidate(savedUnlockProvider);
    if (mounted) setState(() => _enabled = on);
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready || _kind == null) return const SizedBox.shrink();
    return Column(
      children: [
        SettingsRow(
          key: const Key('settings_biometric'),
          icon: _kind == BiometricKind.face ? Icons.face : Icons.fingerprint,
          label: AppLocalizations.of(context).settingsBiometric,
          trailing: Switch(value: _enabled, onChanged: _toggle),
        ),
        Divider(color: context.moneyMapColors.divider, height: 1),
      ],
    );
  }
}
