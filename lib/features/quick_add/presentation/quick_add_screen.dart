import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/quick_add_form.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';

/// The mockup "Registrar · Quick Add": an expense or an income in a few
/// taps. There is no currency picker: the amount takes the currency of the
/// account (spec 002, RF-4). A [draft] opens it filled with a dictation
/// to correct (spec 011).
class QuickAddScreen extends ConsumerStatefulWidget {
  const QuickAddScreen({this.draft, super.key});

  final VoiceDraft? draft;

  @override
  ConsumerState<QuickAddScreen> createState() => _QuickAddScreenState();
}

class _QuickAddScreenState extends ConsumerState<QuickAddScreen> {
  @override
  void initState() {
    super.initState();
    // BUG-058: the Map keeps the categories loaded; one deleted elsewhere
    // (the web) must not be offered here, so they are asked again.
    unawaited(
      Future.microtask(() {
        if (mounted) ref.invalidate(categoriesProvider);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final draft = widget.draft;
    final l10n = AppLocalizations.of(context);
    final accounts = ref.watch(accountsOverviewProvider);
    final categories = ref.watch(categoriesProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: l10n.quickAddTitle,
                backKey: const Key('quick_add_close'),
                action: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (draft == null) ...[
                      GlassIconButton(
                        key: const Key('quick_add_voice'),
                        icon: Icons.mic_none,
                        tooltip: l10n.voiceDictate,
                        onPressed: () =>
                            context.pushReplacement(AppRoutes.voice),
                      ),
                      const SizedBox(width: 8),
                    ],
                    GlassIconButton(
                      key: const Key('quick_add_transfer'),
                      icon: Icons.swap_horiz,
                      tooltip: l10n.transferTitle,
                      onPressed: () =>
                          context.pushReplacement(AppRoutes.transfer),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              ...switch ((accounts, categories)) {
                (AsyncData(:final value), AsyncData())
                    when value.accounts.isEmpty =>
                  const [_NoAccounts()],
                (AsyncData(:final value), AsyncData(value: final cats)) => [
                  QuickAddForm(overview: value, categories: cats, draft: draft),
                ],
                (AsyncError(:final error), _) ||
                (_, AsyncError(:final error)) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    onRetry: () => ref
                      ..invalidate(accountsOverviewProvider)
                      ..invalidate(categoriesProvider),
                  ),
                ],
                _ => const [LoadingBlock()],
              },
            ],
          ),
        ),
      ),
    );
  }
}

/// The text of a failed save (spec 002, RF-16); what was typed stays.
String quickAddErrorText(AppLocalizations l10n, String code) => switch (code) {
  ApiException.network => l10n.quickAddErrorNetwork,
  ApiException.invalidAmount => l10n.accountsErrorAmount,
  ApiException.currencyMismatch => l10n.quickAddErrorCurrencyMismatch,
  ApiException.accountInsufficient => l10n.errorAccountInsufficient,
  _ => l10n.errorUnknown,
};

class _NoAccounts extends StatelessWidget {
  const _NoAccounts();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.quickAddNoAccounts,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 14),
        PrimaryButton(
          label: l10n.accountsNew,
          onPressed: () => context.pushReplacement(AppRoutes.accountsNew),
        ),
      ],
    );
  }
}
