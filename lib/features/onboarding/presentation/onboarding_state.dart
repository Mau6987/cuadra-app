import 'package:decimal/decimal.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

part 'onboarding_state.freezed.dart';

/// The onboarding screens, in order (mockups 05a to 05f).
///
/// [card] is part of step 3 ("¿Dónde está tu dinero?"), so the progress bar
/// has seven segments, like the mockup: see [progress].
enum OnboardingStep {
  country,
  currency,
  accounts,
  card,
  period,
  income,
  expenses,
  ready;

  /// Segments in the progress bar.
  static const progressTotal = 7;

  /// This screen's segment, from 0: the card shares the accounts' one.
  int get progress => switch (this) {
    country => 0,
    currency => 1,
    accounts || card => 2,
    period => 3,
    income => 4,
    expenses => 5,
    ready => 6,
  };
}

/// A fixed expense of step 4: one of the examples (rent, utilities,
/// transport) or one the user added.
@freezed
abstract class ExpenseDraft with _$ExpenseDraft {
  const factory ExpenseDraft({
    /// `template_key` of its category; [CategoryKeys.otherExpense] for the
    /// ones the user adds.
    required String categoryKey,

    /// Stable id for the row, so its field keeps its text.
    required String id,

    /// What the user wrote as its name; empty for the examples, which use
    /// their category's name.
    @Default('') String name,
    @Default('') String amountText,
    @Default(true) bool checked,

    /// Already saved: a retry does not create it twice (RF-11).
    @Default(false) bool saved,

    /// How often it repeats and when it is due first (BUG-032), so it is
    /// reminded. Null is today, shown as such and changeable.
    @Default(RecurringFrequency.monthly) RecurringFrequency frequency,
    DateTime? dueOn,
  }) = _ExpenseDraft;
}

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(false) bool loading,
    @Default(false) bool saving,

    /// API error `code` of the last failed step, if any.
    String? errorCode,

    @Default([]) List<Country> countries,
    @Default([]) List<CurrencyOption> currencies,
    @Default([]) List<Institution> institutions,
    @Default([]) List<Category> categories,

    String? countryCode,
    String? currencyCode,

    /// The main currency the API already has (RF-11: not saved twice).
    String? savedCurrency,

    // Step 2
    @Default('') String cashText,
    String? institutionCode,
    @Default(false) bool customCard,
    @Default('') String customCardName,
    @Default('') String last4,
    @Default('') String cardBalanceText,
    @Default(false) bool cashSaved,
    @Default(false) bool cardSaved,

    /// The accounts already created and the opening balance they were saved
    /// with: going back, a new amount corrects them (BUG-036).
    String? cashAccountId,
    String? cardAccountId,
    String? savedCash,
    String? savedCardBalance,

    /// The card filled on "Tu tarjeta", not sent yet: "Continuar" on "¿Dónde
    /// está tu dinero?" saves it after the cash, so the cash stays editable.
    @Default(false) bool cardReady,

    // "¿Cada cuánto planificas?"
    @Default(PeriodType.monthly) PeriodType periodType,

    // Step 3
    @Default('') String incomeText,
    @Default(CategoryKeys.salary) String incomeCategoryKey,
    @Default(false) bool incomeSaved,

    // Step 4
    @Default([]) List<ExpenseDraft> expenses,

    OnboardingSummary? summary,
  }) = _OnboardingState;

  const OnboardingState._();

  Country? get country =>
      countries.where((c) => c.code == countryCode).firstOrNull;

  CurrencyOption? get currency =>
      currencies.where((c) => c.code == currencyCode).firstOrNull;

  /// The currency the country suggests ("SUGERIDA").
  String? get suggestedCurrency => country?.currency;

  int get decimals => currency?.decimals ?? 2;

  String get symbol => currency?.symbol ?? currencyCode ?? '';

  bool get hasCard => customCard || institutionCode != null;

  Institution? get institution =>
      institutions.where((i) => i.code == institutionCode).firstOrNull;

  Decimal? amount(String text) => MoneyFormat.parse(text, decimals: decimals);

  Money money(Decimal amount) =>
      Money(amount, currencyCode ?? '', decimals: decimals);

  /// The cash the user wrote, or zero.
  Money get cash => money(amount(cashText) ?? Decimal.zero);

  /// The card's balance once it is filled on its screen, or zero.
  Money get cardBalance => money(
    (cardReady || cardSaved)
        ? amount(cardBalanceText) ?? Decimal.zero
        : Decimal.zero,
  );

  /// What the user starts with: the cash plus the card, both in the main
  /// currency (BUG-035). A preview; the real balance comes from the API.
  Money get total => money(cash.amount + cardBalance.amount);

  AmountError? amountError(String text, {bool positive = false}) =>
      OnboardingValidation.amount(text, decimals: decimals, positive: positive);

  AmountError? get cashError => amountError(cashText);

  /// Only the custom card asks for its bank's name.
  NameError? get cardNameError => hasCard && customCard
      ? OnboardingValidation.name(
          customCardName,
          maxLength: OnboardingValidation.bankNameMaxLength,
        )
      : null;

  bool get last4Error => hasCard && !OnboardingValidation.isValidLast4(last4);

  AmountError? get cardBalanceError =>
      hasCard ? amountError(cardBalanceText) : null;

  /// "Continuar" on "¿Dónde está tu dinero?": only the cash is checked
  /// there; the card's fields are on its own screen.
  bool get canContinueFromCash => !saving && cashError == null;

  /// BUG-023: a card needs its balance typed, even if it is 0, so it is
  /// never added with Bs 0 by leaving the field empty.
  bool get cardBalanceMissing => hasCard && cardBalanceText.trim().isEmpty;

  bool get canSaveAccounts =>
      !saving &&
      cashError == null &&
      cardNameError == null &&
      !last4Error &&
      cardBalanceError == null &&
      !cardBalanceMissing;

  Decimal? get income => amount(incomeText);

  AmountError? get incomeError => amountError(incomeText, positive: true);

  /// Empty is fine: the income is optional and "Continuar" just goes on.
  bool get canSaveIncome =>
      !saving && (incomeText.trim().isEmpty || incomeError == null);

  AmountError? expenseAmountError(ExpenseDraft expense) =>
      amountError(expense.amountText, positive: true);

  /// A fixed expense the user adds needs a name once it has an amount.
  NameError? expenseNameError(ExpenseDraft expense) {
    if (!expense.id.startsWith('custom') ||
        !expense.checked ||
        expense.amountText.trim().isEmpty) {
      return null;
    }
    return OnboardingValidation.name(
      expense.name,
      maxLength: OnboardingValidation.expenseNameMaxLength,
    );
  }

  bool get canSaveExpenses =>
      !saving &&
      expenses.every(
        (e) =>
            !e.checked ||
            (expenseAmountError(e) == null && expenseNameError(e) == null),
      );

  Category? categoryFor(String key) =>
      categories.where((c) => c.templateKey == key).firstOrNull;

  /// The expenses that will be saved: checked, with an amount and a real
  /// name. One named "-" or "🐶" is not added to "Comprometido" (BUG-002).
  List<ExpenseDraft> get chosenExpenses => [
    for (final expense in expenses)
      if (expense.checked &&
          expenseAmountError(expense) == null &&
          expenseNameError(expense) == null &&
          (amount(expense.amountText) ?? Decimal.zero) > Decimal.zero)
        expense,
  ];

  /// What the chosen expenses add up to, all in the main currency. A preview
  /// of what the user typed; the real Comprometido comes from the API.
  Money get committedPreview => money(
    chosenExpenses.fold(
      Decimal.zero,
      (sum, expense) => sum + amount(expense.amountText)!,
    ),
  );
}
