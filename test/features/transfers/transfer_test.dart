import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/transfers/data/transfers_repository.dart';
import 'package:moneymap_app/features/transfers/domain/new_transfer.dart';
import 'package:moneymap_app/features/transfers/presentation/transfer_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

class _FakeTransfers implements TransfersRepository {
  final registered = <(NewTransfer, String)>[];
  String? nextError;

  @override
  Future<void> register(
    NewTransfer transfer, {
    required String idempotencyKey,
  }) async {
    registered.add((transfer, idempotencyKey));
    final code = nextError;
    nextError = null;
    if (code != null) throw ApiException(code);
  }
}

void main() {
  test('a transfer goes with both accounts, no category and its key', () async {
    final adapter = RoutedStubAdapter({
      'POST /v1/transactions': (201, <String, dynamic>{}),
    });

    await DioTransfersRepository(stubDio(adapter)).register(
      NewTransfer(
        fromAccountId: 'a',
        toAccountId: 'b',
        amount: Money(Decimal.parse('150.5'), 'BOB'),
        occurredOn: DateTime(2026, 10, 15),
      ),
      idempotencyKey: 'k1',
    );

    final request = adapter.requests.single;
    expect(request.headers['Idempotency-Key'], 'k1');
    expect(request.data, {
      'kind': 'transfer',
      'account_id': 'a',
      'transfer_account_id': 'b',
      'amount': '150.50',
      'occurred_on': '2026-10-15',
      'source': 'manual',
    });
  });

  group('screen', () {
    late _FakeTransfers transfers;
    late AppHarness app;

    setUp(() {
      transfers = _FakeTransfers();
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          transfersRepositoryProvider.overrideWithValue(transfers),
        ],
      );
    });
    tearDown(() => app.dispose());

    Future<void> typeKeys(WidgetTester tester, String keys) async {
      for (final char in keys.split('')) {
        await tapVisible(
          tester,
          find.byKey(Key(char == ',' ? 'keypad_comma' : 'keypad_$char')),
        );
      }
    }

    bool saveEnabled(WidgetTester tester) =>
        isEnabled(tester, const Key('transfer_save'));

    testWidgets('RF-7 offers only the other accounts of the same currency', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.transfer);

      // The default account (Efectivo, BOB) is the origin.
      expect(find.byKey(const Key('transfer_to_demo-bnb')), findsOneWidget);
      expect(find.byKey(const Key('transfer_to_demo-usd')), findsNothing);
      expect(find.byKey(const Key('transfer_to_demo-cash')), findsNothing);
    });

    testWidgets('RF-7 without another account in that currency it says so', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.transfer);
      await tapVisible(tester, find.byKey(const Key('transfer_from_demo-usd')));

      expect(find.text('No tienes otra cuenta en USD'), findsOneWidget);
      expect(find.byKey(const Key('transfer_new_account')), findsOneWidget);
      expect(saveEnabled(tester), isFalse);
    });

    testWidgets('transfers between two accounts in bolivianos', (tester) async {
      await app.pump(tester, location: AppRoutes.transfer);
      await typeKeys(tester, '250');
      expect(saveEnabled(tester), isFalse);

      await tapVisible(tester, find.byKey(const Key('transfer_to_demo-bnb')));
      await tapVisible(tester, find.byKey(const Key('transfer_save')));

      final (transfer, _) = transfers.registered.single;
      expect(transfer.fromAccountId, 'demo-cash');
      expect(transfer.toAccountId, 'demo-bnb');
      expect(transfer.amount.toApi(), '250.00');
      expect(find.byType(TransferScreen), findsNothing);
    });

    testWidgets('BUG-029 it does not transfer more than the origin has', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.transfer);
      // Efectivo, the origin, has Bs 900.
      await tapVisible(tester, find.byKey(const Key('transfer_to_demo-bnb')));
      await typeKeys(tester, '901');

      expect(find.byKey(const Key('transfer_insufficient')), findsOneWidget);
      expect(saveEnabled(tester), isFalse);
    });

    testWidgets('another origin currency drops the destination', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.transfer);
      await tapVisible(tester, find.byKey(const Key('transfer_to_demo-bnb')));
      await typeKeys(tester, '10');
      expect(saveEnabled(tester), isTrue);

      await tapVisible(tester, find.byKey(const Key('transfer_from_demo-usd')));

      expect(saveEnabled(tester), isFalse);
    });

    testWidgets('RF-16 a failed transfer keeps everything and its key', (
      tester,
    ) async {
      transfers.nextError = ApiException.transferCurrencyMismatch;
      await app.pump(tester, location: AppRoutes.transfer);
      await tapVisible(tester, find.byKey(const Key('transfer_to_demo-bnb')));
      await typeKeys(tester, '40');
      await tapVisible(tester, find.byKey(const Key('transfer_save')));

      expect(
        find.text('Las dos cuentas tienen que estar en la misma moneda'),
        findsOneWidget,
      );
      await tapVisible(tester, find.byKey(const Key('transfer_save')));

      expect(transfers.registered, hasLength(2));
      expect(transfers.registered[0].$2, transfers.registered[1].$2);
    });

    testWidgets('Quick Add opens it', (tester) async {
      await app.pump(tester, location: AppRoutes.quickAdd);
      await tapVisible(tester, find.byKey(const Key('quick_add_transfer')));

      expect(find.byType(TransferScreen), findsOneWidget);
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.transfer, textScale: 2);
      expect(tester.takeException(), isNull);
    });
  });
}
