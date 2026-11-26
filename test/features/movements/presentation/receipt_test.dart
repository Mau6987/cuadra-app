import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/movements/data/demo_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/goal_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart';

import '../../../helpers/app_harness.dart';
import '../../map/fake_map_repository.dart';

/// A 1×1 PNG: the smallest photo that decodes.
final Uint8List _photo = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNkYAAAAAYAAjCB0C8'
  'AAAAASUVORK5CYII=',
);

void main() {
  late DemoMovementsRepository movements;
  late AppHarness app;
  final picked = <ImageSource>[];

  setUp(() {
    picked.clear();
    movements = DemoMovementsRepository();
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        categoriesRepositoryProvider.overrideWithValue(
          DemoCategoriesRepository(),
        ),
        movementsRepositoryProvider.overrideWithValue(movements),
        goalMovementsRepositoryProvider.overrideWithValue(
          DemoGoalMovementsRepository(),
        ),
        mapRepositoryProvider.overrideWithValue(FakeMapRepository()),
        receiptPickerProvider.overrideWithValue((source) async {
          picked.add(source);
          return Uint8List.fromList(_photo);
        }),
      ],
    )..now = DateTime(2026, 10, 18, 12);
  });
  tearDown(() => app.dispose());

  testWidgets('spec 014 attaches, keeps on edit and removes the receipt', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.movements);
    await tapVisible(tester, find.byKey(const Key('movement_m1')));

    await tapVisible(tester, find.byKey(const Key('receipt_attach')));
    await tapVisible(tester, find.byKey(const Key('receipt_gallery')));

    expect(picked, [ImageSource.gallery]);
    expect(movements.receipts['m1'], _photo);
    expect(find.text('Comprobante guardado'), findsOneWidget);
    expect(find.byKey(const Key('receipt_photo')), findsOneWidget);

    // Saving an edit keeps the photo: the PATCH answers without it.
    await tester.enterText(
      find.byKey(const Key('movement_description')),
      'Almuerzo con equipo',
    );
    await tapVisible(tester, find.byKey(const Key('movement_save')));
    await tapVisible(tester, find.byKey(const Key('movement_m1')));
    expect(find.byKey(const Key('receipt_photo')), findsOneWidget);

    await tapVisible(tester, find.byKey(const Key('receipt_remove')));

    expect(movements.receipts, isEmpty);
    expect(find.text('Comprobante quitado'), findsOneWidget);
    expect(find.byKey(const Key('receipt_attach')), findsOneWidget);
  });

  testWidgets('spec 014 shows the photo in full and the camera is offered', (
    tester,
  ) async {
    movements.receipts['m1'] = Uint8List.fromList(_photo);
    movements.rows[0] = {...movements.rows[0], 'has_receipt': true};
    await app.pump(tester, location: AppRoutes.movement('m1'));

    await tapVisible(tester, find.byKey(const Key('receipt_photo')));
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tapVisible(tester, find.byKey(const Key('receipt_close')));

    await tapVisible(tester, find.byKey(const Key('receipt_replace')));
    await tapVisible(tester, find.byKey(const Key('receipt_camera')));
    expect(picked, [ImageSource.camera]);
  });

  testWidgets('spec 014 an income takes no receipt', (tester) async {
    await app.pump(tester, location: AppRoutes.movement('m3'));

    expect(find.byKey(const Key('movement_save')), findsOneWidget);
    expect(find.byKey(const Key('receipt_section')), findsNothing);
  });

  testWidgets('spec 014 renders without overflow at 200 % text', (
    tester,
  ) async {
    movements.receipts['m1'] = Uint8List.fromList(_photo);
    movements.rows[0] = {...movements.rows[0], 'has_receipt': true};
    await app.pump(tester, location: AppRoutes.movement('m1'), textScale: 2);
    expect(tester.takeException(), isNull);
  });
}
