import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

final FutureProvider<List<TransactionCategory>> categoriesProvider =
    FutureProvider.autoDispose<List<TransactionCategory>>(
      (ref) => ref.watch(categoriesRepositoryProvider).categories(),
      retry: _userRetries,
    );
