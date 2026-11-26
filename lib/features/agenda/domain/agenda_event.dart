import 'package:flutter/material.dart';

/// Un evento de la agenda (spec 012 / spec 014).
@immutable
class AgendaEvent {
  const AgendaEvent({
    required this.id,
    required this.kind,
    required this.title,
    required this.startsAt,
    required this.endsAt,
    required this.occurrenceStartsAt,
    required this.occurrenceEndsAt,
    this.activityType,
    this.description,
    this.remindMinutesBefore,
    this.recurrence = 'none',
    this.recurrenceUntil,
    this.source = 'local',
  });

  factory AgendaEvent.fromJson(Map<String, dynamic> json) {
    return AgendaEvent(
      id: json['id'] as String,
      kind: json['kind'] as String? ?? 'activity',
      activityType: json['activity_type'] as String?,
      title: json['title'] as String,
      description: json['description'] as String?,
      startsAt: DateTime.parse(json['starts_at'] as String),
      endsAt: DateTime.parse(json['ends_at'] as String),
      occurrenceStartsAt: DateTime.parse(
        (json['occurrence_starts_at'] ?? json['starts_at']) as String,
      ),
      occurrenceEndsAt: DateTime.parse(
        (json['occurrence_ends_at'] ?? json['ends_at']) as String,
      ),
      remindMinutesBefore: json['remind_minutes_before'] as int?,
      recurrence: json['recurrence'] as String? ?? 'none',
      recurrenceUntil: json['recurrence_until'] != null
          ? DateTime.tryParse(json['recurrence_until'] as String)
          : null,
      source: json['source'] as String? ?? 'local',
    );
  }

  final String id;
  final String kind;
  final String? activityType;
  final String title;
  final String? description;
  final DateTime startsAt;
  final DateTime endsAt;
  final DateTime occurrenceStartsAt;
  final DateTime occurrenceEndsAt;
  final int? remindMinutesBefore;
  final String recurrence;
  final DateTime? recurrenceUntil;
  final String source;

  /// The event as the API sends it: the inverse of `fromJson`.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kind': kind,
      if (activityType != null) 'activity_type': activityType,
      'title': title,
      if (description != null) 'description': description,
      'starts_at': startsAt.toUtc().toIso8601String(),
      'ends_at': endsAt.toUtc().toIso8601String(),
      'occurrence_starts_at': occurrenceStartsAt.toUtc().toIso8601String(),
      'occurrence_ends_at': occurrenceEndsAt.toUtc().toIso8601String(),
      if (remindMinutesBefore != null)
        'remind_minutes_before': remindMinutesBefore,
      'recurrence': recurrence,
      if (recurrenceUntil != null)
        'recurrence_until':
            '${recurrenceUntil!.year.toString().padLeft(4, '0')}-'
            '${recurrenceUntil!.month.toString().padLeft(2, '0')}-'
            '${recurrenceUntil!.day.toString().padLeft(2, '0')}',
      'source': source,
    };
  }

  bool get isActivity => kind == 'activity';
  bool get isReminder => kind == 'reminder';
  bool get hasReminder => remindMinutesBefore != null;
  bool get isRecurring => recurrence != 'none';

  IconData get icon {
    if (isReminder) return Icons.notifications_none;
    return ActivityTypeVisuals.iconFor(activityType);
  }

  Color get color {
    if (isReminder) return const Color(0xFFE2A93C);
    return ActivityTypeVisuals.colorFor(activityType);
  }

  AgendaEvent copyWith({
    String? id,
    String? kind,
    String? activityType,
    String? title,
    String? description,
    DateTime? startsAt,
    DateTime? endsAt,
    DateTime? occurrenceStartsAt,
    DateTime? occurrenceEndsAt,
    int? remindMinutesBefore,
    String? recurrence,
    DateTime? recurrenceUntil,
    String? source,
  }) {
    return AgendaEvent(
      id: id ?? this.id,
      kind: kind ?? this.kind,
      activityType: activityType ?? this.activityType,
      title: title ?? this.title,
      description: description ?? this.description,
      startsAt: startsAt ?? this.startsAt,
      endsAt: endsAt ?? this.endsAt,
      occurrenceStartsAt: occurrenceStartsAt ?? this.occurrenceStartsAt,
      occurrenceEndsAt: occurrenceEndsAt ?? this.occurrenceEndsAt,
      remindMinutesBefore: remindMinutesBefore ?? this.remindMinutesBefore,
      recurrence: recurrence ?? this.recurrence,
      recurrenceUntil: recurrenceUntil ?? this.recurrenceUntil,
      source: source ?? this.source,
    );
  }
}

/// Datos para crear o actualizar un evento en la API.
@immutable
class AgendaEventDraft {
  const AgendaEventDraft({
    required this.title,
    required this.startsAt,
    required this.endsAt,
    this.kind = 'activity',
    this.activityType,
    this.description,
    this.remindMinutesBefore,
    this.recurrence = 'none',
    this.recurrenceUntil,
  });

  final String kind;
  final String? activityType;
  final String title;
  final String? description;
  final DateTime startsAt;
  final DateTime endsAt;
  final int? remindMinutesBefore;
  final String recurrence;
  final DateTime? recurrenceUntil;

  Map<String, dynamic> toJson() {
    return {
      'kind': kind,
      if (activityType != null) 'activity_type': activityType,
      'title': title,
      if (description != null) 'description': description,
      'starts_at': startsAt.toUtc().toIso8601String(),
      'ends_at': endsAt.toUtc().toIso8601String(),
      if (remindMinutesBefore != null)
        'remind_minutes_before': remindMinutesBefore,
      'recurrence': recurrence,
      if (recurrenceUntil != null)
        'recurrence_until':
            '${recurrenceUntil!.year.toString().padLeft(4, '0')}-'
            '${recurrenceUntil!.month.toString().padLeft(2, '0')}-'
            '${recurrenceUntil!.day.toString().padLeft(2, '0')}',
    };
  }
}

/// Apariencia visual (icono, color) para cada tipo de actividad de la spec.
abstract final class ActivityTypeVisuals {
  static const allTypes = [
    'sport',
    'study',
    'work',
    'meeting',
    'date',
    'personal',
    'other',
  ];

  static IconData iconFor(String? type) {
    return switch (type) {
      'sport' => Icons.fitness_center,
      'study' => Icons.school_outlined,
      'work' => Icons.work_outline,
      'meeting' => Icons.groups_outlined,
      'date' => Icons.favorite_outline,
      'personal' => Icons.person_outline,
      _ => Icons.event_note,
    };
  }

  static Color colorFor(String? type) {
    return switch (type) {
      'sport' => const Color(0xFF2E8A62),
      'study' => const Color(0xFF3B82F6),
      'work' => const Color(0xFF8B5CF6),
      'meeting' => const Color(0xFFF59E0B),
      'date' => const Color(0xFFEC4899),
      'personal' => const Color(0xFF10B981),
      _ => const Color(0xFF6B7280),
    };
  }
}
