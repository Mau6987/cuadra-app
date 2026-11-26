import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/map/presentation/map_providers.dart';
import 'package:moneymap_app/features/notifications/presentation/inbox_controller.dart';

/// After a movement, an account or a goal changes, the Map asks the API
/// again (spec 003, RF-7; spec 004, RF-9). Each currency's numbers are
/// keyed by an equal currency, so invalidating the list alone is not
/// enough.
void refreshMap(Ref ref) => ref
  ..invalidate(mapCurrenciesProvider)
  ..invalidate(mapOverviewProvider)
  ..invalidate(mapAccountsProvider)
  ..invalidate(mapMoneyFlowProvider)
  ..invalidate(mapForecastProvider)
  ..invalidate(mapSetupProvider)
  ..invalidate(unreadNoticesProvider);
