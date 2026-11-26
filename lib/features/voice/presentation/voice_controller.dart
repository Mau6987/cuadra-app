import 'dart:async';

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/voice/data/voice_recorder.dart';
import 'package:moneymap_app/features/voice/data/voice_repository.dart';
import 'package:moneymap_app/features/voice/domain/voice_entry.dart';

enum VoicePhase { idle, recording, processing, ready }

/// Codes of the app itself, next to the API's.
abstract final class VoiceError {
  static const micDenied = 'mic_denied';

  /// Every model failed (backend spec 012, RF-7) or the answer took too
  /// long.
  static const failed = 'voice_failed';
}

@immutable
class VoiceState {
  const VoiceState({
    this.phase = VoicePhase.idle,
    this.entry,
    this.errorCode,
    this.saved = const {},
  });

  final VoicePhase phase;

  /// The extracted dictation, once [phase] is ready.
  final VoiceEntry? entry;
  final String? errorCode;

  /// The phrase's movements already saved one by one from Quick Add.
  final Set<int> saved;

  int get total => entry?.extraction?.all.length ?? 0;
}

/// Spec 011: records or takes the phrase, sends it and asks the API how
/// it goes until the movement is extracted.
class VoiceController extends Notifier<VoiceState> {
  /// The API's limit (backend spec 012, RF-1).
  static const maxLength = Duration(seconds: 60);

  /// A single request, so a hung HTTP call cannot keep the screen loading.
  static const requestTimeout = Duration(seconds: 20);

  Timer? _limit;

  /// Each send has a generation: cancelling or starting another one makes the
  /// old poll loop stop without overwriting the new state.
  int _run = 0;

  VoiceRecorder get _recorder => ref.read(voiceRecorderProvider);
  VoiceRepository get _repository => ref.read(voiceRepositoryProvider);

  @override
  VoiceState build() {
    // Leaving mid-recording: the microphone stops and nothing is sent.
    final recorder = _recorder;
    ref.onDispose(() {
      final recording = _limit?.isActive ?? false;
      _limit?.cancel();
      if (recording) unawaited(recorder.cancel());
    });
    return const VoiceState();
  }

  Future<void> record() async {
    if (state.phase != VoicePhase.idle) return;
    if (!await _recorder.start()) {
      state = const VoiceState(errorCode: VoiceError.micDenied);
      return;
    }
    if (!ref.mounted) return;
    state = const VoiceState(phase: VoicePhase.recording);
    _limit = Timer(maxLength, () => unawaited(stop()));
  }

  /// Stops and sends what was recorded.
  Future<void> stop() async {
    if (state.phase != VoicePhase.recording) return;
    _limit?.cancel();
    final audio = await _recorder.stop();
    if (!ref.mounted) return;
    if (audio == null) {
      state = const VoiceState();
      return;
    }
    await _send(
      () => _repository.dictate(audio, contentType: _recorder.contentType),
    );
  }

  /// Backend spec 012, RF-2: the phrase written instead.
  Future<void> write(String text) async {
    final phrase = text.trim();
    if (phrase.isEmpty || state.phase != VoicePhase.idle) return;
    await _send(() => _repository.write(phrase));
  }

  Future<void> _send(Future<VoiceEntry> Function() start) async {
    final run = ++_run;
    state = const VoiceState(phase: VoicePhase.processing);
    final pollEvery = ref.read(voicePollEveryProvider);
    final deadline = DateTime.now().add(ref.read(voiceMaxWaitProvider));
    bool active() => ref.mounted && run == _run;
    try {
      var entry = await start().timeout(requestTimeout);
      _pendingId = entry.id;
      while (entry.status.pending && active()) {
        final remaining = deadline.difference(DateTime.now());
        if (remaining <= Duration.zero) break;
        await Future<void>.delayed(
          remaining < pollEvery ? remaining : pollEvery,
        );
        if (!active()) return;
        entry = await _repository.entry(entry.id).timeout(requestTimeout);
      }
      if (!active()) return;
      // Another dictation used: the counter comes back updated.
      ref.invalidate(voiceQuotaProvider);
      state = entry.status == VoiceStatus.extracted
          ? VoiceState(phase: VoicePhase.ready, entry: entry)
          : const VoiceState(errorCode: VoiceError.failed);
    } on ApiException catch (error) {
      if (!active()) return;
      state = VoiceState(errorCode: error.code);
    } on Object catch (_) {
      // A malformed answer must not leave the screen in "processing".
      if (!active()) return;
      state = const VoiceState(errorCode: VoiceError.failed);
    }
  }

  /// The entry being processed, to discard it if the user cancels.
  String? _pendingId;

  /// The user no longer wants to wait: stops the polling and discards the
  /// entry, so it does not finish later (BUG-047). The quota is not given
  /// back. A failed discard is not shown: the user already left.
  void cancel() {
    if (state.phase != VoicePhase.processing) return;
    _run++;
    state = const VoiceState();
    final id = _pendingId;
    _pendingId = null;
    if (id != null) {
      unawaited(_repository.discard(id).catchError((Object _) {}));
    }
  }

  /// One of the phrase's movements was saved and leaves the list.
  void markSaved(int index) => state = VoiceState(
    phase: state.phase,
    entry: state.entry,
    saved: {...state.saved, index},
  );

  /// Back to the microphone; the dictation not used is discarded.
  Future<void> again() async {
    final entry = state.entry;
    state = const VoiceState();
    if (entry != null) await discard(entry.id);
  }

  Future<void> discard(String id) async {
    try {
      await _repository.discard(id);
    } on ApiException {
      // Unconfirmed, it is never counted as a movement anyway.
    }
  }
}

/// How often a pending dictation is asked for; tests shorten it.
final voicePollEveryProvider = Provider<Duration>(
  (ref) => const Duration(milliseconds: 750),
);

/// The longest the screen stays in "processing"; tests shorten it. Keeping
/// this as a wall-clock deadline (not a poll count) covers hung HTTP calls.
/// Spec 011, RF-3: at most 180 s, as long as the worker may take (200 s
/// limit): on a server without a GPU a phrase with several movements can
/// pass 90 s, and giving up earlier wasted a dictation that did finish.
final voiceMaxWaitProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 180),
);

/// "28 / 30" in the header; null hides it (unlimited or unknown).
final FutureProvider<VoiceQuota?> voiceQuotaProvider =
    FutureProvider.autoDispose<VoiceQuota?>(
      (ref) => ref.watch(voiceRepositoryProvider).quota(),
      retry: (retryCount, error) => null,
    );

final NotifierProvider<VoiceController, VoiceState> voiceControllerProvider =
    NotifierProvider.autoDispose<VoiceController, VoiceState>(
      VoiceController.new,
    );
