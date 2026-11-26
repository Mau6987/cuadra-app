import 'package:flutter/foundation.dart' show immutable;

/// One notice of `GET /v1/me/notifications`: the API writes its title and
/// body; `data` says which screen it opens (`screen` and the related ids).
@immutable
class InboxItem {
  const InboxItem({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.data,
    required this.createdAt,
    required this.readAt,
  });

  factory InboxItem.fromJson(Map<String, dynamic> json) => InboxItem(
    id: json['id'] as String,
    type: json['type'] as String? ?? '',
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
    data: {
      for (final MapEntry(:key, :value)
          in (json['data'] as Map<String, dynamic>? ?? const {}).entries)
        if (value is String) key: value,
    },
    createdAt: DateTime.parse(json['created_at'] as String),
    readAt: switch (json['read_at']) {
      final String at => DateTime.parse(at),
      _ => null,
    },
  );

  final String id;

  /// `goal.milestone`, `budget.threshold`…
  final String type;
  final String title;
  final String body;

  /// Only the text values: the deep link and its ids.
  final Map<String, String> data;
  final DateTime createdAt;
  final DateTime? readAt;

  bool get unread => readAt == null;

  InboxItem read(DateTime at) => InboxItem(
    id: id,
    type: type,
    title: title,
    body: body,
    data: data,
    createdAt: createdAt,
    readAt: readAt ?? at,
  );
}

/// A page of notices, newest first, and how many are unread in total.
@immutable
class Inbox {
  const Inbox({required this.items, required this.unread});

  factory Inbox.fromJson(Map<String, dynamic> json) => Inbox(
    items: [
      for (final row
          in (json['items'] as List<dynamic>).cast<Map<String, dynamic>>())
        InboxItem.fromJson(row),
    ],
    unread: json['unread'] as int? ?? 0,
  );

  final List<InboxItem> items;
  final int unread;
}
