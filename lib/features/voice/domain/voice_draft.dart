import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';
import 'package:moneymap_app/features/voice/domain/voice_entry.dart';

/// A dictated movement ready for Quick Add: the extraction checked against
/// the user's accounts and categories. Null fields are the ones the user
/// still has to fill.
@immutable
class VoiceDraft {
  const VoiceDraft({
    required this.entryId,
    required this.kind,
    this.transcript = '',
    this.amount,
    this.accountId,
    this.categoryId,
    this.occurredOn,
    this.description = '',
    this.currencyWithoutAccount,
  });

  /// Spec 002, RF-11 and RF-12: a currency the phrase names picks an
  /// account in it; with none, [currencyWithoutAccount] says which one is
  /// missing and no account is chosen.
  ///
  /// [index] is which of the phrase's movements.
  factory VoiceDraft.resolve(
    VoiceEntry entry,
    AccountsOverview overview,
    List<TransactionCategory> categories, {
    int index = 0,
  }) {
    final e = (entry.extraction ?? const VoiceExtraction()).all[index];
    final kind = e.kind ?? EntryKind.expense;
    final accounts = overview.accounts;
    final said = accounts.where((a) => a.id == e.accountId).firstOrNull;
    final currency = e.currency;
    String? accountId;
    String? without;
    if (currency == null || said?.currency == currency) {
      accountId = said?.id;
    } else {
      final inCurrency = accounts.where((a) => a.currency == currency);
      accountId =
          (inCurrency.where((a) => a.isDefault).firstOrNull ??
                  inCurrency.firstOrNull)
              ?.id;
      if (accountId == null) without = currency;
    }
    final type = kind == EntryKind.expense
        ? CategoryType.expense
        : CategoryType.income;
    return VoiceDraft(
      entryId: entry.id,
      transcript: entry.transcript ?? '',
      kind: kind,
      amount: e.amount != null && e.amount! > Decimal.zero ? e.amount : null,
      accountId: accountId,
      categoryId: categories
          .where((c) => c.id == e.categoryId && c.type == type)
          .firstOrNull
          ?.id,
      occurredOn: e.occurredOn,
      description: e.description ?? '',
      currencyWithoutAccount: without,
    );
  }

  final String entryId;
  final String transcript;
  final EntryKind kind;
  final Decimal? amount;
  final String? accountId;
  final String? categoryId;

  /// Null is today.
  final DateTime? occurredOn;
  final String description;
  final String? currencyWithoutAccount;

  // By value: Quick Add keeps one state per draft, and the screen builds
  // the draft again on every frame.
  @override
  bool operator ==(Object other) =>
      other is VoiceDraft &&
      other.entryId == entryId &&
      other.kind == kind &&
      other.amount == amount &&
      other.accountId == accountId &&
      other.categoryId == categoryId &&
      other.occurredOn == occurredOn &&
      other.description == description &&
      other.currencyWithoutAccount == currencyWithoutAccount;

  @override
  int get hashCode => Object.hash(
    entryId,
    kind,
    amount,
    accountId,
    categoryId,
    occurredOn,
    description,
    currencyWithoutAccount,
  );

  /// RF-12, "registrarlo en otra cuenta": the amount was in a currency
  /// that account does not have, so the user types what they paid.
  VoiceDraft inAnotherAccount() => VoiceDraft(
    entryId: entryId,
    transcript: transcript,
    kind: kind,
    categoryId: categoryId,
    occurredOn: occurredOn,
    description: description,
  );
}
