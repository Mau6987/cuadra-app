import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// Quick Add registers expenses and incomes; transfers have their own
/// screen.
enum EntryKind { expense, income }

/// What `POST /v1/transactions` receives from Quick Add. The currency is
/// not sent: it is the account's (spec 002, RF-4).
@immutable
class NewTransaction {
  const NewTransaction({
    required this.kind,
    required this.accountId,
    required this.categoryId,
    required this.amount,
    required this.occurredOn,
    this.description = '',
    this.source = 'quick_add',
  });

  final EntryKind kind;
  final String accountId;
  final String categoryId;
  final Money amount;

  /// A calendar day in the user's time zone; only the date is sent.
  final DateTime occurredOn;
  final String description;

  /// `quick_add`, or `voice` when it came from a dictation (backend spec
  /// 012, RF-9).
  final String source;

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'account_id': accountId,
    'category_id': categoryId,
    'amount': amount.toApi(),
    'occurred_on': _day(occurredOn),
    if (description.trim().isNotEmpty) 'description': description.trim(),
    'source': source,
  };

  static String _day(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
