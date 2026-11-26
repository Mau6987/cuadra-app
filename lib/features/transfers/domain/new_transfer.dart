import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';

/// What `POST /v1/transactions` receives for a transfer (spec 002, RF-7):
/// from one account to another of the same currency, with no category.
/// The currency is not sent: it is the accounts'.
@immutable
class NewTransfer {
  const NewTransfer({
    required this.fromAccountId,
    required this.toAccountId,
    required this.amount,
    required this.occurredOn,
    this.description = '',
  });

  final String fromAccountId;
  final String toAccountId;
  final Money amount;

  /// A calendar day in the user's time zone; only the date is sent.
  final DateTime occurredOn;
  final String description;

  Map<String, dynamic> toJson() => {
    'kind': 'transfer',
    'account_id': fromAccountId,
    'transfer_account_id': toAccountId,
    'amount': amount.toApi(),
    'occurred_on': _day(occurredOn),
    if (description.trim().isNotEmpty) 'description': description.trim(),
    'source': 'manual',
  };

  static String _day(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';
}
