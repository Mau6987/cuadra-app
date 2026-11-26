import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/accounts/domain/account_validation.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';

/// What the detail of a movement holds while the user fixes it.
@immutable
class MovementEdit {
  const MovementEdit({
    required this.accountId,
    required this.categoryId,
    required this.occurredOn,
    required this.description,
    required this.amountText,
    required this.decimals,
  });

  factory MovementEdit.of(Movement movement) => MovementEdit(
    accountId: movement.accountId,
    categoryId: movement.categoryId,
    occurredOn: movement.occurredOn,
    description: movement.description,
    amountText: MoneyFormat.number(movement.amount),
    decimals: movement.amount.decimals,
  );

  final String accountId;
  final String? categoryId;
  final DateTime occurredOn;
  final String description;
  final String amountText;
  final int decimals;

  Decimal? get amount => parseOpeningBalance(amountText, decimals: decimals);

  /// BUG-004 and BUG-005: the description is optional; when written, it needs
  /// letters or digits, not only symbols or emojis.
  bool get descriptionIsValid => DescriptionRules.isValid(description);

  bool get isValid {
    final value = amount;
    return value != null && value > Decimal.zero && descriptionIsValid;
  }

  MovementEdit copyWith({
    String? accountId,
    String? categoryId,
    DateTime? occurredOn,
    String? description,
    String? amountText,
  }) => MovementEdit(
    accountId: accountId ?? this.accountId,
    categoryId: categoryId ?? this.categoryId,
    occurredOn: occurredOn ?? this.occurredOn,
    description: description ?? this.description,
    amountText: amountText ?? this.amountText,
    decimals: decimals,
  );

  /// Only what differs from [movement]: the PATCH sends nothing else.
  MovementChanges changesFrom(Movement movement) {
    final value = amount!;
    final description = DescriptionRules.normalize(this.description);
    return MovementChanges(
      accountId: accountId == movement.accountId ? null : accountId,
      categoryId: categoryId == movement.categoryId ? null : categoryId,
      occurredOn: occurredOn == movement.occurredOn ? null : occurredOn,
      description: description == movement.description ? null : description,
      amount: value == movement.amount.amount
          ? null
          : Money(value, movement.amount.currency, decimals: decimals),
    );
  }
}
