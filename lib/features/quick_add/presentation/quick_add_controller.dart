import 'dart:typed_data';

import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show NotifierProviderFamily;
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/api/idempotency.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/quick_add/data/quick_add_repository.dart';
import 'package:moneymap_app/features/quick_add/domain/amount_entry.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';
import 'package:moneymap_app/features/voice/data/voice_repository.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';

/// What Quick Add holds while the user types.
@immutable
class QuickAddState {
  const QuickAddState({
    required this.idempotencyKey,
    this.kind = EntryKind.expense,
    this.entry = const AmountEntry(),
    this.accountId,
    this.categoryId,
    this.date,
    this.saving = false,
    this.errorCode,
    this.description = '',
    this.voiceEntryId,
    this.receipt,
    this.receiptFailed = false,
  });

  /// The same key for every try of this movement (spec 002: a retry after
  /// a lost connection never registers it twice).
  final String idempotencyKey;
  final EntryKind kind;
  final AmountEntry entry;

  /// Null until the user picks one: the default account is used.
  final String? accountId;
  final String? categoryId;

  /// Null is today.
  final DateTime? date;
  final bool saving;
  final String? errorCode;

  /// What it was ("Almuerzo"), typed or said in a dictation. Optional
  /// (BUG-050).
  final String description;

  /// The dictation this movement comes from, confirmed once it is saved.
  final String? voiceEntryId;

  /// Backend spec 014: the optional photo of the receipt of an expense,
  /// uploaded right after the expense is saved.
  final Uint8List? receipt;

  /// The expense was saved but its receipt could not be uploaded.
  final bool receiptFailed;

  /// The account in use: the one picked, or the default one.
  Account? accountIn(AccountsOverview overview) {
    final accounts = overview.accounts;
    return accounts.where((a) => a.id == accountId).firstOrNull ??
        accounts.where((a) => a.isDefault).firstOrNull ??
        accounts.firstOrNull;
  }

  /// BUG-050: an empty description is fine; a written one needs text.
  bool get descriptionIsValid => DescriptionRules.isValid(description);

  /// BUG-024: an expense larger than what the account has is not saved,
  /// as with transfers and fixed payments. An income has no limit.
  bool exceedsBalance(AccountsOverview overview) {
    final account = accountIn(overview);
    return kind == EntryKind.expense &&
        account != null &&
        entry.value > account.balance.amount;
  }

  bool canSave(AccountsOverview overview) =>
      !saving &&
      entry.isPositive &&
      categoryId != null &&
      descriptionIsValid &&
      accountIn(overview) != null &&
      !exceedsBalance(overview);

  QuickAddState copyWith({
    EntryKind? kind,
    AmountEntry? entry,
    String? accountId,
    String? categoryId,
    bool clearCategory = false,
    DateTime? date,
    bool? saving,
    String? errorCode,
    bool clearError = false,
    String? description,
    Uint8List? receipt,
    bool clearReceipt = false,
    bool? receiptFailed,
  }) => QuickAddState(
    idempotencyKey: idempotencyKey,
    kind: kind ?? this.kind,
    entry: entry ?? this.entry,
    accountId: accountId ?? this.accountId,
    categoryId: clearCategory ? null : categoryId ?? this.categoryId,
    date: date ?? this.date,
    saving: saving ?? this.saving,
    errorCode: clearError ? null : errorCode ?? this.errorCode,
    description: description ?? this.description,
    voiceEntryId: voiceEntryId,
    receipt: clearReceipt ? null : receipt ?? this.receipt,
    receiptFailed: receiptFailed ?? this.receiptFailed,
  );
}

class QuickAddController extends Notifier<QuickAddState> {
  QuickAddController(this.draft);

  /// A dictation to start from (spec 011), or null for an empty Quick Add.
  final VoiceDraft? draft;

  @override
  QuickAddState build() {
    final key = ref.read(idempotencyKeyProvider)();
    final draft = this.draft;
    if (draft == null) return QuickAddState(idempotencyKey: key);
    return QuickAddState(
      idempotencyKey: key,
      kind: draft.kind,
      // Saving cuts it to the account's decimals, like picking an account.
      entry: AmountEntry(
        text: draft.amount?.toString().replaceAll('.', ',') ?? '',
      ).withDecimals(2),
      accountId: draft.accountId,
      categoryId: draft.categoryId,
      date: draft.occurredOn,
      description: draft.description,
      voiceEntryId: draft.entryId,
    );
  }

  /// Expense or income; a category of the other type no longer fits
  /// (spec 007, RF-19).
  void setKind(EntryKind kind) {
    if (kind == state.kind) return;
    // Only expenses take a receipt.
    state = state.copyWith(
      kind: kind,
      clearCategory: true,
      clearError: true,
      clearReceipt: kind != EntryKind.expense,
    );
  }

  /// The photo of the receipt, or null to take it away.
  void setReceipt(Uint8List? photo) => state = photo == null
      ? state.copyWith(clearReceipt: true)
      : state.copyWith(receipt: photo);

  void press(AmountKey key) =>
      state = state.copyWith(entry: state.entry.press(key), clearError: true);

  /// The amount follows the new account's decimals (RF-4, RF-5).
  void selectAccount(Account account) => state = state.copyWith(
    accountId: account.id,
    entry: state.entry.withDecimals(account.balance.decimals),
    clearError: true,
  );

  void selectCategory(String id) =>
      state = state.copyWith(categoryId: id, clearError: true);

  /// What the user types in "Descripción"; it is normalized when saved.
  void setDescription(String text) =>
      state = state.copyWith(description: text, clearError: true);

  void setDate(DateTime date) =>
      state = state.copyWith(date: date, clearError: true);

  /// Registers the movement; on an error keeps everything written and the
  /// same idempotency key.
  Future<bool> save(AccountsOverview overview) async {
    final account = state.accountIn(overview);
    if (account == null || !state.canSave(overview)) return false;
    final entry = state.entry.withDecimals(account.balance.decimals);
    state = state.copyWith(saving: true, clearError: true);
    final String id;
    try {
      id = await ref
          .read(quickAddRepositoryProvider)
          .register(
            NewTransaction(
              kind: state.kind,
              accountId: account.id,
              categoryId: state.categoryId!,
              amount: Money(
                entry.value,
                account.currency,
                decimals: account.balance.decimals,
              ),
              occurredOn: state.date ?? ref.read(clockProvider)(),
              description: DescriptionRules.normalize(state.description),
              source: state.voiceEntryId == null ? 'quick_add' : 'voice',
            ),
            idempotencyKey: state.idempotencyKey,
          );
    } on ApiException catch (error) {
      state = state.copyWith(saving: false, errorCode: error.code);
      return false;
    }
    final voiceEntryId = state.voiceEntryId;
    if (voiceEntryId != null) {
      // Backend spec 012, RF-9. The movement is already saved: a failed
      // link only leaves the dictation unconfirmed.
      try {
        await ref
            .read(voiceRepositoryProvider)
            .confirm(voiceEntryId, transactionId: id);
      } on ApiException {
        // Nothing to show.
      }
    }
    // The expense is already saved: a failed upload only says so, and the
    // receipt can be attached later from the expense (backend spec 014).
    var receiptFailed = false;
    final receipt = state.receipt;
    if (receipt != null && state.kind == EntryKind.expense) {
      try {
        await ref.read(movementsRepositoryProvider).attachReceipt(id, receipt);
      } on ApiException {
        receiptFailed = true;
      }
    }
    // Spec 003, RF-7: the Map and the balances come back recalculated.
    ref.invalidate(accountsOverviewProvider);
    refreshMap(ref);
    state = state.copyWith(saving: false, receiptFailed: receiptFailed);
    return true;
  }
}

final NotifierProviderFamily<QuickAddController, QuickAddState, VoiceDraft?>
quickAddControllerProvider = NotifierProvider.autoDispose
    .family<QuickAddController, QuickAddState, VoiceDraft?>(
      QuickAddController.new,
    );
