import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/forecast/domain/forecast.dart';

/// No automatic retries: a failure shows its error and the user retries.
Duration? _userRetries(int retryCount, Object error) => null;

/// A currency code and its decimals.
typedef ForecastKey = (String, int);

final FutureProviderFamily<Forecast, ForecastKey> forecastProvider =
    FutureProvider.autoDispose.family<Forecast, ForecastKey>(
      (ref, key) => ref
          .watch(forecastRepositoryProvider)
          .forecast(key.$1, decimals: key.$2),
      retry: _userRetries,
    );
