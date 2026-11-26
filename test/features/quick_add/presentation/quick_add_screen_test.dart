import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/movements/data/demo_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';
import 'package:moneymap_app/features/quick_add/data/quick_add_repository.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';

import '../../../helpers/app_harness.dart';

class _FakeQuickAdd implements QuickAddRepository {
  final registered = <(NewTransaction, String)>[];
  String? nextError;

  @override
  Future<String> register(
    NewTransaction transaction, {
    required String idempotencyKey,
  }) async {
    registered.add((transaction, idempotencyKey));
    final code = nextError;
    nextError = null;
    if (code != null) throw ApiException(code);
    return 'tx-${registered.length}';
  }
}

void main() {
  late _FakeQuickAdd quickAdd;
  late DemoMovementsRepository movements;
  late AppHarness app;
  final photo = Uint8List.fromList([0xff, 0xd8, 0xff, 0xe0]);

  setUp(() {
    quickAdd = _FakeQuickAdd();
    movements = DemoMovementsRepository();
    app = AppHarness(
      extraOverrides: [
        accountsRepositoryProvider.overrideWithValue(DemoAccountsRepository()),
        categoriesRepositoryProvider.overrideWithValue(
          DemoCategoriesRepository(),
        ),
        quickAddRepositoryProvider.overrideWithValue(quickAdd),
        movementsRepositoryProvider.overrideWithValue(movements),
        receiptPickerProvider.overrideWithValue((_) async => photo),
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

  String amount(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const Key('quick_add_amount'))).data!;

  testWidgets('BUG-024 an expense larger than the account is not saved', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.quickAdd);
    // Efectivo, the default account, has Bs 900.
    await typeKeys(tester, '901');
    await tapVisible(tester, find.byKey(const Key('category_c-food')));

    expect(find.byKey(const Key('quick_add_insufficient')), findsOneWidget);
    expect(isEnabled(tester, const Key('quick_add_save')), isFalse);
  });

  testWidgets('RF-4 shows the default account currency and no picker', (
    tester,
  ) async {
    await app.pump(tester, location: AppRoutes.quickAdd);

    expect(amount(tester), 'Bs 0');
    expect(find.byKey(const Key('quick_add_currency')), findsOneWidget);
    expect(find.text('BOB'), findsOneWidget);
    expect(find.byKey(const Key('account_form_currency')), findsNothing);
  });

  testWidgets('BUG-037 each account shows its balance', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);

    Text balance(String id) => tester.widget<Text>(
      find.descendant(
        of: find.byKey(Key('quick_add_account_balance_$id')),
        matching: find.byType(Text),
      ),
    );
    expect(balance('demo-bnb').data, 'Bs 3.350');
    expect(balance('demo-usd').data, r'$ 300');
  });

  testWidgets('BUG-037 private mode hides the account balances', (
    tester,
  ) async {
    app.container
        .read(preferencesProvider.notifier)
        .apply(const UserPreferences(privateMode: true));
    await app.pump(tester, location: AppRoutes.quickAdd);

    expect(find.text('Bs 3.350'), findsNothing);
    expect(
      find.byKey(const Key('quick_add_account_balance_demo-bnb')),
      findsOneWidget,
    );
  });

  testWidgets('RF-4 the symbol follows the account', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);
    await typeKeys(tester, '20');

    await tapVisible(
      tester,
      find.byKey(const Key('quick_add_account_demo-usd')),
    );

    expect(amount(tester), r'$ 20');
    expect(find.text('USD'), findsOneWidget);
  });

  testWidgets('registers an expense in seconds', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);
    expect(isEnabled(tester, const Key('quick_add_save')), isFalse);

    await typeKeys(tester, '35,5');
    await tapVisible(tester, find.byKey(const Key('category_c-food')));
    await tapVisible(tester, find.byKey(const Key('quick_add_save')));

    final (sent, _) = quickAdd.registered.single;
    expect(sent.kind, EntryKind.expense);
    expect(sent.accountId, 'demo-cash');
    expect(sent.categoryId, 'c-food');
    expect(sent.amount.toApi(), '35.50');
    expect(find.text('Gasto registrado'), findsOneWidget);
  });

  testWidgets('an income offers only income categories', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);
    await tapVisible(tester, find.byKey(const Key('category_c-food')));

    await tapVisible(
      tester,
      find.byKey(const ValueKey('segment_EntryKind.income')),
    );

    expect(find.byKey(const Key('category_c-food')), findsNothing);
    expect(find.byKey(const Key('category_c-salary')), findsOneWidget);
    // The expense category did not carry over.
    await typeKeys(tester, '100');
    expect(isEnabled(tester, const Key('quick_add_save')), isFalse);
  });

  testWidgets('"Más" opens the rest of the categories', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);

    await tapVisible(tester, find.byKey(const Key('category_more')));
    await tapVisible(tester, find.byKey(const Key('category_option_c-subs')));

    expect(find.byKey(const Key('category_c-subs')), findsOneWidget);
  });

  testWidgets(
    'a lost connection keeps the data and retries with the same key',
    (tester) async {
      quickAdd.nextError = ApiException.network;
      await app.pump(tester, location: AppRoutes.quickAdd);
      await typeKeys(tester, '12');
      await tapVisible(tester, find.byKey(const Key('category_c-food')));

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));
      expect(find.byKey(const Key('quick_add_error')), findsOneWidget);
      expect(amount(tester), 'Bs 12');

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(quickAdd.registered, hasLength(2));
      expect(quickAdd.registered.first.$2, quickAdd.registered.last.$2);
    },
  );

  testWidgets('renders without overflow at 200 % text', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd, textScale: 2);

    expect(tester.takeException(), isNull);
  });

  group('BUG-050 description', () {
    Future<void> fill(WidgetTester tester, String description) async {
      await app.pump(tester, location: AppRoutes.quickAdd);
      await typeKeys(tester, '35');
      await tapVisible(tester, find.byKey(const Key('category_c-food')));
      await tester.enterText(
        find.byKey(const Key('quick_add_description')),
        description,
      );
      await tester.pump();
    }

    testWidgets('it is saved without extra spaces', (tester) async {
      await fill(tester, '  Almuerzo   con\tel  equipo  ');
      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(
        quickAdd.registered.single.$1.description,
        'Almuerzo con el equipo',
      );
    });

    testWidgets('it is optional: empty or only spaces saves without one', (
      tester,
    ) async {
      await fill(tester, '   ');
      expect(isEnabled(tester, const Key('quick_add_save')), isTrue);
      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(quickAdd.registered.single.$1.description, '');
    });

    for (final text in ['-', '...', '🐶', '🐶🐱', r'$%&']) {
      testWidgets('"$text" alone shows the error and does not save', (
        tester,
      ) async {
        await fill(tester, text);

        expect(
          find.text(
            'La descripción necesita letras o números, '
            'no solo símbolos o emojis',
          ),
          findsOneWidget,
        );
        expect(isEnabled(tester, const Key('quick_add_save')), isFalse);
        expect(quickAdd.registered, isEmpty);
      });
    }

    testWidgets('text with an emoji is fine', (tester) async {
      await fill(tester, 'Netflix 🎬');
      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(quickAdd.registered.single.$1.description, 'Netflix 🎬');
    });

    testWidgets('it does not take more than 200 characters', (tester) async {
      await fill(tester, 'a' * 250);

      final field = tester.widget<EditableText>(
        find.descendant(
          of: find.byKey(const Key('quick_add_description')),
          matching: find.byType(EditableText),
        ),
      );
      expect(field.controller.text.length, 200);
      expect(isEnabled(tester, const Key('quick_add_save')), isTrue);
    });

    testWidgets('it stays when the kind or the category changes', (
      tester,
    ) async {
      await fill(tester, 'Sueldo de octubre');
      await tapVisible(tester, find.text('Ingreso'));
      await tester.pump();

      expect(find.text('Sueldo de octubre'), findsOneWidget);
    });

    testWidgets('it fits 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.quickAdd, textScale: 2);
      await tester.enterText(
        find.byKey(const Key('quick_add_description')),
        '...',
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });

  group('spec 014 the receipt, optional, in Quick Add', () {
    Future<void> anExpense(WidgetTester tester) async {
      await app.pump(tester, location: AppRoutes.quickAdd);
      await typeKeys(tester, '35');
      await tapVisible(tester, find.byKey(const Key('category_c-food')));
    }

    Future<void> withReceipt(WidgetTester tester) async {
      await anExpense(tester);
      await tapVisible(tester, find.byKey(const Key('quick_add_receipt')));
      await tapVisible(tester, find.byKey(const Key('receipt_gallery')));
      expect(find.text('Comprobante adjunto'), findsOneWidget);
    }

    testWidgets('is uploaded right after the expense is saved', (tester) async {
      // The expense the fake registers as "tx-1".
      movements.rows.insert(0, {...movements.rows.first, 'id': 'tx-1'});
      await withReceipt(tester);

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(movements.receipts['tx-1'], photo);
      expect(find.text('Gasto registrado'), findsOneWidget);
    });

    testWidgets('a failed upload keeps the expense and says so', (
      tester,
    ) async {
      await withReceipt(tester);

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(quickAdd.registered, hasLength(1));
      expect(movements.receipts, isEmpty);
      expect(
        find.textContaining('no pudimos subir el comprobante'),
        findsOneWidget,
      );
    });

    testWidgets('can be taken away, and an income has none', (tester) async {
      await withReceipt(tester);

      await tapVisible(
        tester,
        find.byKey(const Key('quick_add_receipt_remove')),
      );
      expect(find.text('Adjuntar comprobante'), findsOneWidget);

      await tapVisible(tester, find.text('Ingreso'));
      expect(find.byKey(const Key('quick_add_receipt')), findsNothing);
    });

    testWidgets('without a photo it asks first; "Guardar sin" saves', (
      tester,
    ) async {
      app.receiptReminder.on = true;
      await anExpense(tester);

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));
      expect(find.text('¿Guardar sin comprobante?'), findsOneWidget);
      expect(quickAdd.registered, isEmpty);

      await tapVisible(tester, find.byKey(const Key('receipt_reminder_skip')));
      expect(quickAdd.registered, hasLength(1));
      expect(app.receiptReminder.on, isTrue);
    });

    testWidgets('"Adjuntar" from the question picks it and saves', (
      tester,
    ) async {
      app.receiptReminder.on = true;
      movements.rows.insert(0, {...movements.rows.first, 'id': 'tx-1'});
      await anExpense(tester);

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));
      await tapVisible(
        tester,
        find.byKey(const Key('receipt_reminder_attach')),
      );
      await tapVisible(tester, find.byKey(const Key('receipt_camera')));

      expect(quickAdd.registered, hasLength(1));
      expect(movements.receipts['tx-1'], photo);
    });

    testWidgets('"No volver a mostrar" stops asking', (tester) async {
      app.receiptReminder.on = true;
      await anExpense(tester);

      await tapVisible(tester, find.byKey(const Key('quick_add_save')));
      await tapVisible(
        tester,
        find.byKey(const Key('receipt_reminder_dont_show')),
      );
      await tapVisible(tester, find.byKey(const Key('receipt_reminder_skip')));

      expect(app.receiptReminder.on, isFalse);
      expect(quickAdd.registered, hasLength(1));
    });
  });

  testWidgets('says what is missing while "Guardar" waits', (tester) async {
    await app.pump(tester, location: AppRoutes.quickAdd);
    String missing() =>
        tester.widget<Text>(find.byKey(const Key('quick_add_missing'))).data!;

    expect(missing(), 'Escribe el monto y elige una categoría para guardar');
    await typeKeys(tester, '35');
    expect(missing(), 'Elige una categoría para guardar');
    await tapVisible(tester, find.byKey(const Key('category_c-food')));
    expect(find.byKey(const Key('quick_add_missing')), findsNothing);
  });
}
