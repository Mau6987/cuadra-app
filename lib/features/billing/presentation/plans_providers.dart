import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/billing/data/plans_repository.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

/// The plans and the user's own, loaded together for "Planes".
final FutureProvider<(List<Plan>, MyPlan)> plansProvider =
    FutureProvider.autoDispose<(List<Plan>, MyPlan)>((ref) async {
      final repository = ref.watch(plansRepositoryProvider);
      return await (repository.plans(), repository.myPlan()).wait;
    }, retry: _userRetries);

/// The user's plan and how much of it is used (MM-187), for the screens
/// that create something limited. autoDispose: each one asks it fresh.
final FutureProvider<MyPlan> myPlanProvider =
    FutureProvider.autoDispose<MyPlan>(
      (ref) => ref.watch(plansRepositoryProvider).myPlan(),
      retry: _userRetries,
    );
