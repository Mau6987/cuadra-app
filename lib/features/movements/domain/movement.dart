import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

enum MovementKind {
  expense,
  income,
  transfer;

  static MovementKind fromApi(String value) => MovementKind.values.firstWhere(
    (k) => k.name == value,
    orElse: () => MovementKind.expense,
  );
}

/// One movement of `GET /v1/transactions`. In a transfer, [accountId] is
/// where the money left and [transferAccountId] where it arrived.
@immutable
class Movement {
  const Movement({
    required this.id,
    required this.kind,
    required this.accountId,
    required this.amount,
    required this.occurredOn,
    this.categoryId,
    this.transferAccountId,
    this.description = '',
    this.source = 'manual',
    this.hasReceipt = false,
  });

  factory Movement.fromJson(Map<String, dynamic> json, {int decimals = 2}) =>
      Movement(
        id: json['id'] as String,
        kind: MovementKind.fromApi(json['kind'] as String),
        accountId: json['account_id'] as String,
        categoryId: json['category_id'] as String?,
        transferAccountId: json['transfer_account_id'] as String?,
        amount: Money.fromApi(
          json['amount'] as String,
          json['currency'] as String,
          decimals: decimals,
        ),
        occurredOn: DateTime.parse(json['occurred_on'] as String),
        description: json['description'] as String? ?? '',
        source: json['source'] as String? ?? 'manual',
        hasReceipt: json['has_receipt'] as bool? ?? false,
      );

  final String id;
  final MovementKind kind;
  final String accountId;
  final String? categoryId;
  final String? transferAccountId;
  final Money amount;

  /// The calendar day, with no time.
  final DateTime occurredOn;
  final String description;
  final String source;

  /// Whether it has the photo of its receipt (backend spec 014). Only the
  /// history brings it; an edit answers without it.
  final bool hasReceipt;

  /// Only expenses take a receipt.
  bool get takesReceipt => kind == MovementKind.expense;

  Movement withReceipt({required bool hasReceipt}) => Movement(
    id: id,
    kind: kind,
    accountId: accountId,
    amount: amount,
    occurredOn: occurredOn,
    categoryId: categoryId,
    transferAccountId: transferAccountId,
    description: description,
    source: source,
    hasReceipt: hasReceipt,
  );

  /// Whether the money comes in when looking from [accountId]: an income,
  /// or a transfer that arrives there.
  bool comesInto(String? viewedAccountId) =>
      kind == MovementKind.income ||
      (kind == MovementKind.transfer && transferAccountId == viewedAccountId);
}

/// One page of the history; [nextCursor] is opaque and null on the last.
@immutable
class MovementsPage {
  const MovementsPage({required this.items, this.nextCursor});

  final List<Movement> items;
  final String? nextCursor;
}

/// What `PATCH /v1/transactions/{id}` receives: only what changed. The
/// currency never changes: it is the account's (spec 002, RF-6).
@immutable
class MovementChanges {
  const MovementChanges({
    this.accountId,
    this.categoryId,
    this.amount,
    this.occurredOn,
    this.description,
  });

  final String? accountId;
  final String? categoryId;
  final Money? amount;
  final DateTime? occurredOn;
  final String? description;

  bool get isEmpty =>
      accountId == null &&
      categoryId == null &&
      amount == null &&
      occurredOn == null &&
      description == null;

  Map<String, dynamic> toJson() => {
    'account_id': ?accountId,
    'category_id': ?categoryId,
    'amount': ?amount?.toApi(),
    'occurred_on': ?occurredOn?.toIso8601String().substring(0, 10),
    'description': ?description,
  };
}
