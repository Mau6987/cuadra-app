import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/demo_overrides.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/data/static_map_repository.dart';

void main() {
  test('MM-184 a normal build asks the API, not the mockup numbers', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(mapApiEnabled, isTrue);
    expect(container.read(mapRepositoryProvider), isA<DioMapRepository>());
  });

  test('the demo keeps the mockup Map', () {
    final container = ProviderContainer(overrides: demoOverrides());
    addTearDown(container.dispose);

    expect(container.read(mapRepositoryProvider), isA<StaticMapRepository>());
  });
}
