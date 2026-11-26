import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_client.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/voice/domain/voice_entry.dart';

/// `/v1/voice-entries` (backend spec 012). Every method throws
/// [ApiException] when the call fails.
abstract interface class VoiceRepository {
  /// RF-1: the recorded audio; the answer comes back still `received`.
  Future<VoiceEntry> dictate(Uint8List audio, {required String contentType});

  /// RF-2: the phrase typed instead of dictated.
  Future<VoiceEntry> write(String text);

  /// RF-8: how the dictation is going.
  Future<VoiceEntry> entry(String id);

  /// RF-9: links the movement the app saved with `source: "voice"`.
  Future<void> confirm(String id, {required String transactionId});

  Future<void> discard(String id);

  /// The month's dictations, or null when the plan does not list them.
  Future<VoiceQuota?> quota();
}

// Hand-written until the backend's openapi.json drives lib/api/.
class DioVoiceRepository implements VoiceRepository {
  DioVoiceRepository(this._dio);

  final Dio _dio;

  Future<VoiceEntry> _call(
    Future<Response<Map<String, dynamic>>> Function() call,
  ) async {
    try {
      return VoiceEntry.fromJson((await call()).data!);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Future<VoiceEntry> dictate(
    Uint8List audio, {
    required String contentType,
  }) => _call(
    () => _dio.post<Map<String, dynamic>>(
      '/v1/voice-entries',
      // Raw bytes, not a stream: a retry after a token refresh resends them.
      data: audio,
      options: Options(contentType: contentType),
    ),
  );

  @override
  Future<VoiceEntry> write(String text) => _call(
    () => _dio.post<Map<String, dynamic>>(
      '/v1/voice-entries/text',
      data: {'text': text},
    ),
  );

  @override
  Future<VoiceEntry> entry(String id) =>
      _call(() => _dio.get<Map<String, dynamic>>('/v1/voice-entries/$id'));

  @override
  Future<void> confirm(String id, {required String transactionId}) => _call(
    () => _dio.post<Map<String, dynamic>>(
      '/v1/voice-entries/$id/confirm',
      data: {'transaction_id': transactionId},
    ),
  );

  @override
  Future<void> discard(String id) => _call(
    () => _dio.post<Map<String, dynamic>>('/v1/voice-entries/$id/discard'),
  );

  @override
  Future<VoiceQuota?> quota() async {
    try {
      final plan = (await _dio.get<Map<String, dynamic>>('/v1/me/plan')).data!;
      final feature = (plan['features'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .where((f) => f['key'] == 'ai.voice_entries')
          .firstOrNull;
      if (feature == null) return null;
      return VoiceQuota(
        used: feature['used'] as int? ?? 0,
        limit: feature['limit'] as int?,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

/// The demo's AI: reads the first number of the phrase as a food expense.
class DemoVoiceRepository implements VoiceRepository {
  final _phrases = <String, String>{};

  VoiceEntry _received(String text) {
    final id = 'voice-${_phrases.length + 1}';
    _phrases[id] = text;
    return VoiceEntry(id: id, status: VoiceStatus.received);
  }

  @override
  Future<VoiceEntry> dictate(
    Uint8List audio, {
    required String contentType,
  }) async => _received('Gasté 45 en el almuerzo');

  @override
  Future<VoiceEntry> write(String text) async => _received(text);

  @override
  Future<VoiceEntry> entry(String id) async {
    final text = _phrases[id] ?? '';
    final numbers = [
      for (final m in RegExp(r'\d+([.,]\d+)?').allMatches(text))
        m.group(0)!.replaceAll(',', '.'),
    ];
    Map<String, Object?> movement(String? amount) => {
      'kind': 'expense',
      'amount': amount,
      'currency': null,
      'category_id': 'c-food',
      'account_id': null,
      'description': 'Almuerzo',
      'occurred_on': null,
      'missing': [if (amount == null) 'amount'],
    };
    final movements = numbers.isEmpty
        ? [movement(null)]
        : numbers.map(movement).toList();
    return VoiceEntry.fromJson({
      'id': id,
      'status': 'extracted',
      'transcript': text,
      'extraction': {
        ...movements.first,
        'multiple': movements.length > 1,
        'movements': movements,
      },
    });
  }

  @override
  Future<void> confirm(String id, {required String transactionId}) async {}

  @override
  Future<void> discard(String id) async {}

  @override
  Future<VoiceQuota?> quota() async =>
      VoiceQuota(used: _phrases.length, limit: 30);
}

final voiceRepositoryProvider = Provider<VoiceRepository>(
  (ref) => DioVoiceRepository(ref.watch(dioProvider)),
);
