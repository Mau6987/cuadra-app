import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/features/what_if/data/what_if_repository.dart';
import 'package:moneymap_app/features/what_if/domain/what_if_base.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

/// What the simulator asks the API: a currency, a period and, optionally, one
/// account. The decimals travel with it so the amounts are read exactly.
@immutable
class WhatIfQuery {
  const WhatIfQuery({
    required this.currency,
    required this.period,
    required this.accountId,
    required this.decimals,
  });

  final String currency;
  final WhatIfPeriod period;
  final String? accountId;
  final int decimals;

  @override
  bool operator ==(Object other) =>
      other is WhatIfQuery &&
      other.currency == currency &&
      other.period == period &&
      other.accountId == accountId &&
      other.decimals == decimals;

  @override
  int get hashCode => Object.hash(currency, period, accountId, decimals);
}

/// `GET /v1/what-if/baseline` (spec 009, RF-20 to RF-23). It changes with the
/// period, the currency and the account; the sliders start from it.
final FutureProviderFamily<WhatIfBase, WhatIfQuery> whatIfBaseProvider =
    FutureProvider.autoDispose.family<WhatIfBase, WhatIfQuery>(
      (ref, query) => ref
          .watch(whatIfRepositoryProvider)
          .baseline(
            currency: query.currency,
            period: query.period,
            accountId: query.accountId,
            decimals: query.decimals,
          ),
      retry: _userRetries,
    );
