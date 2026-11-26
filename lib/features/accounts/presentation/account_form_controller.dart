import 'package:decimal/decimal.dart';
import 'package:flutter/foundation.dart' show immutable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/money/currency.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/domain/account.dart';
import 'package:moneymap_app/features/accounts/domain/account_validation.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/map/presentation/map_refresh.dart';

/// What the "Nueva cuenta" form holds, or the edit of [editing].
@immutable
class AccountFormState {
  const AccountFormState({
    this.catalog,
    this.editing,
    this.type = AccountType.cash,
    this.name = '',
    this.balanceText = '',
    this.last4 = '',
    this.institutionCode,
    this.currency,
    this.saving = false,
    this.submitted = false,
    this.institutionError = false,
    this.errorCode,
  });

  final CurrencyCatalog? catalog;
  final Account? editing;
  final AccountType type;
  final String name;
  final String balanceText;
  final String last4;
  final String? institutionCode;
  final CurrencyInfo? currency;
  final bool saving;

  /// After the first "Guardar", wrong fields show their error.
  final bool submitted;

  /// A card with a bank catalog has to choose one.
  final bool institutionError;

  /// The API's `code` of the last failed save.
  final String? errorCode;

  bool get isEdit => editing != null;

  AccountNameError? get nameError => validateAccountName(name);

  Last4Error? get last4Error =>
      type == AccountType.card && !isEdit ? validateLast4(last4) : null;

  Decimal? get openingBalance => currency == null
      ? null
      : parseOpeningBalance(balanceText, decimals: currency!.decimals);

  bool get isValid =>
      currency != null &&
      nameError == null &&
      last4Error == null &&
      (isEdit || openingBalance != null);

  AccountFormState copyWith({
    CurrencyCatalog? catalog,
    Account? editing,
    AccountType? type,
    String? name,
    String? balanceText,
    String? last4,
    String? institutionCode,
    CurrencyInfo? currency,
    bool? saving,
    bool? submitted,
    bool? institutionError,
    String? errorCode,
    bool clearError = false,
    bool clearInstitution = false,
  }) => AccountFormState(
    catalog: catalog ?? this.catalog,
    editing: editing ?? this.editing,
    type: type ?? this.type,
    name: name ?? this.name,
    balanceText: balanceText ?? this.balanceText,
    last4: last4 ?? this.last4,
    institutionCode: clearInstitution
        ? null
        : institutionCode ?? this.institutionCode,
    currency: currency ?? this.currency,
    saving: saving ?? this.saving,
    submitted: submitted ?? this.submitted,
    institutionError:
        !clearInstitution && (institutionError ?? this.institutionError),
    errorCode: clearError ? null : errorCode ?? this.errorCode,
  );
}

class AccountFormController extends Notifier<AccountFormState> {
  @override
  AccountFormState build() => const AccountFormState();

  /// A new account in the main currency (RF-2), or the edit of [editing].
  void start(CurrencyCatalog catalog, {Account? editing}) {
    state = editing == null
        ? AccountFormState(catalog: catalog, currency: catalog.main)
        : AccountFormState(
            catalog: catalog,
            editing: editing,
            type: editing.type,
            name: editing.name,
            currency: catalog[editing.currency],
          );
  }

  void setType(AccountType type) => state = state.copyWith(
    type: type,
    institutionError: false,
    clearError: true,
  );

  void setName(String name) =>
      state = state.copyWith(name: name, clearError: true);

  void setBalance(String text) =>
      state = state.copyWith(balanceText: text, clearError: true);

  void setLast4(String last4) =>
      state = state.copyWith(last4: last4, clearError: true);

  void setInstitution(String code) => state = state.copyWith(
    institutionCode: code,
    institutionError: false,
    clearError: true,
  );

  void setCurrency(CurrencyInfo currency) => state = state.copyWith(
    currency: currency,
    clearInstitution: true,
    clearError: true,
  );

  /// Saves and answers whether it worked; on an error the form keeps what
  /// the user wrote (RF-16).
  Future<bool> save() async {
    state = state.copyWith(
      submitted: true,
      institutionError: false,
      clearError: true,
    );
    if (!state.isValid || state.saving) return false;
    state = state.copyWith(saving: true);
    // A card's entity is required when the currency has a bank catalog. The
    // catalog is loaded by the field; if it fails, the card can still be
    // saved as a custom one (as onboarding does).
    if (!state.isEdit && state.type == AccountType.card) {
      final code = state.currency!.code;
      List<Institution> banks;
      try {
        banks = await ref.read(institutionsProvider(code).future);
      } on ApiException {
        banks = const [];
      }
      if (banks.isNotEmpty && state.institutionCode == null) {
        state = state.copyWith(saving: false, institutionError: true);
        return false;
      }
    }
    try {
      await (state.isEdit ? _update() : _create());
    } on ApiException catch (error) {
      state = state.copyWith(saving: false, errorCode: error.code);
      return false;
    }
    ref.invalidate(accountsOverviewProvider);
    refreshMap(ref);
    state = state.copyWith(saving: false);
    return true;
  }

  Future<void> _create() {
    final currency = state.currency!;
    final last4 = state.last4.trim();
    return ref
        .read(accountsRepositoryProvider)
        .create(
          AccountDraft(
            name: state.name.trim(),
            type: state.type,
            openingBalance: Money(
              state.openingBalance!,
              currency.code,
              decimals: currency.decimals,
            ),
            institutionCode: state.institutionCode,
            last4: last4.isEmpty ? null : last4,
          ),
          state.catalog!,
        );
  }

  Future<void> _update() {
    final editing = state.editing!;
    final name = state.name.trim();
    final currency = state.currency!.code;
    // The API answers an empty PATCH with `validation_error`.
    if (name == editing.name && currency == editing.currency) {
      return Future.value();
    }
    return ref
        .read(accountsRepositoryProvider)
        .update(
          editing.id,
          catalog: state.catalog!,
          name: name == editing.name ? null : name,
          currency: currency == editing.currency ? null : currency,
        );
  }
}

final NotifierProvider<AccountFormController, AccountFormState>
accountFormControllerProvider =
    NotifierProvider.autoDispose<AccountFormController, AccountFormState>(
      AccountFormController.new,
    );
