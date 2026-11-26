import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/main_nav_bar.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/affordability/data/affordability_repository.dart';
import 'package:moneymap_app/features/affordability/domain/affordability.dart';
import 'package:moneymap_app/features/affordability/presentation/widgets/affordability_result_card.dart';
import 'package:moneymap_app/features/affordability/presentation/widgets/category_picker.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_gate.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/voice/presentation/voice_fab.dart';
import 'package:moneymap_app/features/what_if/presentation/what_if_panel.dart';

enum _Scenario { afford, whatIf }

/// The "Escenarios" tab: Can I Afford It? (mockup "Afford-Excede"), the
/// price, its currency and an optional category, and the answer of the API
/// (spec 005, RF-10 to RF-18); and What If? (mockup "WhatIf", spec 010).
/// Neither saves anything: leaving the tab forgets both.
class ScenariosScreen extends ConsumerStatefulWidget {
  const ScenariosScreen({super.key});

  @override
  ConsumerState<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends ConsumerState<ScenariosScreen> {
  _Scenario _scenario = _Scenario.afford;
  String _text = '';
  CurrencyInfo? _currency;
  TransactionCategory? _category;
  bool _busy = false;
  Object? _error;

  /// Only on screen: leaving the tab forgets it (RF-16).
  AffordabilityResult? _result;

  Money? _amount(CurrencyInfo currency) {
    final value = parseGoalTarget(_text, decimals: currency.decimals);
    return value == null
        ? null
        : Money(value, currency.code, decimals: currency.decimals);
  }

  void _edit(VoidCallback change) => setState(() {
    change();
    _result = null;
    _error = null;
  });

  PlanFeature? _checks() =>
      ref.watch(myPlanProvider).value?.feature('planning.affordability_checks');

  Future<void> _analyze(CurrencyInfo currency) async {
    final amount = _amount(currency);
    if (amount == null) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await ref
          .read(affordabilityRepositoryProvider)
          .check(amount, categoryId: _category?.id);
      if (mounted) setState(() => _result = result);
      // One check less this month (MM-187).
      ref.invalidate(myPlanProvider);
    } on ApiException catch (error) {
      // RF-18: the error with a retry; the price stays written.
      if (mounted) setState(() => _error = error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(accountsOverviewProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
          children: [
            ScreenHeader(title: l10n.navScenarios, showBack: false),
            const SizedBox(height: 12),
            SegmentedChoice<_Scenario>(
              options: [
                SegmentOption(
                  _Scenario.afford,
                  l10n.affordTitle,
                  icon: Icons.shopping_cart_outlined,
                ),
                SegmentOption(
                  _Scenario.whatIf,
                  l10n.whatIfTitle,
                  icon: Icons.tune_rounded,
                ),
              ],
              selected: _scenario,
              onChanged: (value) => setState(() => _scenario = value),
            ),
            const SizedBox(height: 14),
            ...switch (overview) {
              AsyncData(:final value) when _scenario == _Scenario.whatIf => [
                WhatIfPanel(catalog: value.catalog),
              ],
              AsyncData(:final value) => _form(l10n, value.catalog),
              AsyncError(:final error) => [
                RetryCard(
                  message: accountErrorText(l10n, error),
                  retryKey: const Key('afford_load_retry'),
                  onRetry: () => ref.invalidate(accountsOverviewProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: const MainNavBar(current: MainTab.scenarios),
      floatingActionButton: const VoiceFab(),
    );
  }

  List<Widget> _form(AppLocalizations l10n, CurrencyCatalog catalog) {
    final currency = _currency ?? catalog.main ?? catalog.pickerOrder.first;
    final label = catalog.labelOf(currency.code);
    final valid = _amount(currency) != null;
    return [
      GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AmountField(
              fieldKey: const Key('afford_amount'),
              value: _text,
              symbol: label,
              decimals: currency.decimals,
              label: l10n.affordAmount,
              fontSize: 34,
              textAlign: TextAlign.start,
              onChanged: (v) => _edit(() => _text = v),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // RF-14: one of Mis monedas, calculated in it without
                // converting.
                OutlinedButton(
                  key: const Key('afford_currency'),
                  onPressed: () async {
                    final picked = await pickCurrency(
                      context,
                      catalog.mine,
                      selected: currency.code,
                    );
                    if (picked != null) _edit(() => _currency = picked);
                  },
                  child: Text(currency.code),
                ),
                OutlinedButton.icon(
                  key: const Key('afford_category'),
                  icon: const Icon(Icons.sell_outlined, size: 16),
                  onPressed: () async {
                    final picked = await pickExpenseCategory(
                      context,
                      selected: _category,
                    );
                    if (picked != null) {
                      _edit(() => _category = picked.category);
                    }
                  },
                  label: Text(
                    l10n.categoryOrNull(_category?.name) ?? l10n.affordCategory,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // MM-187: the checks of the month follow the plan.
            if (_checks() case final checks? when checks.isFull)
              PlanLimitCard(feature: checks)
            else ...[
              PrimaryButton(
                label: l10n.affordAnalyze,
                buttonKey: const Key('afford_analyze'),
                busy: _busy,
                onPressed: valid && !_busy ? () => _analyze(currency) : null,
              ),
              if (_checks() case PlanFeature(
                :final int limit,
                :final int used,
              )) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.planLimitLeft(limit - used, limit),
                  key: const Key('afford_checks_left'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ],
          ],
        ),
      ),
      const SizedBox(height: 14),
      if (_error != null)
        RetryCard(
          message: accountErrorText(l10n, _error!),
          retryKey: const Key('afford_retry'),
          onRetry: () => _analyze(currency),
        )
      else if (_result != null)
        AffordabilityResultCard(result: _result!, symbol: label)
      else
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(l10n.affordEmpty, textAlign: TextAlign.center),
        ),
    ];
  }
}
