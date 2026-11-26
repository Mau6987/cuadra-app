import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/billing/data/plans_repository.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_table.dart';

/// "Planes" (mockup "Planes"; backend spec 011): the plans side by side,
/// monthly or yearly, with the user's own and the limits it already
/// reached. Every name, price and limit comes from the API. There is no
/// charge yet (MM-187): "Elegir" moves to the plan right away.
class PlansScreen extends ConsumerStatefulWidget {
  const PlansScreen({super.key});

  @override
  ConsumerState<PlansScreen> createState() => _PlansScreenState();
}

class _PlansScreenState extends ConsumerState<PlansScreen> {
  bool _yearly = false;
  String? _selected;
  bool _changing = false;

  /// MM-187: no charge yet, so the plan changes right away.
  Future<void> _change(Plan plan) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _changing = true);
    try {
      final mine = await ref
          .read(plansRepositoryProvider)
          .changePlan(plan.code);
      ref
        ..invalidate(plansProvider)
        ..invalidate(myPlanProvider);
      if (!mounted) return;
      setState(() => _selected = null);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.plansChanged(l10n.plan(mine.code, mine.name))),
        ),
      );
    } on ApiException {
      messenger.showSnackBar(SnackBar(content: Text(l10n.plansChangeError)));
    } finally {
      if (mounted) setState(() => _changing = false);
    }
  }

  void _close() =>
      context.canPop() ? context.pop() : context.go(AppRoutes.settings);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final data = ref.watch(plansProvider);
    final catalog = ref.watch(accountsOverviewProvider).value?.catalog;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.plansTitle,
              backKey: const Key('plans_back'),
            ),
            const SizedBox(height: 14),
            ...switch (data) {
              AsyncData(value: (final plans, final mine)) => _content(
                l10n,
                plans,
                mine,
                currency: catalog?.main?.code ?? 'BOB',
                symbolOf: (code) => catalog?.labelOf(code) ?? code,
              ),
              AsyncError(:final error) => [
                RetryCard(
                  message: accountErrorText(l10n, error),
                  retryKey: const Key('plans_retry'),
                  onRetry: () => ref.invalidate(plansProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  List<Widget> _content(
    AppLocalizations l10n,
    List<Plan> plans,
    MyPlan mine, {
    required String currency,
    required String Function(String) symbolOf,
  }) {
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    // Starts on the plan after the user's, as the mockup does.
    final next = plans.where((p) => p.tier > mine.tier).firstOrNull;
    final selected = _selected ?? next?.code ?? mine.code;
    final chosen = plans.where((p) => p.code == selected).firstOrNull;
    final full = mine.full;
    final status = switch (mine.status) {
      'trialing' => l10n.plansStatusTrial,
      'grace_period' => l10n.plansStatusGrace,
      'on_hold' || 'paused' => l10n.plansStatusOnHold,
      _ => null,
    };

    return [
      GlassCard(
        key: const Key('plans_mine'),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.plansYourPlan(l10n.plan(mine.code, mine.name)),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            if (status != null) ...[
              const SizedBox(height: 4),
              Text(status, style: TextStyle(color: colors.mutedText)),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in mine.features)
                  if (f.limit != null && f.used != null)
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(
                        '${l10n.feature(f.key, f.description)}: '
                        '${l10n.plansUsage(f.used!, f.limit!)}',
                      ),
                    ),
              ],
            ),
          ],
        ),
      ),
      if (full.isNotEmpty) ...[
        const SizedBox(height: 10),
        Container(
          key: const Key('plans_limit_reached'),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: scheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(Icons.lock_outline, size: 18, color: scheme.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.plansLimitReached(
                    full
                        .map(
                          (f) =>
                              l10n.feature(f.key, f.description).toLowerCase(),
                        )
                        .join(', '),
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ),
      ],
      const SizedBox(height: 12),
      SegmentedChoice<bool>(
        label: l10n.plansBilling,
        selected: _yearly,
        onChanged: (value) => setState(() => _yearly = value),
        options: [
          SegmentOption(false, l10n.plansMonthly),
          SegmentOption(true, l10n.plansYearly),
        ],
      ),
      if (_yearly && chosen?.priceIn(currency)?.yearlySavingPct != null) ...[
        const SizedBox(height: 6),
        Center(
          child: Text(
            l10n.plansSaving(
              chosen!
                  .priceIn(currency)!
                  .yearlySavingPct!
                  .toString()
                  .replaceAll('.', ','),
            ),
            style: TextStyle(
              color: colors.success,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
      const SizedBox(height: 12),
      PlanTable(
        plans: plans,
        yearly: _yearly,
        currency: currency,
        symbolOf: symbolOf,
        selected: selected,
        current: mine.code,
        onSelect: (code) => setState(() => _selected = code),
      ),
      const SizedBox(height: 16),
      if (chosen != null && chosen.code != mine.code) ...[
        PrimaryButton(
          label: chosen.isFree
              ? l10n.plansChooseFree(l10n.plan(chosen.code, chosen.name))
              : l10n.plansChoose(l10n.plan(chosen.code, chosen.name)),
          buttonKey: const Key('plans_choose'),
          busy: _changing,
          onPressed: _changing ? null : () => _change(chosen),
        ),
        const SizedBox(height: 8),
        Text(
          chosen.tier < mine.tier
              ? l10n.plansDowngradeNote
              : l10n.plansNoCharge,
          key: const Key('plans_note'),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: colors.mutedText),
        ),
      ],
      const SizedBox(height: 8),
      Center(
        child: TextButton(
          key: const Key('plans_keep_free'),
          onPressed: _close,
          child: Text(mine.tier == 0 ? l10n.plansKeepFree : l10n.plansClose),
        ),
      ),
    ];
  }
}
