import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/features/money_flow/data/money_flow_repository.dart';
import 'package:moneymap_app/features/money_flow/domain/money_flow.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

/// One currency and the month asked (null: the current period).
typedef MoneyFlowKey = (CurrencyInfo, DateTime?);

final FutureProviderFamily<MoneyFlowReport, MoneyFlowKey>
moneyFlowReportProvider = FutureProvider.autoDispose
    .family<MoneyFlowReport, MoneyFlowKey>(
      (ref, key) =>
          ref.watch(moneyFlowRepositoryProvider).report(key.$1, month: key.$2),
      retry: _userRetries,
    );

final FutureProviderFamily<
  List<MoneyFlowCategory>,
  (MoneyFlowGroup, MoneyFlowKey)
>
moneyFlowCategoriesProvider = FutureProvider.autoDispose
    .family<List<MoneyFlowCategory>, (MoneyFlowGroup, MoneyFlowKey)>(
      (ref, key) => ref
          .watch(moneyFlowRepositoryProvider)
          .categories(key.$1, key.$2.$1, month: key.$2.$2),
      retry: _userRetries,
    );
