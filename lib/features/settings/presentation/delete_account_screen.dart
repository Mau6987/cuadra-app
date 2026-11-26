import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/google_identity.dart';
import 'package:moneymap_app/features/auth/data/session_manager.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/password_visibility_toggle.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/social_button.dart';

/// "Eliminar cuenta" (spec 001 of the API, RF-28 to RF-31): what happens,
/// then the password or Google to prove it is the owner. The account goes
/// in 30 days and signing in before cancels it; every session ends now.
class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final _password = TextEditingController();
  bool _obscured = true;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _withPassword() async {
    if (_password.text.isEmpty) return;
    await _request(
      () => ref
          .read(authRepositoryProvider)
          .requestDeletion(password: _password.text),
    );
  }

  Future<void> _withGoogle() async {
    final l10n = AppLocalizations.of(context);
    String? token;
    try {
      token = await ref.read(googleIdentityProvider).idToken();
    } on ApiException {
      setState(() => _error = l10n.loginErrorGoogleUnavailable);
      return;
    }
    // Closing Google's sheet is not an error.
    if (token == null || !mounted) return;
    final idToken = token;
    await _request(
      () => ref
          .read(authRepositoryProvider)
          .requestDeletion(googleIdToken: idToken),
    );
  }

  /// Who came with Apple has no password: Apple proves it is the owner.
  Future<void> _withApple() async {
    final l10n = AppLocalizations.of(context);
    String? token;
    try {
      token = (await ref.read(appleIdentityProvider).credential())?.idToken;
    } on ApiException {
      setState(() => _error = l10n.loginErrorAppleUnavailable);
      return;
    }
    // Closing Apple's sheet is not an error.
    if (token == null || !mounted) return;
    final idToken = token;
    await _request(
      () => ref
          .read(authRepositoryProvider)
          .requestDeletion(appleIdToken: idToken),
      rejected: l10n.loginErrorApple,
    );
  }

  /// [rejected] is the text when the API refuses the provider's token.
  Future<void> _request(
    Future<DateTime> Function() send, {
    String? rejected,
  }) async {
    final l10n = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    DateTime when;
    try {
      when = await send();
    } on ApiException catch (error) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = switch (error.code) {
          ApiException.reauthenticationFailed =>
            l10n.deleteAccountWrongPassword,
          ApiException.invalidProviderToken =>
            rejected ?? l10n.loginErrorGoogle,
          ApiException.network => l10n.errorNetwork,
          _ => l10n.errorUnknown,
        };
      });
      return;
    }
    // The API closed every session: this phone only forgets it.
    await ref.read(sessionManagerProvider).endDeleted();
    ref.invalidate(savedUnlockProvider);
    if (!mounted) return;
    setState(() => _busy = false);
    final locale = Localizations.localeOf(context).toLanguageTag();
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.deleteAccountDoneTitle(
            DateFormat("d 'de' MMMM", locale).format(when),
          ),
        ),
        content: Text(l10n.deleteAccountDoneBody),
        actions: [
          TextButton(
            key: const Key('delete_account_done'),
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.deleteAccountDoneOk),
          ),
        ],
      ),
    );
    if (mounted) context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final points = [
      (Icons.delete_outline, l10n.deleteAccountLead),
      (Icons.history, l10n.deleteAccountCancelHint),
      (Icons.devices_outlined, l10n.deleteAccountSessions),
    ];
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.deleteAccountTitle,
              backKey: const Key('delete_account_back'),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                children: [
                  for (final (i, (icon, text)) in points.indexed) ...[
                    if (i > 0) const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          icon,
                          size: 20,
                          color: i == 0 ? scheme.error : colors.mutedText,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            text,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: i == 0
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            LabeledField(
              label: l10n.deleteAccountPasswordLabel,
              child: TextField(
                key: const Key('delete_account_password'),
                controller: _password,
                enabled: !_busy,
                obscureText: _obscured,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.password],
                onChanged: (_) => setState(() => _error = null),
                onSubmitted: (_) => _withPassword(),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline, size: 20),
                  suffixIcon: PasswordVisibilityToggle(
                    obscured: _obscured,
                    onPressed: () => setState(() => _obscured = !_obscured),
                  ),
                ),
              ),
            ),
            if (_error case final error?) ...[
              const SizedBox(height: 10),
              Semantics(
                liveRegion: true,
                child: Text(
                  error,
                  key: const Key('delete_account_error'),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: scheme.error,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            PrimaryButton(
              label: l10n.deleteAccountConfirm,
              buttonKey: const Key('delete_account_confirm'),
              busy: _busy,
              onPressed: _busy || _password.text.isEmpty ? null : _withPassword,
            ),
            const SizedBox(height: 18),
            Text(
              l10n.deleteAccountOr,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: colors.mutedText),
            ),
            const SizedBox(height: 10),
            SocialButton(
              key: const Key('delete_account_google'),
              letter: 'G',
              label: l10n.loginGoogle,
              semanticLabel: l10n.deleteAccountGoogleSemantics,
              onPressed: _busy ? null : _withGoogle,
            ),
            // Apple, as in "Entrar", only on iOS.
            if (showsAppleSignIn) ...[
              const SizedBox(height: 10),
              SocialButton(
                key: const Key('delete_account_apple'),
                letter: 'A',
                label: l10n.loginApple,
                semanticLabel: l10n.deleteAccountAppleSemantics,
                onPressed: _busy ? null : _withApple,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
