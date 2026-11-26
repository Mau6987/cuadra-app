import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';

/// How often a fixed income or expense repeats (backend spec 002, RF-30).
enum RecurringFrequency {
  weekly,
  biweekly,
  monthly,
  yearly;

  static RecurringFrequency fromApi(String value) => RecurringFrequency.values
      .firstWhere((f) => f.name == value, orElse: () => monthly);
}

/// One fixed income or expense of `GET /v1/recurring-rules`, in its
/// currency (backend spec 002, RF-29). It may have no account: the account
/// is picked when it is paid (BUG-027).
@immutable
class RecurringRule {
  const RecurringRule({
    required this.id,
    required this.accountId,
    required this.categoryId,
    required this.type,
    required this.amount,
    required this.description,
    required this.frequency,
    required this.nextDueOn,
    this.pendingDates = const [],
    this.hasReceipt = false,
  });

  factory RecurringRule.fromJson(
    Map<String, dynamic> json, {
    int decimals = 2,
  }) => RecurringRule(
    id: json['id'] as String,
    accountId: json['account_id'] as String?,
    categoryId: json['category_id'] as String,
    type: CategoryType.fromApi(json['type'] as String),
    amount: Money.fromApi(
      json['amount'] as String,
      json['currency'] as String,
      decimals: decimals,
    ),
    description: json['description'] as String,
    frequency: RecurringFrequency.fromApi(json['frequency'] as String),
    nextDueOn: DateTime.parse(json['next_due_on'] as String),
    // A backend without RF-23 does not send it.
    pendingDates: [
      for (final date in json['pending_dates'] as List<dynamic>? ?? const [])
        DateTime.parse(date as String),
    ],
    hasReceipt: json['has_receipt'] as bool? ?? false,
  );

  final String id;

  /// The suggested account; null when it is picked on each payment.
  final String? accountId;
  final String categoryId;

  /// The type of its category: an income or an expense.
  final CategoryType type;
  final Money amount;
  final String description;
  final RecurringFrequency frequency;
  final DateTime nextDueOn;

  /// The times to pay, the oldest first (backend spec 003, RF-23): what is
  /// overdue and what falls in this period, as "Cuentas por pagar" adds them.
  final List<DateTime> pendingDates;

  /// Whether it has the photo of its receipt.
  final bool hasReceipt;

  String get currency => amount.currency;

  RecurringRule withReceipt({required bool hasReceipt}) => RecurringRule(
    id: id,
    accountId: accountId,
    categoryId: categoryId,
    type: type,
    amount: amount,
    description: description,
    frequency: frequency,
    nextDueOn: nextDueOn,
    pendingDates: pendingDates,
    hasReceipt: hasReceipt,
  );
}

/// One time to pay of a fixed expense. `after` is the date paid before it;
/// without one, this is the one that can be paid.
typedef RecurringOccurrence = ({
  RecurringRule rule,
  DateTime dueOn,
  DateTime? after,
});

/// Every time to pay of [rules], the oldest first. A rule is paid one time
/// at a time, so only the first of each can be paid.
List<RecurringOccurrence> recurringOccurrences(List<RecurringRule> rules) {
  final occurrences = <RecurringOccurrence>[];
  for (final rule in rules) {
    final dates = rule.pendingDates.isEmpty
        ? [rule.nextDueOn]
        : rule.pendingDates;
    for (var i = 0; i < dates.length; i++) {
      occurrences.add((
        rule: rule,
        dueOn: dates[i],
        after: i == 0 ? null : dates[i - 1],
      ));
    }
  }
  occurrences.sort((a, b) {
    final byDate = a.dueOn.compareTo(b.dueOn);
    return byDate != 0 ? byDate : a.rule.id.compareTo(b.rule.id);
  });
  return occurrences;
}

/// What the form sends: a new one goes with its currency and no account,
/// which is picked when it is paid (BUG-027). On an edit only what changed
/// goes (RF-30); the currency does not change.
@immutable
class RecurringDraft {
  const RecurringDraft({
    required this.categoryId,
    required this.amount,
    required this.description,
    required this.frequency,
    this.startDate,
    this.accountId,
  });

  /// Kept on an edit; a new one has none.
  final String? accountId;
  final String categoryId;
  final Money amount;
  final String description;
  final RecurringFrequency frequency;

  /// Only when it is created; null is today.
  final DateTime? startDate;

  Map<String, dynamic> toCreateJson() => {
    if (accountId != null)
      'account_id': accountId
    else
      'currency': amount.currency,
    'category_id': categoryId,
    'amount': amount.toApi(),
    'description': description.trim(),
    'frequency': frequency.name,
    'start_date': ?startDate?.toIso8601String().substring(0, 10),
  };

  /// The fields that differ from [rule].
  Map<String, dynamic> toUpdateJson(RecurringRule rule) => {
    if (accountId != null && accountId != rule.accountId)
      'account_id': accountId,
    if (categoryId != rule.categoryId) 'category_id': categoryId,
    if (amount.amount != rule.amount.amount) 'amount': amount.toApi(),
    if (description.trim() != rule.description)
      'description': description.trim(),
    if (frequency != rule.frequency) 'frequency': frequency.name,
  };
}

/// The amount typed in the form: positive and with the currency's
/// decimals; null when it is not.
Decimal? parseRecurringAmount(String text, {required int decimals}) {
  final value = MoneyFormat.parse(text, decimals: decimals);
  if (value == null || value <= Decimal.zero) return null;
  final scaled = value.shift(decimals);
  return scaled == scaled.truncate() ? value : null;
}
