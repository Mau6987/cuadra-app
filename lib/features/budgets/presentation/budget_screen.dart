import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/budgets/domain/budget.dart';
import 'package:moneymap_app/features/budgets/presentation/budget_error_text.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_providers.dart';
import 'package:moneymap_app/features/budgets/presentation/widgets/budget_card.dart';

/// The mockup "Presupuesto · Comida": how much of one budget is used
/// against how much of the month went by, its Spending Pace and where it
/// would close (backend spec 009, RF-3, RF-6 and RF-7), with its edit and
/// delete (RF-2).
class BudgetScreen extends ConsumerWidget {
  const BudgetScreen({required this.budgetId, super.key});

  final String budgetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final overview = ref.watch(budgetsOverviewProvider);
    final budget = overview.value?.byId(budgetId);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title:
                  l10n.categoryOrNull(budget?.categoryName) ??
                  l10n.budgetsTitle,
              backKey: const Key('budget_back'),
              action: budget == null
                  ? null
                  : GlassIconButton(
                      key: const Key('budget_edit'),
                      icon: Icons.edit_outlined,
                      tooltip: l10n.budgetsEditTitle,
                      onPressed: () =>
                          context.push(AppRoutes.budgetEdit(budgetId)),
                    ),
            ),
            const SizedBox(height: 16),
            ...switch (overview) {
              AsyncData(:final value) when budget != null => [
                _Usage(
                  budget: budget,
                  label: value.catalog.labelOf(budget.currency),
                ),
                const SizedBox(height: 12),
                _Projection(
                  budget: budget,
                  label: value.catalog.labelOf(budget.currency),
                ),
                const SizedBox(height: 12),
                TextButton.icon(
                  key: const Key('budget_delete'),
                  icon: const Icon(Icons.delete_outline),
                  label: Text(l10n.budgetsDelete),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: () => _delete(context, ref, budget),
                ),
              ],
              AsyncData() => [
                Text(l10n.budgetsNotFound, textAlign: TextAlign.center),
              ],
              AsyncError(:final error) => [
                RetryCard(
                  message: budgetErrorText(l10n, error),
                  onRetry: () => ref.invalidate(budgetsOverviewProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }

  /// RF-2: asks first; the expenses stay.
  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Budget budget,
  ) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n.budgetsDeleteTitle(l10n.category(budget.categoryName)),
        ),
        content: Text(l10n.budgetsDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('budget_delete_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.movementDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await ref.read(budgetActionsProvider.notifier).delete(budget.id);
      router.pop();
    } on ApiException catch (error) {
      messenger.showSnackBar(
        SnackBar(content: Text(budgetErrorText(l10n, error))),
      );
    }
  }
}

class _Usage extends ConsumerWidget {
  const _Usage({required this.budget, required this.label});

  final Budget budget;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final elapsed = budget.monthElapsed(ref.watch(clockProvider)());
    final monthPercent = (elapsed * 100).round();
    return GlassCard(
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: MoneyText(
              budget.spent,
              key: const Key('budget_spent'),
              symbol: label,
              style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w800),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              Text(
                '${l10n.goalsOf} ',
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
              MoneyText(
                budget.amount,
                symbol: label,
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
              Text(
                ' · ${l10n.mapPercent(budget.percentUsed)}',
                key: const Key('budget_percent'),
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Semantics(
            label: l10n.budgetsUsageSemantics(budget.percentUsed, monthPercent),
            excludeSemantics: true,
            child: BudgetBar(
              share: budget.usedShare,
              elapsed: elapsed,
              color: budgetPaceColor(context, budget),
              height: 12,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              BudgetPaceChip(budget: budget),
              Text(
                l10n.budgetsMonthAt(monthPercent),
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.mutedText,
                ),
              ),
            ],
          ),
          if (budget.pace == null && !budget.isOverspent) ...[
            const SizedBox(height: 8),
            Text(
              l10n.budgetsPaceTooEarly,
              key: const Key('budget_pace_early'),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: colors.mutedText),
            ),
          ],
        ],
      ),
    );
  }
}

/// "A este ritmo cerrarías en X. Te quedan Y." with the line of the
/// spending against the ideal pace. Every amount is the API's.
class _Projection extends ConsumerWidget {
  const _Projection({required this.budget, required this.label});

  final Budget budget;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final elapsed = budget.monthElapsed(ref.watch(clockProvider)());
    final spentColor = budgetPaceColor(context, budget);
    final bold = TextStyle(fontWeight: FontWeight.w800, color: spentColor);
    return GlassCard(
      key: const Key('budget_projection'),
      radius: 26,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (budget.pace != null) ...[
                Text('${l10n.budgetsProjectionLead} '),
                MoneyText(budget.projected, symbol: label, style: bold),
                const Text('. '),
              ],
              Text(
                budget.isOverspent
                    ? '${l10n.budgetsOverBy} '
                    : '${l10n.budgetsLeft} ',
              ),
              MoneyText(
                budget.remaining,
                key: const Key('budget_remaining'),
                symbol: label,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: budget.isOverspent ? colors.danger : colors.success,
                ),
              ),
              const Text('.'),
            ],
          ),
          if (budget.pace != null) ...[
            const SizedBox(height: 10),
            Semantics(
              label: l10n.budgetsChartSemantics,
              excludeSemantics: true,
              child: SizedBox(
                height: 120,
                child: CustomPaint(
                  painter: _PacePainter(
                    spent: budget.spent.amount.toDouble(),
                    limit: budget.amount.amount.toDouble(),
                    projected: budget.projected.amount.toDouble(),
                    elapsed: elapsed,
                    spentColor: spentColor,
                    idealColor: colors.success,
                    limitColor: colors.mutedText,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 16,
              children: [
                _Legend(color: spentColor, text: l10n.budgetsChartSpent),
                _Legend(color: colors.success, text: l10n.budgetsChartIdeal),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(width: 14, height: 3, color: color),
      const SizedBox(width: 6),
      Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: context.moneyMapColors.mutedText,
        ),
      ),
    ],
  );
}

/// Only the drawing: the ideal line goes from zero to the limit across the
/// month; the spending reaches what was spent today and, dashed, the API's
/// projection at the close. The doubles never become an amount on screen.
class _PacePainter extends CustomPainter {
  _PacePainter({
    required this.spent,
    required this.limit,
    required this.projected,
    required this.elapsed,
    required this.spentColor,
    required this.idealColor,
    required this.limitColor,
  });

  final double spent;
  final double limit;
  final double projected;
  final double elapsed;
  final Color spentColor;
  final Color idealColor;
  final Color limitColor;

  @override
  void paint(Canvas canvas, Size size) {
    final top = math.max(math.max(limit, projected), spent) * 1.1;
    if (top <= 0) return;
    Offset at(double x, double value) => Offset(
      8 + x * (size.width - 16),
      size.height - 6 - (value / top) * (size.height - 12),
    );
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 2.5;

    // The limit, dashed and thin.
    _dashed(
      canvas,
      at(0, limit),
      at(1, limit),
      line
        ..color = limitColor
        ..strokeWidth = 1.2,
    );
    canvas
      ..drawLine(
        at(0, 0),
        at(1, limit),
        line
          ..color = idealColor
          ..strokeWidth = 2.5,
      )
      ..drawLine(
        at(0, 0),
        at(elapsed, spent),
        line
          ..color = spentColor
          ..strokeWidth = 3,
      );
    _dashed(canvas, at(elapsed, spent), at(1, projected), line);
    final dot = Paint()..color = spentColor;
    canvas
      ..drawCircle(at(elapsed, spent), 5, dot)
      ..drawCircle(at(1, projected), 5, dot);
  }

  void _dashed(Canvas canvas, Offset from, Offset to, Paint paint) {
    final length = (to - from).distance;
    if (length == 0) return;
    final step = (to - from) / length;
    for (var d = 0.0; d < length; d += 12) {
      canvas.drawLine(
        from + step * d,
        from + step * math.min(d + 6, length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_PacePainter old) =>
      old.spent != spent ||
      old.limit != limit ||
      old.projected != projected ||
      old.elapsed != elapsed ||
      old.spentColor != spentColor;
}
