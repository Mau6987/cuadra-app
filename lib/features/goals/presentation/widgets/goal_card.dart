import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';

/// The words of a priority as the mockup shows them: Alta (1 and 2),
/// Media (3) or Baja (4 and 5).
String goalPriorityLabel(AppLocalizations l10n, int priority) =>
    switch (priority) {
      <= 2 => l10n.goalsPriority2,
      >= 4 => l10n.goalsPriority4,
      _ => l10n.goalsPriority3,
    };

/// "Marzo 2027": a month with its year, capitalized as in the mockup.
String goalMonth(BuildContext context, DateTime month) {
  final locale = Localizations.localeOf(context).toLanguageTag();
  final text = DateFormat('MMMM y', locale).format(month);
  return '${text[0].toUpperCase()}${text.substring(1)}';
}

/// The mockup's `.ring`: the progress as an arc of the accent, green when
/// the goal is reached, with [child] in the middle.
class GoalRing extends StatelessWidget {
  const GoalRing({
    required this.goal,
    required this.size,
    required this.child,
    this.stroke = 7,
    super.key,
  });

  final Goal goal;
  final double size;
  final double stroke;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    final accent = goal.status == GoalStatus.achieved
        ? colors.success
        : Theme.of(context).colorScheme.primary;
    return Semantics(
      label: AppLocalizations.of(context).goalsProgress(goal.progressPercent),
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox.expand(
              child: CircularProgressIndicator(
                value: goal.progressPercent / 100,
                strokeWidth: stroke,
                strokeCap: StrokeCap.round,
                color: accent,
                backgroundColor: accent.withValues(alpha: 0.14),
              ),
            ),
            ExcludeSemantics(child: child),
          ],
        ),
      ),
    );
  }
}

/// One goal of the list (mockup "Metas"): its ring, the name, "saved /
/// target", when it is reached at this pace (or its target date) and the
/// percentage in the accent.
class GoalCard extends StatelessWidget {
  const GoalCard({required this.goal, required this.label, super.key});

  final Goal goal;
  final String label;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final accent = Theme.of(context).colorScheme.primary;
    final achieved = goal.status == GoalStatus.achieved;
    final when = goal.estimatedCompletion ?? goal.targetDate;
    final meta = [
      if (achieved) l10n.goalsAchieved,
      if (goal.status == GoalStatus.paused) l10n.goalsPaused,
      if (!achieved && when != null) goalMonth(context, when),
      goalPriorityLabel(l10n, goal.priority),
    ].join(' · ');
    return GlassCard(
      key: Key('goal_${goal.id}'),
      radius: 26,
      padding: const EdgeInsets.fromLTRB(14, 14, 18, 14),
      onTap: () => context.push(AppRoutes.goal(goal.id)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GoalRing(
            goal: goal,
            size: 64,
            child: Icon(
              achieved ? Icons.check_rounded : Icons.flag_outlined,
              size: 22,
              color: achieved ? colors.success : accent,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  goal.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Wrap(
                  children: [
                    MoneyText(
                      goal.saved,
                      symbol: label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.mutedText,
                      ),
                    ),
                    Text(
                      ' / ',
                      style: TextStyle(fontSize: 12, color: colors.mutedText),
                    ),
                    MoneyText(
                      goal.target,
                      symbol: label,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.mutedText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.outlined_flag, size: 12, color: accent),
                    const SizedBox(width: 5),
                    Expanded(
                      child: Text(
                        meta,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${goal.progressPercent}%',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: achieved ? colors.onSuccessContainer : accent,
            ),
          ),
        ],
      ),
    );
  }
}
