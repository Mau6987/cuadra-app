import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/quick_add/domain/category_order.dart';

/// How many of the latest movements use each category (MM-176), so Quick
/// Add puts the everyday ones first. Without history, or if the call
/// fails, it is empty and the API's order stays.
final FutureProvider<Map<String, int>> categoryUsesProvider =
    FutureProvider.autoDispose<Map<String, int>>((ref) async {
      try {
        final overview = await ref.watch(accountsOverviewProvider.future);
        final page = await ref
            .watch(movementsRepositoryProvider)
            .page(overview.catalog);
        return countUses(page.items.map((m) => m.categoryId));
      } on Exception catch (_) {
        return const {};
      }
    });
