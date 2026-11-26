import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/money_story/data/money_story_repository.dart';
import 'package:moneymap_app/features/money_story/domain/money_story.dart';

/// The last closed month with the catalog that labels its amounts.
@immutable
class MoneyStoryOverview {
  const MoneyStoryOverview({required this.catalog, required this.month});

  final CurrencyCatalog catalog;
  final MoneyStoryMonth month;

  /// One story per currency, the main one first (spec 006, RF-6).
  List<MoneyStory> get stories => month.ordered(catalog);
}

final FutureProvider<MoneyStoryOverview> moneyStoryProvider =
    FutureProvider.autoDispose<MoneyStoryOverview>((ref) async {
      final catalog = (await ref.watch(accountsOverviewProvider.future))
          .catalog;
      return MoneyStoryOverview(
        catalog: catalog,
        month: await ref.watch(moneyStoryRepositoryProvider).latest(catalog),
      );
    }, retry: (retryCount, error) => null);
