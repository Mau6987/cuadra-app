import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/goals/domain/goal.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';

/// The goals with the catalog that labels their amounts.
@immutable
class GoalsOverview {
  const GoalsOverview({required this.catalog, required this.goals});

  final CurrencyCatalog catalog;
  final List<Goal> goals;

  /// One group per currency with goals, the main one first. Never a total
  /// that adds currencies (spec 005, RF-9).
  List<(String, List<Goal>)> get byCurrency {
    final codes = goals.map((g) => g.currency).toSet();
    final ordered = [
      ...catalog.pickerOrder.map((c) => c.code).where(codes.contains),
      ...codes.where((c) => catalog.pickerOrder.every((p) => p.code != c)),
    ];
    return [
      for (final code in ordered)
        (code, goals.where((g) => g.currency == code).toList()),
    ];
  }

  Goal? byId(String id) => goals.where((g) => g.id == id).firstOrNull;
}

final FutureProvider<GoalsOverview> goalsOverviewProvider =
    FutureProvider.autoDispose<GoalsOverview>((ref) async {
      final catalog = (await ref.watch(accountsOverviewProvider.future))
          .catalog;
      return GoalsOverview(
        catalog: catalog,
        goals: await ref.watch(goalsRepositoryProvider).goals(catalog),
      );
    }, retry: (retryCount, error) => null);

/// The writes of the goals screens. After each one the list asks again,
/// and so does the Map, whose balance and Safe to Spend move with the
/// contributions (spec 003, RF-7).
class GoalActions extends Notifier<void> {
  @override
  void build() {}

  GoalsRepository get _repository => ref.read(goalsRepositoryProvider);

  Future<void> create(GoalDraft draft) => _then(_repository.create(draft));

  Future<void> edit(String id, GoalDraft draft) =>
      _then(_repository.update(id, draft));

  Future<void> delete(String id) => _then(_repository.delete(id));

  /// Into the goal from [accountId], or back to it when [withdraw]
  /// (spec 005, RF-20 and RF-21).
  Future<void> move(
    Goal goal,
    Money amount, {
    required String accountId,
    required bool withdraw,
    required DateTime on,
    required String idempotencyKey,
  }) async {
    await _then(
      (withdraw ? _repository.withdraw : _repository.contribute)(
        goal.id,
        amount,
        accountId: accountId,
        on: on,
        idempotencyKey: idempotencyKey,
      ),
    );
    // The account's balance changed too.
    ref.invalidate(accountsOverviewProvider);
  }

  Future<void> _then(Future<void> write) async {
    await write;
    ref.invalidate(goalsOverviewProvider);
    refreshMap(ref);
  }
}

final NotifierProvider<GoalActions, void> goalActionsProvider =
    NotifierProvider<GoalActions, void>(GoalActions.new);
