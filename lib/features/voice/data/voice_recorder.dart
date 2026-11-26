import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:record/record.dart';

/// The microphone. The audio only lives in a temporary file until it is
/// read, and that file is deleted right away (constitution: the audio is
/// not kept).
abstract interface class VoiceRecorder {
  /// False when the user did not allow the microphone.
  Future<bool> start();

  /// The recording, or null when nothing was recorded.
  Future<Uint8List?> stop();

  Future<void> cancel();

  /// How loud the user speaks, 0 to 1, for the wave.
  Stream<double> levels();

  /// What [stop] returns, for `Content-Type`.
  String get contentType;
}

class DeviceVoiceRecorder implements VoiceRecorder {
  final _recorder = AudioRecorder();
  String? _path;

  @override
  String get contentType => 'audio/mp4';

  @override
  Future<bool> start() async {
    if (!await _recorder.hasPermission()) return false;
    final path =
        '${Directory.systemTemp.path}/voice_'
        '${DateTime.now().microsecondsSinceEpoch}.m4a';
    // AAC at 32 kbps: a minute is about 240 KB, far below the API's 2 MB.
    await _recorder.start(
      const RecordConfig(sampleRate: 16000, numChannels: 1, bitRate: 32000),
      path: path,
    );
    _path = path;
    return true;
  }

  @override
  Future<Uint8List?> stop() async {
    final path = await _recorder.stop() ?? _path;
    _path = null;
    if (path == null) return null;
    final file = File(path);
    if (!file.existsSync()) return null;
    final bytes = await file.readAsBytes();
    await file.delete();
    return bytes.isEmpty ? null : bytes;
  }

  @override
  Future<void> cancel() async {
    await _recorder.cancel();
    _path = null;
  }

  @override
  Stream<double> levels() => _recorder
      .onAmplitudeChanged(const Duration(milliseconds: 120))
      // dBFS: about -45 is silence and 0 the loudest.
      .map((a) => ((a.current + 45) / 45).clamp(0, 1).toDouble());
}

/// The demo has no microphone: it "records" a few bytes.
class DemoVoiceRecorder implements VoiceRecorder {
  @override
  String get contentType => 'audio/mp4';

  @override
  Future<bool> start() async => true;

  @override
  Future<Uint8List?> stop() async => Uint8List.fromList([1, 2, 3]);

  @override
  Future<void> cancel() async {}

  @override
  Stream<double> levels() => const Stream.empty();
}

final voiceRecorderProvider = Provider<VoiceRecorder>((ref) {
  final recorder = DeviceVoiceRecorder();
  ref.onDispose(recorder._recorder.dispose);
  return recorder;
});
