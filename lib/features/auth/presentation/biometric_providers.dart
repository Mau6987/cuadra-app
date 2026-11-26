import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';

/// A saved session that can open with the face or the fingerprint.
typedef SavedUnlock = (UnlockSettings settings, BiometricKind kind);

/// The unlock this phone offers, or null: it needs the unlock on, the
/// tokens still saved and a face or fingerprint still set up (spec 008,
/// RF-18 and casos límite).
final FutureProvider<SavedUnlock?> savedUnlockProvider =
    FutureProvider.autoDispose<SavedUnlock?>((ref) async {
      final settings = await ref.watch(unlockStoreProvider).read();
      if (!settings.enabled) return null;
      if (await ref.watch(tokenStorageProvider).read() == null) return null;
      final kind = await ref.watch(biometricAuthProvider).availableKind();
      return kind == null ? null : (settings, kind);
    }, retry: (retryCount, error) => null);

/// BUG-053: the tokens are saved and the user never turned the unlock on,
/// so the app opens directly instead of asking for the password again; the
/// session renews by itself (spec 008, RF-19). With the unlock on, the face
/// or fingerprint is asked, and if it was removed from the phone the login
/// shows: the protection the user chose is never skipped.
final FutureProvider<bool> resumeSessionProvider =
    FutureProvider.autoDispose<bool>((ref) async {
      if ((await ref.watch(unlockStoreProvider).read()).enabled) return false;
      return await ref.watch(tokenStorageProvider).read() != null;
    }, retry: (retryCount, error) => null);

/// Whether this run of the app already opened the unlock by itself, so
/// "Contraseña" does not bring it back (RF-17).
class UnlockShown extends Notifier<bool> {
  @override
  bool build() => false;

  void mark() => state = true;
}

final unlockShownProvider = NotifierProvider<UnlockShown, bool>(
  UnlockShown.new,
);

/// "Usar rostro" or "Usar huella".
String useBiometricLabel(AppLocalizations l10n, BiometricKind kind) =>
    kind == BiometricKind.face ? l10n.unlockUseFace : l10n.unlockUseFingerprint;

/// RF-13: after a sign-in, on a phone with a face or fingerprint set up,
/// asks whether to use it next time, every time it is off. Never blocks
/// the sign-in.
Future<void> offerBiometricUnlock(BuildContext context, WidgetRef ref) async {
  final store = ref.read(unlockStoreProvider);
  final settings = await store.read();
  // Offered on every sign-in while it is off: after "Ahora no", after
  // "Cerrar sesión" or after an expired session (decision 2026-10-19).
  if (settings.enabled) return;
  final kind = await ref.read(biometricAuthProvider).availableKind();
  if (kind == null || !context.mounted) return;
  final l10n = AppLocalizations.of(context);
  final accepted = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) => AlertDialog(
      title: Text(l10n.unlockOfferTitle),
      content: Text(l10n.unlockOfferBody),
      actions: [
        TextButton(
          key: const Key('unlock_offer_later'),
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.unlockOfferLater),
        ),
        TextButton(
          key: const Key('unlock_offer_enable'),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(
            kind == BiometricKind.face
                ? l10n.unlockOfferEnableFace
                : l10n.unlockOfferEnableFingerprint,
          ),
        ),
      ],
    ),
  );
  if (accepted != true) {
    await store.save(const UnlockSettings());
    return;
  }
  var greeting = ('', '');
  try {
    greeting = await ref.read(greetingProvider)();
  } on ApiException {
    // Without the name the unlock still works; it greets with "Hola".
  }
  await store.save(
    UnlockSettings(enabled: true, name: greeting.$1, email: greeting.$2),
  );
}
