import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/main_nav_bar.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/goals/presentation/goals_providers.dart';
import 'package:moneymap_app/features/goals/presentation/widgets/goal_card.dart';
import 'package:moneymap_app/features/voice/presentation/voice_fab.dart';

/// The "Metas" tab (mockup "Metas"): the goals by currency, the main one
/// first, each with its progress (spec 005, RF-2, RF-9).
class GoalsScreen extends ConsumerWidget {
  const GoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(goalsOverviewProvider);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(goalsOverviewProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            children: [
              ScreenHeader(
                title: l10n.navGoals,
                showBack: false,
                // The mockup's filled "+" in the accent.
                action: IconButton.filled(
                  key: const Key('goals_new'),
                  icon: const Icon(Icons.add),
                  tooltip: l10n.goalsNew,
                  style: IconButton.styleFrom(fixedSize: const Size(44, 44)),
                  onPressed: () => context.push(AppRoutes.goalsNew),
                ),
              ),
              const SizedBox(height: 16),
              ...switch (overview) {
                AsyncData(:final value) when value.goals.isEmpty => [
                  GlassCard(
                    child: Column(
                      children: [
                        Text(
                          l10n.goalsEmpty,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 14),
                        PrimaryButton(
                          label: l10n.goalsNew,
                          onPressed: () => context.push(AppRoutes.goalsNew),
                        ),
                      ],
                    ),
                  ),
                ],
                AsyncData(:final value) => [
                  for (final (code, goals) in value.byCurrency) ...[
                    if (value.byCurrency.length > 1)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
                        child: Semantics(
                          header: true,
                          child: Text(
                            '${value.catalog[code]?.name ?? code} · $code',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: context.moneyMapColors.mutedText,
                            ),
                          ),
                        ),
                      ),
                    for (final goal in goals)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GoalCard(
                          goal: goal,
                          label: value.catalog.labelOf(code),
                        ),
                      ),
                  ],
                ],
                AsyncError(:final error) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    retryKey: const Key('goals_retry'),
                    onRetry: () => ref.invalidate(goalsOverviewProvider),
                  ),
                ],
                _ => const [LoadingBlock()],
              },
            ],
          ),
        ),
      ),
      extendBody: true,
      bottomNavigationBar: const MainNavBar(current: MainTab.goals),
      floatingActionButton: const VoiceFab(),
    );
  }
}
