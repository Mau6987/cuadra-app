import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/api/idempotency.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';
import 'package:moneymap_app/features/quick_add/domain/amount_entry.dart';
import 'package:moneymap_app/features/transfers/data/transfers_repository.dart';
import 'package:moneymap_app/features/transfers/domain/new_transfer.dart';

/// What "Transferir" holds while the user types.
@immutable
class TransferState {
  const TransferState({
    required this.idempotencyKey,
    this.entry = const AmountEntry(),
    this.fromId,
    this.toId,
    this.date,
    this.saving = false,
    this.errorCode,
  });

  /// The same key for every try of this transfer: a retry after a lost
  /// connection never moves the money twice.
  final String idempotencyKey;
  final AmountEntry entry;

  /// Null until the user picks one: the default account is used.
  final String? fromId;

  /// Null until the user picks one, or when the origin changed currency.
  final String? toId;

  /// Null is today.
  final DateTime? date;
  final bool saving;
  final String? errorCode;

  /// The origin: the one picked, or the default account.
  Account? fromIn(AccountsOverview overview) {
    final accounts = overview.accounts;
    return accounts.where((a) => a.id == fromId).firstOrNull ??
        accounts.where((a) => a.isDefault).firstOrNull ??
        accounts.firstOrNull;
  }

  /// RF-7: only the other accounts of the origin's currency.
  List<Account> destinationsIn(AccountsOverview overview) {
    final from = fromIn(overview);
    if (from == null) return const [];
    return [
      for (final account in overview.accounts)
        if (account.id != from.id && account.currency == from.currency) account,
    ];
  }

  Account? toIn(AccountsOverview overview) =>
      destinationsIn(overview).where((a) => a.id == toId).firstOrNull;

  /// BUG-029: more than the origin has; the API refuses it too.
  bool exceedsIn(AccountsOverview overview) {
    final from = fromIn(overview);
    return from != null && entry.value > from.balance.amount;
  }

  bool canSave(AccountsOverview overview) =>
      !saving &&
      entry.isPositive &&
      toIn(overview) != null &&
      !exceedsIn(overview);

  TransferState copyWith({
    AmountEntry? entry,
    String? fromId,
    String? toId,
    bool clearTo = false,
    DateTime? date,
    bool? saving,
    String? errorCode,
    bool clearError = false,
  }) => TransferState(
    idempotencyKey: idempotencyKey,
    entry: entry ?? this.entry,
    fromId: fromId ?? this.fromId,
    toId: clearTo ? null : toId ?? this.toId,
    date: date ?? this.date,
    saving: saving ?? this.saving,
    errorCode: clearError ? null : errorCode ?? this.errorCode,
  );
}

class TransferController extends Notifier<TransferState> {
  @override
  TransferState build() =>
      TransferState(idempotencyKey: ref.read(idempotencyKeyProvider)());

  void press(AmountKey key) =>
      state = state.copyWith(entry: state.entry.press(key), clearError: true);

  /// The amount follows the origin's decimals; a destination of another
  /// currency no longer fits (RF-7).
  void selectFrom(Account account, AccountsOverview overview) {
    final to = state.toIn(overview);
    state = state.copyWith(
      fromId: account.id,
      entry: state.entry.withDecimals(account.balance.decimals),
      clearTo:
          to == null || to.id == account.id || to.currency != account.currency,
      clearError: true,
    );
  }

  void selectTo(Account account) =>
      state = state.copyWith(toId: account.id, clearError: true);

  void setDate(DateTime date) =>
      state = state.copyWith(date: date, clearError: true);

  /// Registers the transfer; on an error keeps everything written and the
  /// same idempotency key.
  Future<bool> save(AccountsOverview overview) async {
    final from = state.fromIn(overview);
    final to = state.toIn(overview);
    if (from == null || to == null || !state.canSave(overview)) return false;
    final entry = state.entry.withDecimals(from.balance.decimals);
    state = state.copyWith(saving: true, clearError: true);
    try {
      await ref
          .read(transfersRepositoryProvider)
          .register(
            NewTransfer(
              fromAccountId: from.id,
              toAccountId: to.id,
              amount: Money(
                entry.value,
                from.currency,
                decimals: from.balance.decimals,
              ),
              occurredOn: state.date ?? ref.read(clockProvider)(),
            ),
            idempotencyKey: state.idempotencyKey,
          );
    } on ApiException catch (error) {
      state = state.copyWith(saving: false, errorCode: error.code);
      return false;
    }
    // The balances of both accounts come back from the API.
    ref.invalidate(accountsOverviewProvider);
    refreshMap(ref);
    state = state.copyWith(saving: false);
    return true;
  }
}

final NotifierProvider<TransferController, TransferState>
transferControllerProvider =
    NotifierProvider.autoDispose<TransferController, TransferState>(
      TransferController.new,
    );
