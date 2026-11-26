import 'dart:async';
import 'dart:typed_data';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/billing/domain/plan.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/quick_add/data/quick_add_repository.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart';
import 'package:moneymap_app/features/voice/data/voice_recorder.dart';
import 'package:moneymap_app/features/voice/data/voice_repository.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';
import 'package:moneymap_app/features/voice/domain/voice_entry.dart';
import 'package:moneymap_app/features/voice/presentation/voice_controller.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/stub_adapter.dart';

class _Recorder implements VoiceRecorder {
  bool allowed = true;
  final loudness = StreamController<double>.broadcast();

  @override
  String get contentType => 'audio/mp4';

  @override
  Future<bool> start() async => allowed;

  @override
  Future<Uint8List?> stop() async => Uint8List.fromList([1, 2, 3]);

  @override
  Future<void> cancel() async {}

  @override
  Stream<double> levels() => loudness.stream;
}

/// A backend that stays pending for [pendingPolls] polls or throws while
/// reading the entry, to exercise the controller's deadlines and errors.
class _PollingVoice implements VoiceRepository {
  _PollingVoice({this.pendingPolls = 2, this.throwOnEntry = false});

  final int pendingPolls;
  final bool throwOnEntry;
  int calls = 0;
  final discarded = <String>[];

  @override
  Future<VoiceEntry> dictate(
    Uint8List audio, {
    required String contentType,
  }) async => const VoiceEntry(id: 'v1', status: VoiceStatus.received);

  @override
  Future<VoiceEntry> write(String text) async =>
      const VoiceEntry(id: 'v1', status: VoiceStatus.received);

  @override
  Future<VoiceEntry> entry(String id) async {
    calls++;
    if (throwOnEntry) throw const FormatException('bad answer');
    if (calls <= pendingPolls) {
      return const VoiceEntry(id: 'v1', status: VoiceStatus.received);
    }
    return const VoiceEntry(id: 'v1', status: VoiceStatus.extracted);
  }

  @override
  Future<void> confirm(String id, {required String transactionId}) async {}

  @override
  Future<void> discard(String id) async => discarded.add(id);

  @override
  Future<VoiceQuota?> quota() async => null;
}

/// The demo's AI, keeping what was confirmed or discarded.
class _Voice extends DemoVoiceRepository {
  final confirmed = <(String, String)>[];
  final discarded = <String>[];
  String? failWith;

  @override
  Future<VoiceEntry> dictate(Uint8List audio, {required String contentType}) {
    final code = failWith;
    if (code != null) throw ApiException(code);
    return super.dictate(audio, contentType: contentType);
  }

  @override
  Future<void> confirm(String id, {required String transactionId}) async =>
      confirmed.add((id, transactionId));

  @override
  Future<void> discard(String id) async => discarded.add(id);
}

VoiceEntry _extracted(Map<String, Object?> extraction) => VoiceEntry.fromJson({
  'id': 'v1',
  'status': 'extracted',
  'transcript': 'Pagué 15 dólares de Netflix',
  'extraction': {'missing': const <String>[], ...extraction},
});

void main() {
  test('sends the audio as it is and reads the dictation', () async {
    final entry = {
      'id': 'v1',
      'created_at': '2026-10-25T12:00:00Z',
      'input_type': 'voice',
      'status': 'extracted',
      'transcript': 'Almuerzo 35 con la Visa',
      'extraction': {
        'kind': 'expense',
        'amount': '35.00',
        'currency': 'BOB',
        'category_id': 'c-food',
        'account_id': null,
        'description': 'Almuerzo',
        'occurred_on': '2026-10-25',
        'missing': ['account_id'],
        'multiple': true,
        'movements': [
          {'kind': 'expense', 'amount': '35.00', 'missing': <String>[]},
          {'kind': 'income', 'amount': '4500', 'missing': <String>[]},
        ],
      },
      'transaction_id': null,
    };
    final adapter = RoutedStubAdapter({
      'POST /v1/voice-entries': (202, {...entry, 'status': 'received'}),
      'POST /v1/voice-entries/text': (202, {...entry, 'status': 'received'}),
      'GET /v1/voice-entries/v1': (200, entry),
      'POST /v1/voice-entries/v1/confirm': (200, entry),
      'GET /v1/me/plan': (
        200,
        {
          'features': [
            {'key': 'finance.cards', 'limit': 2, 'used': 1},
            {'key': 'ai.voice_entries', 'limit': 30, 'used': 28},
          ],
        },
      ),
    });
    final repository = DioVoiceRepository(stubDio(adapter));
    final audio = Uint8List.fromList([7, 8, 9]);

    final started = await repository.dictate(audio, contentType: 'audio/mp4');
    await repository.write('Almuerzo 35');
    final done = await repository.entry('v1');
    await repository.confirm('v1', transactionId: 't1');
    final quota = await repository.quota();

    expect(started.status, VoiceStatus.received);
    expect(adapter.requests.first.data, same(audio));
    expect(adapter.requests.first.contentType, 'audio/mp4');
    expect(adapter.sentTo('POST /v1/voice-entries/text'), {
      'text': 'Almuerzo 35',
    });
    expect(done.extraction!.amount, Decimal.parse('35'));
    expect(done.extraction!.occurredOn, DateTime(2026, 10, 25));
    expect(done.extraction!.missing, ['account_id']);
    expect(done.extraction!.all.map((m) => (m.kind, m.amount)), [
      (EntryKind.expense, Decimal.parse('35')),
      (EntryKind.income, Decimal.parse('4500')),
    ]);
    expect((quota!.used, quota.limit), (28, 30));
    expect(adapter.sentTo('POST /v1/voice-entries/v1/confirm'), {
      'transaction_id': 't1',
    });
  });

  group('the dictated currency picks the account', () {
    late AccountsOverview overview;

    setUp(() async {
      final demo = DemoAccountsRepository();
      final catalog = await demo.currencies();
      overview = AccountsOverview(
        catalog: catalog,
        accounts: await demo.accounts(catalog),
      );
    });

    test('RF-11 an account in that currency is preselected', () {
      final draft = VoiceDraft.resolve(
        _extracted({'kind': 'expense', 'amount': '15', 'currency': 'USD'}),
        overview,
        const [],
      );

      expect(draft.accountId, 'demo-usd');
      expect(draft.currencyWithoutAccount, isNull);
    });

    test('RF-12 without one, nothing is chosen and the amount goes', () {
      final draft = VoiceDraft.resolve(
        _extracted({'kind': 'expense', 'amount': '15', 'currency': 'EUR'}),
        overview,
        const [],
      );

      expect(draft.accountId, isNull);
      expect(draft.currencyWithoutAccount, 'EUR');
      expect(draft.inAnotherAccount().amount, isNull);
    });

    test('an account of another currency than the one said is dropped', () {
      final draft = VoiceDraft.resolve(
        _extracted({
          'kind': 'expense',
          'amount': '15',
          'currency': 'USD',
          'account_id': 'demo-cash',
        }),
        overview,
        const [],
      );

      expect(draft.accountId, 'demo-usd');
    });
  });

  group('controller deadlines', () {
    late _Recorder recorder;

    ProviderContainer make(_PollingVoice voice) {
      final container = ProviderContainer(
        overrides: [
          voiceRepositoryProvider.overrideWithValue(voice),
          voiceRecorderProvider.overrideWithValue(recorder),
          voicePollEveryProvider.overrideWithValue(
            const Duration(milliseconds: 2),
          ),
          voiceMaxWaitProvider.overrideWithValue(
            const Duration(milliseconds: 60),
          ),
        ],
      );
      // Keep the autoDispose controller alive while the test awaits it.
      return container..listen(voiceControllerProvider, (_, _) {});
    }

    setUp(() => recorder = _Recorder());

    Future<void> dictate(ProviderContainer container) async {
      final controller = container.read(voiceControllerProvider.notifier);
      await controller.record();
      await controller.stop();
    }

    test('a pending dictation that finishes becomes ready', () async {
      final voice = _PollingVoice();
      final container = make(voice);
      addTearDown(container.dispose);

      await dictate(container);

      expect(container.read(voiceControllerProvider).phase, VoicePhase.ready);
      expect(voice.calls, 3);
    });

    test('a dictation that never finishes fails at the deadline', () async {
      final voice = _PollingVoice(pendingPolls: 100000);
      final container = make(voice);
      addTearDown(container.dispose);

      await dictate(container);

      expect(
        container.read(voiceControllerProvider).errorCode,
        VoiceError.failed,
      );
    });

    test('a malformed answer fails instead of staying in processing', () async {
      final voice = _PollingVoice(throwOnEntry: true);
      final container = make(voice);
      addTearDown(container.dispose);

      await dictate(container);

      expect(
        container.read(voiceControllerProvider).errorCode,
        VoiceError.failed,
      );
    });

    test('cancel stops the polling and goes back to idle', () async {
      final voice = _PollingVoice(pendingPolls: 100000);
      final container = make(voice);
      addTearDown(container.dispose);
      final controller = container.read(voiceControllerProvider.notifier);

      await controller.record();
      final pending = controller.stop();
      // Let stop reach _send and the entry be sent.
      await Future<void>.delayed(const Duration(milliseconds: 5));
      controller.cancel();
      await pending;

      final state = container.read(voiceControllerProvider);
      expect(state.phase, VoicePhase.idle);
      expect(state.errorCode, isNull);
      // BUG-047: the entry is discarded, so it does not finish later.
      expect(voice.discarded, ['v1']);
    });
  });

  group('screen', () {
    late _Recorder recorder;
    late _Voice voice;
    late DemoQuickAddRepository quickAdd;
    late AppHarness app;

    setUp(() {
      recorder = _Recorder();
      voice = _Voice();
      quickAdd = DemoQuickAddRepository();
      app = AppHarness(
        extraOverrides: [
          accountsRepositoryProvider.overrideWithValue(
            DemoAccountsRepository(),
          ),
          categoriesRepositoryProvider.overrideWithValue(
            DemoCategoriesRepository(),
          ),
          quickAddRepositoryProvider.overrideWithValue(quickAdd),
          voiceRepositoryProvider.overrideWithValue(voice),
          voiceRecorderProvider.overrideWithValue(recorder),
        ],
      );
    });
    tearDown(() => app.dispose());

    testWidgets('the free plan has no voice and offers the plans', (
      tester,
    ) async {
      app.dispose();
      app = AppHarness(
        extraOverrides: [
          voiceRepositoryProvider.overrideWithValue(voice),
          voiceRecorderProvider.overrideWithValue(recorder),
          myPlanProvider.overrideWith(
            (ref) async => const MyPlan(
              code: 'free',
              name: 'Gratuito',
              tier: 0,
              status: 'free',
              features: [
                PlanFeature(
                  key: 'ai.voice_entries',
                  description: 'Registros por voz al mes',
                  enabled: false,
                  limit: 0,
                  period: 'month',
                  used: 0,
                ),
              ],
            ),
          ),
        ],
      );
      await app.pump(tester, location: AppRoutes.voice);

      expect(find.byKey(const Key('voice_not_in_plan')), findsOneWidget);
      expect(find.byKey(const Key('voice_mic')), findsNothing);
    });

    Future<void> dictate(WidgetTester tester) async {
      await app.pump(tester, location: AppRoutes.voice);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
      expect(find.text('Detener'), findsWidgets);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
    }

    testWidgets('Quick Add opens the dictation', (tester) async {
      await app.pump(tester, location: AppRoutes.quickAdd);
      await tapVisible(tester, find.byKey(const Key('quick_add_voice')));

      expect(find.text('Registro por voz'), findsOneWidget);
    });

    testWidgets('the shortcut opens the dictation already listening', (
      tester,
    ) async {
      await app.pump(tester);
      unawaited(
        app.container.read(routerProvider).push(AppRoutes.voice, extra: true),
      );
      await tester.pumpAndSettle();

      expect(find.text('Detener'), findsWidgets);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
      expect(find.text('Revisa y confirma'), findsOneWidget);
    });

    testWidgets('the wave follows the voice', (tester) async {
      double tallest() => tester
          .widgetList<Container>(
            find.descendant(
              of: find.byKey(const Key('voice_wave')),
              matching: find.byType(Container),
            ),
          )
          .map((c) => c.constraints!.maxHeight)
          .reduce((a, b) => a > b ? a : b);
      await app.pump(tester, location: AppRoutes.voice);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
      final silent = tallest();

      for (var i = 0; i < 26; i++) {
        recorder.loudness.add(1);
      }
      await tester.pump();
      await tester.pump();

      expect(tallest(), greaterThan(silent));
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
    });

    testWidgets('a dictation is confirmed with one tap', (tester) async {
      await dictate(tester);

      expect(find.text('Revisa y confirma'), findsOneWidget);
      expect(find.text('“Gasté 45 en el almuerzo”'), findsOneWidget);
      expect(find.byKey(const Key('voice_amount')), findsOneWidget);
      expect(find.text('Comida'), findsOneWidget);
      expect(find.text('Efectivo'), findsOneWidget);
      expect(find.text('Hoy'), findsOneWidget);

      await tapVisible(tester, find.byKey(const Key('voice_confirm')));

      final saved = quickAdd.registered.single;
      expect(saved.source, 'voice');
      expect(saved.amount.amount, Decimal.parse('45'));
      expect(saved.categoryId, 'c-food');
      expect(saved.accountId, 'demo-cash');
      expect(saved.description, 'Almuerzo');
      expect(voice.confirmed.single, ('voice-1', 'demo-tx-1'));
      expect(find.text('Gasto registrado'), findsOneWidget);
    });

    testWidgets('a phrase without amount is corrected in Quick Add', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.voice);
      await tester.enterText(
        find.byKey(const Key('voice_text')),
        'Almuerzo con la Visa',
      );
      await tapVisible(tester, find.byKey(const Key('voice_send')));

      expect(find.byKey(const Key('voice_missing_amount')), findsOneWidget);
      expect(isEnabled(tester, const Key('voice_confirm')), isFalse);

      await tapVisible(tester, find.byKey(const Key('voice_correct')));

      expect(find.byType(QuickAddScreen), findsOneWidget);
      expect(find.byKey(const Key('quick_add_voice')), findsNothing);
      await tapVisible(tester, find.byKey(const Key('keypad_3')));
      await tapVisible(tester, find.byKey(const Key('keypad_5')));
      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(quickAdd.registered.single.source, 'voice');
      expect(quickAdd.registered.single.categoryId, 'c-food');
      expect(voice.confirmed.single.$1, 'voice-1');
    });

    testWidgets('shows the dictations used this month', (tester) async {
      await app.pump(tester, location: AppRoutes.voice);

      expect(find.text('0 / 30'), findsOneWidget);
    });

    testWidgets('a phrase with several movements is confirmed in one tap', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.voice);
      await tester.enterText(
        find.byKey(const Key('voice_text')),
        'Netflix 15 y taxi 40',
      );
      await tapVisible(tester, find.byKey(const Key('voice_send')));

      expect(find.byKey(const Key('voice_item_0')), findsOneWidget);
      expect(find.byKey(const Key('voice_item_1')), findsOneWidget);
      await tapVisible(tester, find.byKey(const Key('voice_confirm')));

      expect(quickAdd.registered.map((t) => (t.source, t.amount.amount)), [
        ('voice', Decimal.parse('15')),
        ('voice', Decimal.parse('40')),
      ]);
      expect(find.text('Revisa y confirma'), findsNothing);
      expect(find.text('2 movimientos registrados'), findsOneWidget);
    });

    testWidgets('a movement corrected in Quick Add leaves the list', (
      tester,
    ) async {
      await app.pump(tester, location: AppRoutes.voice);
      await tester.enterText(
        find.byKey(const Key('voice_text')),
        'Netflix 15 y taxi 40',
      );
      await tapVisible(tester, find.byKey(const Key('voice_send')));
      await tapVisible(tester, find.byKey(const Key('voice_item_0')));
      await tapVisible(tester, find.byKey(const Key('quick_add_save')));

      expect(find.byKey(const Key('voice_item_0')), findsNothing);
      expect(find.byKey(const Key('voice_item_1')), findsOneWidget);
      expect(quickAdd.registered.single.amount.amount, Decimal.parse('15'));
    });

    testWidgets('going back discards the dictation', (tester) async {
      await dictate(tester);
      await tapVisible(tester, find.byKey(const Key('voice_back')));

      expect(voice.discarded, ['voice-1']);
      expect(find.byKey(const Key('voice_mic')), findsOneWidget);
    });

    testWidgets('without the microphone it says how to allow it', (
      tester,
    ) async {
      recorder.allowed = false;
      await app.pump(tester, location: AppRoutes.voice);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));

      expect(
        find.text(
          'Para dictar, permite el micrófono en los ajustes del teléfono.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('without dictations left in the plan', (tester) async {
      voice.failWith = ApiException.planLimit;
      await dictate(tester);

      expect(
        find.text('Ya usaste los dictados de tu plan este mes.'),
        findsOneWidget,
      );
    });

    testWidgets('renders without overflow at 200 % text', (tester) async {
      await app.pump(tester, location: AppRoutes.voice, textScale: 2);
      expect(tester.takeException(), isNull);
      await tapVisible(tester, find.byKey(const Key('voice_mic')));
      await tapVisible(tester, find.byKey(const Key('voice_mic')));

      expect(find.text('Revisa y confirma'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });
}
