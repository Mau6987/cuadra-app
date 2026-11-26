import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';

/// Keeps what the user typed in every step and saves each step once.
///
/// RF-11: when a save fails, what was written stays and a retry only sends
/// what is still missing (the `…Saved` flags). RF-10: [start] asks the API
/// what was saved before, so a new session resumes at the first missing step.
class OnboardingController extends Notifier<OnboardingState> {
  static const _defaultCountry = 'BO';

  var _nextExpenseId = 0;

  OnboardingRepository get _repository =>
      ref.read(onboardingRepositoryProvider);

  @override
  OnboardingState build() => OnboardingState(expenses: _exampleExpenses());

  List<ExpenseDraft> _exampleExpenses() => [
    for (final key in const [
      CategoryKeys.housing,
      CategoryKeys.utilities,
      CategoryKeys.transport,
    ])
      ExpenseDraft(categoryKey: key, id: key, checked: false),
  ];

  /// Loads the status and the catalog, and answers where to go: `null` when
  /// the onboarding already finished (RF-1).
  Future<OnboardingStep?> start() async {
    // A fresh start: another person may have used the app in this session.
    state = OnboardingState(loading: true, expenses: _exampleExpenses());
    try {
      final status = await _repository.status();
      if (status.completed) {
        state = state.copyWith(loading: false);
        return null;
      }
      final (countries, currencies) = await (
        _repository.countries(),
        _repository.currencies(),
      ).wait;
      final saved = status.mainCurrency;
      final country =
          countries
              .where((c) => saved != null && c.currency == saved)
              .firstOrNull ??
          countries.where((c) => c.code == _defaultCountry).firstOrNull ??
          countries.firstOrNull;
      state = state.copyWith(
        countries: countries,
        currencies: currencies,
        countryCode: country?.code,
        currencyCode: saved ?? country?.currency ?? 'BOB',
        savedCurrency: saved,
        cashSaved: status.accounts > 0,
        cardSaved: status.accounts > 0,
        incomeSaved: status.incomeRules > 0,
      );
      await _loadInstitutions();
      if (saved != null) await _loadCategories();
      state = state.copyWith(loading: false);
      if (saved == null) return OnboardingStep.country;
      if (status.accounts == 0) return OnboardingStep.accounts;
      // The status doesn't say whether the period was chosen: asking again
      // costs one tap and keeps what the user picks now.
      if (status.incomeRules == 0 && status.expenseRules == 0) {
        return OnboardingStep.period;
      }
      if (status.expenseRules == 0) return OnboardingStep.expenses;
      return OnboardingStep.ready;
    } on ApiException catch (error) {
      state = state.copyWith(loading: false, errorCode: error.code);
      rethrow;
    }
  }

  void clearError() => state = state.copyWith(errorCode: null);

  // Step "country" (05a): suggests the currency and the banks.
  Future<void> selectCountry(String code) async {
    final country = state.countries.where((c) => c.code == code).firstOrNull;
    state = state.copyWith(
      countryCode: code,
      currencyCode: country?.currency ?? state.currencyCode,
      institutionCode: null,
    );
    await _loadInstitutions();
  }

  // Step 1 (05): the main currency.
  void selectCurrency(String code) =>
      state = state.copyWith(currencyCode: code, errorCode: null);

  Future<bool> saveCurrency() => _save(() async {
    final code = state.currencyCode;
    if (code == null) return;
    if (state.savedCurrency != code) {
      await _repository.saveMainCurrency(code);
      state = state.copyWith(savedCurrency: code);
    }
    // RF-12: the API seeded the categories with the currency.
    if (state.categories.isEmpty) await _loadCategories();
  });

  // Step 2 (05b): cash and one card.
  void setCash(String text) =>
      state = state.copyWith(cashText: text, errorCode: null);

  void selectInstitution(String? code) => state = state.copyWith(
    institutionCode: state.institutionCode == code ? null : code,
    customCard: false,
    errorCode: null,
  );

  /// A bank from "Otros": chosen, never toggled off like a tile.
  void chooseInstitution(String code) => state = state.copyWith(
    institutionCode: code,
    customCard: false,
    errorCode: null,
  );

  /// "Personalizado": a bank or wallet that is not in the catalog.
  void selectCustomCard() => state = state.copyWith(
    customCard: true,
    institutionCode: null,
    errorCode: null,
  );

  /// "Escribir manual" / "Elegir del catálogo" on the card screen.
  void toggleCustomCard() => state = state.copyWith(
    customCard: !state.customCard,
    institutionCode: null,
    errorCode: null,
  );

  /// "Solo efectivo por ahora": no card, only the cash.
  void clearCard() => state = state.copyWith(
    institutionCode: null,
    customCard: false,
    cardReady: false,
    errorCode: null,
  );

  void setCustomCardName(String text) =>
      state = state.copyWith(customCardName: text, errorCode: null);

  void setLast4(String text) =>
      state = state.copyWith(last4: text, errorCode: null);

  void setCardBalance(String text) =>
      state = state.copyWith(cardBalanceText: text, errorCode: null);

  /// "Guardar tarjeta": nothing is sent yet. Back on "¿Dónde está tu
  /// dinero?" the cash can still be written; "Continuar" saves both.
  void confirmCard() =>
      state = state.copyWith(cardReady: true, errorCode: null);

  /// "Cambiar" on a card that is not saved yet: back to its fields.
  void editCard() => state = state.copyWith(cardReady: false, errorCode: null);

  /// Cash first, so it is the default account (RF-3); then the card.
  Future<bool> saveAccounts({
    required String cashName,
    required String Function(String bank) cardName,
  }) => _save(() async {
    if (!state.cashSaved) {
      final id = await _repository.createAccount(
        NewAccount.cash(name: cashName, openingBalance: state.cash),
      );
      state = state.copyWith(
        cashSaved: true,
        cashAccountId: id,
        savedCash: state.cash.toApi(),
      );
    } else if (state.cashAccountId case final id?
        when state.cash.toApi() != state.savedCash) {
      // Back on this step with another amount: the account is corrected,
      // not created twice (BUG-036).
      await _repository.updateOpeningBalance(id, state.cash);
      state = state.copyWith(savedCash: state.cash.toApi());
    }
    final cardBalance = state.money(
      state.amount(state.cardBalanceText) ?? Decimal.zero,
    );
    if (state.cardSaved) {
      if (state.cardAccountId case final id?
          when cardBalance.toApi() != state.savedCardBalance) {
        await _repository.updateOpeningBalance(id, cardBalance);
        state = state.copyWith(savedCardBalance: cardBalance.toApi());
      }
    } else if (state.hasCard) {
      final bank = state.customCard
          ? OnboardingValidation.cleanName(state.customCardName)
          : state.institution?.shortName ?? '';
      final cardId = await _repository.createAccount(
        NewAccount.card(
          name: cardName(bank),
          openingBalance: state.money(
            state.amount(state.cardBalanceText) ?? Decimal.zero,
          ),
          institutionCode: state.customCard ? null : state.institutionCode,
          last4: state.last4.isEmpty ? null : state.last4,
        ),
      );
      state = state.copyWith(
        cardSaved: true,
        cardAccountId: cardId,
        savedCardBalance: cardBalance.toApi(),
      );
    }
  });

  // "¿Cada cuánto planificas?": the financial period.
  void selectPeriod(PeriodType period) =>
      state = state.copyWith(periodType: period, errorCode: null);

  // Step 3 (05c): the monthly income, optional.
  void setIncome(String text) =>
      state = state.copyWith(incomeText: text, errorCode: null);

  void selectIncomeCategory(String key) =>
      state = state.copyWith(incomeCategoryKey: key);

  /// Nothing written: the income is optional, so there is nothing to save.
  Future<bool> saveIncome({required String fallbackName}) => _save(() async {
    if (state.incomeSaved || state.incomeText.trim().isEmpty) return;
    final category = await _category(state.incomeCategoryKey);
    await _repository.createRecurringRule(
      NewRecurringRule(
        categoryId: category.id,
        amount: state.money(state.income!),
        description: category.name.isEmpty ? fallbackName : category.name,
      ),
    );
    state = state.copyWith(incomeSaved: true);
  });

  // Step 4 (05d): fixed expenses, optional.
  void setExpenseAmount(String id, String text) => _updateExpense(
    id,
    (e) => e.copyWith(
      amountText: text,
      // Typing an amount checks the row; clearing it unchecks it.
      checked: text.trim().isNotEmpty,
    ),
  );

  void setExpenseName(String id, String text) =>
      _updateExpense(id, (e) => e.copyWith(name: text));

  void toggleExpense(String id) =>
      _updateExpense(id, (e) => e.copyWith(checked: !e.checked));

  void setExpenseFrequency(String id, RecurringFrequency frequency) =>
      _updateExpense(id, (e) => e.copyWith(frequency: frequency));

  void setExpenseDue(String id, DateTime dueOn) =>
      _updateExpense(id, (e) => e.copyWith(dueOn: dueOn));

  void addExpense() => state = state.copyWith(
    expenses: [
      ...state.expenses,
      ExpenseDraft(
        categoryKey: CategoryKeys.otherExpense,
        id: 'custom-${_nextExpenseId++}',
      ),
    ],
  );

  Future<bool> saveExpenses({required String fallbackName}) => _save(() async {
    for (final expense in state.chosenExpenses) {
      if (expense.saved) continue;
      final category = await _category(expense.categoryKey);
      final cleaned = OnboardingValidation.cleanName(expense.name);
      final name = cleaned.isNotEmpty
          ? cleaned
          : category.name.isEmpty
          ? fallbackName
          : category.name;
      await _repository.createRecurringRule(
        NewRecurringRule(
          categoryId: category.id,
          amount: state.money(state.amount(expense.amountText)!),
          description: name,
          frequency: expense.frequency,
          startDate: expense.dueOn,
        ),
      );
      _updateExpense(expense.id, (e) => e.copyWith(saved: true));
    }
  });

  // Result (05f).
  Future<bool> complete() => _save(() async {
    final summary = await _repository.complete(decimals: state.decimals);
    state = state.copyWith(summary: summary);
  });

  void _updateExpense(String id, ExpenseDraft Function(ExpenseDraft) change) {
    state = state.copyWith(
      errorCode: null,
      expenses: [
        for (final expense in state.expenses)
          if (expense.id == id) change(expense) else expense,
      ],
    );
  }

  Future<Category> _category(String key) async {
    if (state.categories.isEmpty) await _loadCategories();
    final category =
        state.categoryFor(key) ??
        state.categoryFor(
          key == CategoryKeys.salary ||
                  key == CategoryKeys.freelance ||
                  key == CategoryKeys.familySupport
              ? CategoryKeys.otherIncome
              : CategoryKeys.otherExpense,
        );
    // The user may have deleted the initial ones: nothing to attach it to.
    if (category == null) throw const ApiException(ApiException.notFound);
    return category;
  }

  Future<void> _loadCategories() async {
    state = state.copyWith(categories: await _repository.categories());
  }

  Future<void> _loadInstitutions() async {
    final code = state.countryCode;
    if (code == null) return;
    try {
      final institutions = await _repository.institutions(code);
      if (state.countryCode == code) {
        state = state.copyWith(institutions: institutions);
      }
    } on ApiException {
      // Without the catalog the user can still add a custom card.
      state = state.copyWith(institutions: const []);
    }
  }

  /// Runs one step's saves. Ignored while another one runs (a double tap on
  /// "Continuar"); on failure keeps everything and records the error code.
  Future<bool> _save(Future<void> Function() body) async {
    if (state.saving) return false;
    state = state.copyWith(saving: true, errorCode: null);
    try {
      await body();
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false);
      return true;
    } on ApiException catch (error) {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, errorCode: error.code);
      return false;
    } on Exception {
      if (!ref.mounted) return false;
      state = state.copyWith(saving: false, errorCode: ApiException.unknown);
      return false;
    }
  }
}

final onboardingControllerProvider =
    NotifierProvider<OnboardingController, OnboardingState>(
      OnboardingController.new,
    );
