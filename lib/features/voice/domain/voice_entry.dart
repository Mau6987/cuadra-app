import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';

/// Where a dictation is (backend spec 012, RF-8).
enum VoiceStatus {
  received,
  transcribed,
  extracted,
  confirmed,
  discarded,
  failed;

  static VoiceStatus fromApi(String value) =>
      values.firstWhere((s) => s.name == value, orElse: () => failed);

  /// Still being transcribed or extracted.
  bool get pending => this == received || this == transcribed;
}

/// The movement the AI read from the phrase. Anything it did not hear or
/// is not sure of is null and listed in [missing].
@immutable
class VoiceExtraction {
  const VoiceExtraction({
    this.kind,
    this.amount,
    this.currency,
    this.categoryId,
    this.accountId,
    this.description,
    this.occurredOn,
    this.missing = const [],
    this.movements = const [],
  });

  factory VoiceExtraction.fromJson(Map<String, dynamic> json) =>
      VoiceExtraction(
        kind: switch (json['kind']) {
          'income' => EntryKind.income,
          'expense' => EntryKind.expense,
          _ => null,
        },
        amount: Decimal.tryParse(json['amount'] as String? ?? ''),
        currency: json['currency'] as String?,
        categoryId: json['category_id'] as String?,
        accountId: json['account_id'] as String?,
        description: json['description'] as String?,
        occurredOn: DateTime.tryParse(json['occurred_on'] as String? ?? ''),
        missing: [
          for (final field in json['missing'] as List<dynamic>? ?? const [])
            field as String,
        ],
        movements: [
          for (final movement in json['movements'] as List<dynamic>? ?? [])
            VoiceExtraction.fromJson(movement as Map<String, dynamic>),
        ],
      );

  final EntryKind? kind;
  final Decimal? amount;
  final String? currency;
  final String? categoryId;
  final String? accountId;
  final String? description;
  final DateTime? occurredOn;
  final List<String> missing;

  /// Every movement of the phrase, in the order said; this one is the
  /// first. A dictation from before they came lists none.
  final List<VoiceExtraction> movements;

  List<VoiceExtraction> get all => movements.isEmpty ? [this] : movements;
}

/// How many dictations the plan allows this month and how many were used
/// (`ai.voice_entries` of `GET /v1/me/plan`). A null [limit] is unlimited.
@immutable
class VoiceQuota {
  const VoiceQuota({required this.used, required this.limit});

  final int used;
  final int? limit;
}

/// One dictation (or typed phrase) of `/v1/voice-entries`.
@immutable
class VoiceEntry {
  const VoiceEntry({
    required this.id,
    required this.status,
    this.transcript,
    this.extraction,
  });

  factory VoiceEntry.fromJson(Map<String, dynamic> json) => VoiceEntry(
    id: json['id'] as String,
    status: VoiceStatus.fromApi(json['status'] as String),
    transcript: json['transcript'] as String?,
    extraction: switch (json['extraction']) {
      final Map<String, dynamic> e => VoiceExtraction.fromJson(e),
      _ => null,
    },
  );

  final String id;
  final VoiceStatus status;
  final String? transcript;
  final VoiceExtraction? extraction;
}
