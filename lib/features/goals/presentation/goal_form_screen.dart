import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/accounts/presentation/widgets/currency_picker.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/billing/presentation/widgets/plan_gate.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/goals/presentation/goal_error_text.dart';
import 'package:moneymap_app/features/goals/presentation/goals_providers.dart';
import 'package:moneymap_app/features/goals/presentation/widgets/goal_card.dart';

/// The mockup "Nueva meta", or the edit of [goalId] (spec 005, RF-1 and
/// RF-8): name, target, currency, target date and priority. The currency is
/// chosen once: the contributions go in it.
class GoalFormScreen extends ConsumerStatefulWidget {
  const GoalFormScreen({this.goalId, super.key});

  final String? goalId;

  @override
  ConsumerState<GoalFormScreen> createState() => _GoalFormScreenState();
}

class _GoalFormScreenState extends ConsumerState<GoalFormScreen> {
  bool _filled = false;
  String _name = '';
  String _target = '';
  CurrencyInfo? _currency;
  DateTime? _date;
  int _priority = defaultGoalPriority;
  bool _submitted = false;
  bool _saving = false;
  String? _errorCode;

  void _fill(GoalsOverview overview) {
    if (_filled) return;
    _filled = true;
    final goal = widget.goalId == null ? null : overview.byId(widget.goalId!);
    _currency = goal == null
        ? overview.catalog.main
        : overview.catalog[goal.currency];
    if (goal == null) return;
    _name = goal.name;
    _target = MoneyFormat.number(goal.target);
    _date = goal.targetDate;
    _priority = goal.priority;
  }

  Future<void> _save() async {
    final currency = _currency!;
    final target = parseGoalTarget(_target, decimals: currency.decimals);
    setState(() => _submitted = true);
    // BUG-006: "🏠" or "-" alone is not a name.
    if (!NameRules.hasText(_name) || target == null) return;
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    final draft = GoalDraft(
      name: _name.trim(),
      target: Money(target, currency.code, decimals: currency.decimals),
      targetDate: _date,
      priority: _priority,
    );
    final actions = ref.read(goalActionsProvider.notifier);
    try {
      await (widget.goalId == null
          ? actions.create(draft)
          : actions.edit(widget.goalId!, draft));
      if (mounted) context.pop();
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
    final overview = ref.watch(goalsOverviewProvider);
    if (overview case AsyncData(:final value)) _fill(value);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: widget.goalId == null
                    ? l10n.goalsNewTitle
                    : l10n.goalsEditTitle,
                backKey: const Key('goal_form_back'),
              ),
              const SizedBox(height: 16),
              // MM-187: at the plan's limit of goals, the way to Planes
              // instead of a form the API would refuse.
              PlanGate(
                featureKey: 'goals.active',
                enabled: widget.goalId == null,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ...switch (overview) {
                      AsyncData(:final value) => _fields(context, value),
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
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _fields(BuildContext context, GoalsOverview overview) {
    final l10n = AppLocalizations.of(context);
    final currency = _currency!;
    final targetValid =
        parseGoalTarget(_target, decimals: currency.decimals) != null;
    final today = ref.watch(clockProvider)();
    // BUG-030: another goal already has this name; the API refuses it too.
    final taken = overview.goals.any(
      (g) =>
          g.id != widget.goalId &&
          g.name.trim().toLowerCase() == _name.trim().toLowerCase(),
    );
    return [
      GlassCard(
        radius: 26,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: l10n.goalsName,
              child: TextFormField(
                key: const Key('goal_form_name'),
                initialValue: _name,
                maxLength: 80,
                onChanged: (v) => setState(() => _name = v),
                decoration: InputDecoration(
                  counterText: '',
                  hintText: l10n.goalsNameHint,
                  errorText: taken
                      ? l10n.goalsErrorNameTaken
                      : _submitted && _name.trim().isEmpty
                      ? l10n.goalsErrorName
                      : _submitted && !NameRules.hasText(_name)
                      ? l10n.nameNeedsText
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.goalsTarget,
              child: AmountField(
                fieldKey: const Key('goal_form_target'),
                value: _target,
                symbol: overview.catalog.labelOf(currency.code),
                decimals: currency.decimals,
                label: l10n.goalsTarget,
                onChanged: (v) => setState(() => _target = v),
                errorText: _submitted && !targetValid
                    ? l10n.onboardingAmountZero
                    : null,
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.accountsCurrency,
              child: OutlinedButton(
                key: const Key('goal_form_currency'),
                // The currency of an existing goal never changes.
                onPressed: widget.goalId != null
                    ? null
                    : () async {
                        final picked = await pickCurrency(
                          context,
                          overview.catalog.mine,
                          selected: currency.code,
                        );
                        if (picked != null) setState(() => _currency = picked);
                      },
                child: Text('${currency.code} · ${currency.name}'),
              ),
            ),
            const SizedBox(height: 14),
            LabeledField(
              label: l10n.goalsDate,
              child: OutlinedButton.icon(
                key: const Key('goal_form_date'),
                icon: const Icon(Icons.calendar_today_outlined, size: 16),
                label: Text(
                  _date == null
                      ? l10n.goalsNoDate
                      : MaterialLocalizations.of(context)
                            .formatMediumDate(_date!),
                ),
                onPressed: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _date ?? today,
                    firstDate: today,
                    lastDate: DateTime(today.year + 30),
                  );
                  if (picked != null) setState(() => _date = picked);
                },
              ),
            ),
            const SizedBox(height: 14),
            // Mockup "Nueva meta": Alta · Media · Baja. A goal saved with 2
            // or 4 keeps it until the user picks another.
            SegmentedChoice<int>(
              label: l10n.goalsPriority,
              options: [
                for (final p in goalPriorities)
                  SegmentOption(p, goalPriorityLabel(l10n, p)),
              ],
              selected: goalPriorityLevel(_priority),
              onChanged: (p) => setState(() => _priority = p),
            ),
          ],
        ),
      ),
      if (_errorCode != null) ...[
        const SizedBox(height: 12),
        InlineMessage(
          goalErrorText(l10n, ApiException(_errorCode!)),
          key: const Key('goal_form_error'),
        ),
      ],
      const SizedBox(height: 22),
      PrimaryButton(
        label: widget.goalId == null ? l10n.goalsCreate : l10n.goalsSave,
        buttonKey: const Key('goal_form_save'),
        busy: _saving,
        onPressed: _saving || taken ? null : _save,
      ),
    ];
  }
}
