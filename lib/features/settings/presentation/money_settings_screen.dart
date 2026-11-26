import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_gate.dart';
import 'package:moneymap_app/features/settings/presentation/money_settings_providers.dart';

/// The Spanish text of a "Moneda y ahorro" call that failed.
String moneySettingsErrorText(AppLocalizations l10n, Object error) =>
    switch (error is ApiException ? error.code : ApiException.unknown) {
      ApiException.network => l10n.errorNetwork,
      ApiException.currencyInUse => l10n.moneySettingsErrorInUse,
      ApiException.currencyUnavailable => l10n.accountsErrorCurrencyUnavailable,
      ApiException.invalidAmount ||
      ApiException.validationError => l10n.accountsErrorAmount,
      _ => l10n.errorUnknown,
    };

/// "Moneda y ahorro" in Ajustes (spec 002, RF-13 and RF-14; spec 003,
/// RF-4): the main currency, Mis monedas and the planned savings of the
/// period, which only the main currency has.
class MoneySettingsScreen extends ConsumerWidget {
  const MoneySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(moneySettingsProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.moneySettingsTitle,
              backKey: const Key('money_settings_back'),
            ),
            const SizedBox(height: 16),
            ...switch (settings) {
              AsyncData(:final value) => [
                _MainCurrency(settings: value),
                const SizedBox(height: 12),
                _MyCurrencies(settings: value),
                const SizedBox(height: 12),
                _PlannedSavings(
                  key: ValueKey(value.main?.code),
                  settings: value,
                ),
              ],
              AsyncError(:final error) => [
                RetryCard(
                  message: moneySettingsErrorText(l10n, error),
                  retryKey: const Key('money_settings_retry'),
                  onRetry: () => ref.invalidate(moneySettingsProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
    ),
  );
}

Future<void> _run(
  BuildContext context,
  Future<void> Function() write, {
  String? done,
}) async {
  final l10n = AppLocalizations.of(context);
  final messenger = ScaffoldMessenger.of(context);
  try {
    await write();
    if (done != null) messenger.showSnackBar(SnackBar(content: Text(done)));
  } on ApiException catch (error) {
    messenger.showSnackBar(
      SnackBar(content: Text(moneySettingsErrorText(l10n, error))),
    );
  }
}

/// RF-13: only from Mis monedas, after saying that no amount changes.
class _MainCurrency extends ConsumerWidget {
  const _MainCurrency({required this.settings});

  final MoneySettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final main = settings.main;
    return GlassCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l10n.moneySettingsMain),
          const SizedBox(height: 4),
          Text(
            l10n.moneySettingsMainHint,
            style: TextStyle(
              fontSize: 12,
              color: context.moneyMapColors.mutedText,
            ),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            key: const Key('money_settings_main'),
            onPressed: settings.mine.length < 2
                ? null
                : () => _change(context, ref),
            child: Text(main == null ? '—' : '${main.code} · ${main.name}'),
          ),
        ],
      ),
    );
  }

  Future<void> _change(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final picked = await pickCurrency(
      context,
      CurrencyCatalog(settings.mine),
      selected: settings.main?.code,
    );
    if (picked == null || picked.code == settings.main?.code) return;
    if (!context.mounted) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.moneySettingsMainConfirmTitle(picked.code)),
        content: Text(l10n.moneySettingsMainConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('money_settings_main_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.moneySettingsChange),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await _run(
      context,
      () =>
          ref.read(moneySettingsActionsProvider.notifier).setMain(picked.code),
    );
  }
}

/// RF-14: add from the catalog; remove the others. The main one and one
/// with active accounts stay, with the reason.
class _MyCurrencies extends ConsumerWidget {
  const _MyCurrencies({required this.settings});

  final MoneySettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return GlassCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l10n.moneySettingsMine),
          const SizedBox(height: 6),
          for (final currency in settings.mine)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                key: Key('money_settings_mine_${currency.code}'),
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${currency.code} · ${currency.name}',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        if (_lockReason(l10n, currency) case final reason?)
                          Text(
                            reason,
                            style: TextStyle(
                              fontSize: 12,
                              color: colors.mutedText,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    key: Key('money_settings_remove_${currency.code}'),
                    tooltip: l10n.moneySettingsRemove(currency.code),
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: _lockReason(l10n, currency) != null
                        ? null
                        : () => _run(
                            context,
                            () => ref
                                .read(moneySettingsActionsProvider.notifier)
                                .remove(currency.code),
                          ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 6),
          if (_mineLimit(ref, settings.mine.length) case final full?)
            PlanLimitCard(feature: full)
          else
            OutlinedButton.icon(
              key: const Key('money_settings_add'),
              icon: const Icon(Icons.add, size: 18),
              label: Text(l10n.moneySettingsAdd),
              onPressed: settings.others.isEmpty
                  ? null
                  : () async {
                      final picked = await pickCurrency(
                        context,
                        CurrencyCatalog(settings.others),
                      );
                      if (picked == null || !context.mounted) return;
                      await _run(
                        context,
                        () => ref
                            .read(moneySettingsActionsProvider.notifier)
                            .add(picked.code),
                      );
                    },
            ),
        ],
      ),
    );
  }

  /// MM-187: Mis monedas follows the plan's currencies. Full, the way to
  /// Planes instead of "Sumar moneda".
  PlanFeature? _mineLimit(WidgetRef ref, int mine) {
    final f = ref.watch(myPlanProvider).value?.feature('finance.currencies');
    if (f == null || f.limit == null || mine < f.limit!) return null;
    return PlanFeature(
      key: f.key,
      description: f.description,
      enabled: f.enabled,
      limit: f.limit,
      period: f.period,
      used: mine,
    );
  }

  String? _lockReason(AppLocalizations l10n, CurrencyInfo currency) {
    if (currency.isMain) return l10n.moneySettingsLockedMain;
    if (settings.currenciesInUse.contains(currency.code)) {
      return l10n.moneySettingsLockedAccounts;
    }
    return null;
  }
}

/// Spec 003, RF-4: what is set aside each period, in the main currency.
class _PlannedSavings extends ConsumerStatefulWidget {
  const _PlannedSavings({required this.settings, super.key});

  final MoneySettings settings;

  @override
  ConsumerState<_PlannedSavings> createState() => _PlannedSavingsState();
}

class _PlannedSavingsState extends ConsumerState<_PlannedSavings> {
  late String _amount = widget.settings.plannedSavings == null
      ? ''
      : MoneyFormat.number(widget.settings.plannedSavings!);
  bool _submitted = false;
  bool _saving = false;
  String? _errorCode;

  /// Zero or more, with the main currency's decimals; zero is a valid
  /// answer (nothing set aside). Null when it is not a valid amount.
  Decimal? _parse(CurrencyInfo main) {
    if (_amount.trim().isEmpty) return null;
    final value = MoneyFormat.parse(_amount, decimals: main.decimals);
    if (value == null || value < Decimal.zero) return null;
    return value.shift(main.decimals).isInteger ? value : null;
  }

  Future<void> _save(CurrencyInfo main) async {
    final value = _parse(main);
    setState(() => _submitted = true);
    if (value == null) return;
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    try {
      await ref
          .read(moneySettingsActionsProvider.notifier)
          .setPlannedSavings(Money(value, main.code, decimals: main.decimals));
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).moneySettingsSaved),
          ),
        );
      }
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorCode = error.code;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final main = widget.settings.main;
    if (main == null) return const SizedBox.shrink();
    return GlassCard(
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SectionTitle(l10n.moneySettingsSavings),
          const SizedBox(height: 4),
          Text(
            l10n.moneySettingsSavingsHint(main.code),
            style: TextStyle(
              fontSize: 12,
              color: context.moneyMapColors.mutedText,
            ),
          ),
          const SizedBox(height: 10),
          AmountField(
            fieldKey: const Key('money_settings_savings'),
            value: _amount,
            symbol: widget.settings.catalog.labelOf(main.code),
            decimals: main.decimals,
            label: l10n.moneySettingsSavings,
            onChanged: (v) => setState(() => _amount = v),
            errorText: _submitted && _parse(main) == null
                ? l10n.accountsErrorAmount
                : null,
          ),
          if (_errorCode != null) ...[
            const SizedBox(height: 10),
            InlineMessage(
              moneySettingsErrorText(l10n, ApiException(_errorCode!)),
              key: const Key('money_settings_savings_error'),
            ),
          ],
          const SizedBox(height: 12),
          PrimaryButton(
            label: l10n.budgetsSave,
            buttonKey: const Key('money_settings_savings_save'),
            busy: _saving,
            onPressed: _saving ? null : () => _save(main),
          ),
        ],
      ),
    );
  }
}
