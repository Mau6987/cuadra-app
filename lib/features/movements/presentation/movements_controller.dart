import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';
import 'package:moneymap_app/features/movements/data/goal_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/financial_period.dart';
import 'package:moneymap_app/features/movements/domain/goal_movement.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/domain/movements_query.dart';

/// The history loaded so far, page by page.
@immutable
class MovementsList {
  const MovementsList({
    required this.catalog,
    required this.items,
    this.nextCursor,
    this.loadingMore = false,
    this.loadMoreError,
  });

  final CurrencyCatalog catalog;
  final List<Movement> items;
  final String? nextCursor;
  final bool loadingMore;
  final String? loadMoreError;

  bool get hasMore => nextCursor != null;

  Movement? byId(String id) => items.where((m) => m.id == id).firstOrNull;

  MovementsList copyWith({
    List<Movement>? items,
    String? nextCursor,
    bool clearCursor = false,
    bool? loadingMore,
    String? loadMoreError,
    bool clearError = false,
  }) => MovementsList(
    catalog: catalog,
    items: items ?? this.items,
    nextCursor: clearCursor ? null : nextCursor ?? this.nextCursor,
    loadingMore: loadingMore ?? this.loadingMore,
    loadMoreError: clearError ? null : loadMoreError ?? this.loadMoreError,
  );
}

/// The current financial period, from the main currency's Safe to Spend.
/// Null without accounts or if it cannot be read: the sheet then offers
/// only months and ranges.
final FutureProvider<FinancialPeriod?> currentPeriodProvider =
    FutureProvider.autoDispose<FinancialPeriod?>((ref) async {
      try {
        final currencies = await ref.watch(mapCurrenciesProvider.future);
        if (currencies.isEmpty) return null;
        final sts = await ref
            .watch(mapRepositoryProvider)
            .safeToSpend(currencies.first);
        return FinancialPeriod(
          start: sts.periodStartsOn,
          end: sts.periodEndsOn,
        );
      } on ApiException {
        return null;
      }
    }, retry: (retryCount, error) => null);

/// What the history asks the API for: dates, search, category and
/// account (mockup "Filtros"). Each change asks again from the first page.
class MovementsQueryNotifier extends Notifier<MovementsQuery> {
  @override
  MovementsQuery build() => const MovementsQuery();

  // A method reads as an action of the screen, as the kind filter below.
  // ignore: use_setters_to_change_properties
  void apply(MovementsQuery query) => state = query;
}

final movementsQueryProvider =
    NotifierProvider<MovementsQueryNotifier, MovementsQuery>(
      MovementsQueryNotifier.new,
    );

/// "Todo", "Gastos", "Ingresos" or "Transferencias" (null is "Todo"): a
/// view of what is loaded, without asking again.
class MovementsKindFilter extends Notifier<MovementKind?> {
  @override
  MovementKind? build() => null;

  // Same as the account filter: a method reads as an action of the screen.
  // ignore: use_setters_to_change_properties
  void select(MovementKind? kind) => state = kind;
}

final movementsKindFilterProvider =
    NotifierProvider<MovementsKindFilter, MovementKind?>(
      MovementsKindFilter.new,
    );

class MovementsController extends AsyncNotifier<MovementsList> {
  @override
  Future<MovementsList> build() async {
    // Watching the accounts also brings the history back after Quick Add.
    final overview = await ref.watch(accountsOverviewProvider.future);
    final query = ref.watch(movementsQueryProvider);
    final page = await ref
        .read(movementsRepositoryProvider)
        .page(overview.catalog, query: query);
    return MovementsList(
      catalog: overview.catalog,
      items: page.items,
      nextCursor: page.nextCursor,
    );
  }

  /// The next page, after the last one; a failure keeps what is loaded.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.loadingMore) return;
    state = AsyncData(current.copyWith(loadingMore: true, clearError: true));
    try {
      final page = await ref
          .read(movementsRepositoryProvider)
          .page(
            current.catalog,
            query: ref.read(movementsQueryProvider),
            cursor: current.nextCursor,
          );
      state = AsyncData(
        current.copyWith(
          items: [...current.items, ...page.items],
          nextCursor: page.nextCursor,
          clearCursor: page.nextCursor == null,
          loadingMore: false,
        ),
      );
    } on ApiException catch (error) {
      state = AsyncData(
        current.copyWith(loadingMore: false, loadMoreError: error.code),
      );
    }
  }

  /// Saves the changes of one movement and puts it back in its place.
  Future<void> saveChanges(String id, MovementChanges changes) async {
    final current = state.requireValue;
    if (changes.isEmpty) return;
    final updated = await ref
        .read(movementsRepositoryProvider)
        .update(id, changes, current.catalog);
    // The edit answers without `has_receipt`: it keeps its own.
    _replace(updated.withReceipt(hasReceipt: current.byId(id)!.hasReceipt));
    _refreshBalances();
  }

  /// Backend spec 014: the receipt was attached or removed.
  void markReceipt(String id, {required bool hasReceipt}) => _replace(
    state.requireValue.byId(id)!.withReceipt(hasReceipt: hasReceipt),
  );

  void _replace(Movement updated) {
    final current = state.requireValue;
    state = AsyncData(
      current.copyWith(
        items: [
          for (final m in current.items)
            if (m.id == updated.id) updated else m,
        ],
      ),
    );
  }

  Future<void> delete(String id) async {
    await ref.read(movementsRepositoryProvider).delete(id);
    final current = state.requireValue;
    state = AsyncData(
      current.copyWith(items: current.items.where((m) => m.id != id).toList()),
    );
    _refreshBalances();
  }

  /// The balances moved: the accounts and the Map ask again, and with the
  /// accounts the history comes back from its first page.
  void _refreshBalances() {
    ref.invalidate(accountsOverviewProvider);
    refreshMap(ref);
  }
}

final AsyncNotifierProvider<MovementsController, MovementsList>
movementsControllerProvider =
    AsyncNotifierProvider.autoDispose<MovementsController, MovementsList>(
      MovementsController.new,
      retry: (retryCount, error) => null,
    );

/// REQ-056: "Metas" shows the goals' contributions and withdrawals, another
/// list of the API, instead of the history. Picking another chip turns it off.
class MovementsGoalsFilter extends Notifier<bool> {
  @override
  bool build() => false;

  void show() => state = true;

  void hide() => state = false;
}

final movementsGoalsFilterProvider =
    NotifierProvider<MovementsGoalsFilter, bool>(MovementsGoalsFilter.new);

/// The contributions and withdrawals loaded so far, with the next page.
class GoalMovementsList {
  const GoalMovementsList({
    required this.items,
    this.nextCursor,
    this.loadingMore = false,
    this.loadMoreError,
  });

  final List<GoalMovement> items;
  final String? nextCursor;
  final bool loadingMore;
  final String? loadMoreError;

  bool get hasMore => nextCursor != null;
}

/// REQ-056: the "Metas" list, with the account and dates of the filters.
class GoalMovementsController extends AsyncNotifier<GoalMovementsList> {
  CurrencyCatalog? _catalog;

  @override
  Future<GoalMovementsList> build() async {
    // Watching the accounts brings the list back after a contribution.
    final overview = await ref.watch(accountsOverviewProvider.future);
    final query = ref.watch(movementsQueryProvider);
    _catalog = overview.catalog;
    final page = await ref
        .read(goalMovementsRepositoryProvider)
        .page(overview.catalog, query: query);
    return GoalMovementsList(items: page.items, nextCursor: page.nextCursor);
  }

  /// The next page, after the last one; a failure keeps what is loaded.
  Future<void> loadMore() async {
    final current = state.value;
    final catalog = _catalog;
    if (current == null ||
        catalog == null ||
        !current.hasMore ||
        current.loadingMore) {
      return;
    }
    state = AsyncData(
      GoalMovementsList(
        items: current.items,
        nextCursor: current.nextCursor,
        loadingMore: true,
      ),
    );
    try {
      final page = await ref
          .read(goalMovementsRepositoryProvider)
          .page(
            catalog,
            query: ref.read(movementsQueryProvider),
            cursor: current.nextCursor,
          );
      state = AsyncData(
        GoalMovementsList(
          items: [...current.items, ...page.items],
          nextCursor: page.nextCursor,
        ),
      );
    } on ApiException catch (error) {
      state = AsyncData(
        GoalMovementsList(
          items: current.items,
          nextCursor: current.nextCursor,
          loadMoreError: error.code,
        ),
      );
    }
  }
}

final AsyncNotifierProvider<GoalMovementsController, GoalMovementsList>
goalMovementsControllerProvider =
    AsyncNotifierProvider.autoDispose<
      GoalMovementsController,
      GoalMovementsList
    >(GoalMovementsController.new, retry: (retryCount, error) => null);
