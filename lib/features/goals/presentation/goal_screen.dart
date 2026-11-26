import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/goals/presentation/goal_error_text.dart';
import 'package:moneymap_app/features/goals/presentation/goals_providers.dart';
import 'package:moneymap_app/features/goals/presentation/widgets/contribution_sheet.dart';
import 'package:moneymap_app/features/goals/presentation/widgets/goal_card.dart';
import 'package:moneymap_app/features/goals/presentation/widgets/goal_delete_sheet.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// The mockup "Meta · Fondo": the progress of one goal in a ring, when it
/// is reached at this pace, "Aportar", and its edit and delete (spec 005,
/// RF-2 to RF-8).
class GoalScreen extends ConsumerWidget {
  const GoalScreen({required this.goalId, super.key});

  final String goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(goalsOverviewProvider);
    final goal = overview.value?.byId(goalId);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: goal?.name ?? l10n.navGoals,
              backKey: const Key('goal_back'),
              action: goal == null
                  ? null
                  : GlassIconButton(
                      key: const Key('goal_edit'),
                      icon: Icons.edit_outlined,
                      tooltip: l10n.goalsEditTitle,
                      onPressed: () => context.push(AppRoutes.goalEdit(goalId)),
                    ),
            ),
            const SizedBox(height: 18),
            ...switch (overview) {
              AsyncData(:final value) when goal != null => [
                _Progress(
                  goal: goal,
                  label: value.catalog.labelOf(goal.currency),
                ),
                const SizedBox(height: 12),
                _Forecast(
                  goal: goal,
                  label: value.catalog.labelOf(goal.currency),
                ),
                const SizedBox(height: 12),
                _Stats(goal: goal),
                const SizedBox(height: 18),
                // BUG-049: a goal that is achieved or archived takes no more.
                if (goal.status != GoalStatus.achieved &&
                    goal.status != GoalStatus.archived)
                  PrimaryButton(
                    label: l10n.goalsContribute,
                    buttonKey: const Key('goal_contribute'),
                    onPressed: () => showContributionSheet(
                      context,
                      goal: goal,
                      label: value.catalog.labelOf(goal.currency),
                    ),
                  ),
                // RF-20: what was saved can go back to an account.
                if (goal.saved.amount > Decimal.zero) ...[
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    key: const Key('goal_withdraw'),
                    icon: const Icon(Icons.undo),
                    label: Text(l10n.goalsWithdraw),
                    onPressed: () => showContributionSheet(
                      context,
                      goal: goal,
                      label: value.catalog.labelOf(goal.currency),
                      withdraw: true,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                TextButton.icon(
                  key: const Key('goal_delete'),
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.goalsDelete),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => _delete(
                    context,
                    ref,
                    goal,
                    value.catalog.labelOf(goal.currency),
                  ),
                ),
              ],
              AsyncData() => [
                Text(l10n.goalsNotFound, textAlign: TextAlign.center),
              ],
              AsyncError(:final error) => [
                RetryCard(
                  message: goalErrorText(l10n, error),
                  onRetry: () => ref.invalidate(goalsOverviewProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  /// RF-8: asks first; the account movements stay. A goal with saved money
  /// sends it back to an account before it is deleted (BUG-055).
  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Goal goal,
    String label,
  ) async {
    final router = GoRouter.of(context);
    if (goal.saved.amount > Decimal.zero) {
      final deleted = await showGoalDeleteSheet(
        context,
        goal: goal,
        label: label,
      );
      if (deleted && context.mounted) router.pop();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.goalsDeleteTitle(goal.name)),
        content: Text(l10n.goalsDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('goal_delete_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.movementDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(goalActionsProvider.notifier).delete(goal.id);
      router.pop();
    } on ApiException catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text(goalErrorText(l10n, error))),
      );
    }
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.goal, required this.label});

  final Goal goal;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final high = goal.priority <= 2;
    return GlassCard(
      child: Row(
        children: [
          GoalRing(
            goal: goal,
            size: 104,
            stroke: 12,
            child: Text(
              '${goal.progressPercent}%',
              key: const Key('goal_percent'),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: MoneyText(
                    goal.saved,
                    symbol: label,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Wrap(
                  children: [
                    Text(
                      '${l10n.goalsOf} ',
                      style: TextStyle(color: colors.mutedText),
                    ),
                    MoneyText(
                      goal.target,
                      symbol: label,
                      style: TextStyle(color: colors.mutedText),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (high ? colors.danger : colors.mutedText).withValues(
                      alpha: 0.16,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    goal.status == GoalStatus.achieved
                        ? l10n.goalsAchieved
                        : goalPriorityLabel(l10n, goal.priority),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: high ? Theme.of(context).colorScheme.error : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Goal Forecast (spec 005, RF-5 to RF-7): when it is reached at this
/// pace, as the API estimates it, or why there is no date yet. Under it
/// (RF-23), how much to contribute each savings period to reach the date.
class _Forecast extends ConsumerWidget {
  const _Forecast({required this.goal, required this.label});

  final Goal goal;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final estimated = goal.estimatedCompletion;
    final late = goal.isLate(ref.watch(clockProvider)());
    final text = goal.status == GoalStatus.achieved
        ? l10n.goalsReached
        : estimated == null
        ? goal.saved.amount > Decimal.zero
              ? l10n.goalsForecastTooFar
              : l10n.goalsForecastNone
        : late
        ? l10n.goalsForecastLate(goalMonth(context, estimated))
        : l10n.goalsForecast(goal.name, goalMonth(context, estimated));
    final suggested = goal.suggestedContribution;
    final hidden = ref.watch(amountsHiddenProvider);
    return Container(
      key: const Key('goal_forecast'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.moneyMapColors.cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.outlined_flag, color: scheme.primary, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: scheme.primary,
                  ),
                ),
                if (suggested != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.goalsSuggested(
                      hidden
                          ? l10n.moneyHidden
                          : MoneyFormat.withSymbol(
                              suggested,
                              label,
                              dropZeroDecimals: true,
                            ),
                      goal.periodType.api,
                    ),
                    key: const Key('goal_suggested'),
                    style: TextStyle(color: scheme.primary),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The three boxes under the forecast: target date, estimated date and
/// the months left to it.
class _Stats extends ConsumerWidget {
  const _Stats({required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final today = ref.watch(clockProvider)();
    final estimated = goal.estimatedCompletion;
    final months = estimated == null
        ? null
        : (estimated.year - today.year) * 12 + estimated.month - today.month;
    String short(DateTime? d) {
      if (d == null) return l10n.goalsNoDate;
      final locale = Localizations.localeOf(context).toLanguageTag();
      final text = DateFormat('MMM yy', locale).format(d).replaceAll('.', '');
      return '${text[0].toUpperCase()}${text.substring(1)}';
    }

    String target(DateTime? d) {
      if (d == null) return l10n.goalsNoDate;
      return MaterialLocalizations.of(context).formatMediumDate(d);
    }

    final boxes = [
      (l10n.goalsDate, target(goal.targetDate)),
      (l10n.goalsEstimated, short(estimated)),
      (
        l10n.goalsLeft,
        months == null || months < 0 ? '—' : l10n.goalsMonths(months),
      ),
    ];
    return Row(
      children: [
        for (final (i, (title, value)) in boxes.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GlassCard(
              radius: 20,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              child: Column(
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 11, color: colors.mutedText),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
