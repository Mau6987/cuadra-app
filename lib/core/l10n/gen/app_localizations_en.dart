// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Back';

  @override
  String get commonComingSoon => 'Coming soon';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Hidden amount';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'No connection';

  @override
  String get errorUnknown => 'Something went wrong. Try again.';

  @override
  String get sessionExpired => 'Your session ended. Sign in again';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerEmailTitle => 'Your email';

  @override
  String get registerEmailSubtitle => 'We\'ll send you a link to confirm it';

  @override
  String get registerEmailInvalid =>
      'Check your email address, something\'s missing';

  @override
  String get registerEmailTaken => 'This email already has an account';

  @override
  String get registerEmailTakenTitle => 'You already have an account';

  @override
  String get registerEmailTakenBody => 'Sign in with your password';

  @override
  String get registerForgotPassword => 'Forgot your password?';

  @override
  String get registerSendLink => 'Send link';

  @override
  String get verifyEmailTitle => 'Check your email';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'The link expires in $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Tap the link we sent you';

  @override
  String get verifyEmailContinue => 'I\'ve verified it · Continue';

  @override
  String get verifyEmailResend => 'Resend link';

  @override
  String verifyEmailResendIn(String time) {
    return 'Resend in $time';
  }

  @override
  String get verifyEmailResent => 'Link resent';

  @override
  String get verifyEmailChange => 'Change email';

  @override
  String get verifyEmailNotSeenTitle => 'Not confirmed yet';

  @override
  String get verifyEmailNotSeenBody => 'Open the link from your email';

  @override
  String get verifyEmailExpiredTitle => 'The link expired';

  @override
  String get verifyEmailExpiredBody => 'It lasts 5 minutes. Request a new one.';

  @override
  String get verifyEmailSendNew => 'Send new link';

  @override
  String get verifyEmailVerifiedTitle => 'Email verified';

  @override
  String get verifyEmailVerifiedBody => 'You can now create your account';

  @override
  String get verifyEmailVerifiedContinue => 'Continue';

  @override
  String get verifyEmailRestart => 'Verify your email again';

  @override
  String get detailsTitle => 'Your details';

  @override
  String get resetEmailTitle => 'Forgot your password?';

  @override
  String get resetEmailSubtitle =>
      'Enter your email and we\'ll send you a 6-digit code to create a new one';

  @override
  String get resetBackToLogin => 'Back to sign in';

  @override
  String resetExpiresIn(int minutes) {
    return 'If your email has an account, we\'ll send you a 6-digit code. It expires in $minutes min';
  }

  @override
  String get resetSendCode => 'Send code';

  @override
  String get resetCodeLabel => '6-digit code';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'The code doesn\'t match or has expired. Request it again';

  @override
  String get resetVerifyCode => 'Verify code';

  @override
  String get resetResendCode => 'Resend code';

  @override
  String get resetCodeResent => 'Code resent';

  @override
  String get resetDemoCode => 'Demo mode: the code is 123456';

  @override
  String get resetNewTitle => 'Create your new password';

  @override
  String get resetNewSubtitle =>
      'When you save it, you\'ll be signed out on other devices';

  @override
  String get resetNewPasswordLabel => 'New password';

  @override
  String get resetSave => 'Save password';

  @override
  String get resetDoneTitle => 'Password updated';

  @override
  String get resetDoneBody => 'You can now sign in with your new password';

  @override
  String get resetSignIn => 'Sign in';

  @override
  String detailsEmailVerified(String email) {
    return '$email verified';
  }

  @override
  String get registerFirstNameLabel => 'First name';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Last name';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'Email';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Password';

  @override
  String get registerPasswordConfirmLabel => 'Confirm password';

  @override
  String get registerPasswordsMatch => 'Passwords match';

  @override
  String get registerPasswordsDontMatch => 'Passwords don\'t match';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get registerPasswordStrengthWeak => 'Weak password';

  @override
  String get registerPasswordStrengthFair => 'Okay password';

  @override
  String get registerPasswordStrengthGood => 'Strong password';

  @override
  String get registerPasswordStrengthStrong => 'Very strong password';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level of $total';
  }

  @override
  String get registerTermsPrefix => 'I accept the ';

  @override
  String get registerTermsLink => 'Terms';

  @override
  String get registerTermsMiddle => ' and the ';

  @override
  String get registerPrivacyLink => 'Privacy Policy';

  @override
  String get registerSubmit => 'Create account';

  @override
  String get registerHaveAccount => 'Already have an account? ';

  @override
  String get registerSignIn => 'Sign in';

  @override
  String get registerErrorRequired => 'This field is required';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Use at least $min characters';
  }

  @override
  String get registerErrorTermsOutdated =>
      'The terms changed. Update the app to accept them';

  @override
  String get registerErrorVerificationExpired =>
      'Your verification expired. Request a new link';

  @override
  String get registerErrorEmailNotVerified =>
      'We still don\'t see your verified email';

  @override
  String get placeholderQuickAddTitle => 'Add';

  @override
  String get placeholderSettingsTitle => 'Settings';

  @override
  String get placeholderNoticesTitle => 'Notifications';

  @override
  String get placeholderAccountsTitle => 'Accounts';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Transactions';

  @override
  String get navGoals => 'Goals';

  @override
  String get navScenarios => 'Scenarios';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Add transaction';

  @override
  String get navMain => 'Home';

  @override
  String get mapProfile => 'Profile and settings';

  @override
  String get mapNotices => 'Notifications';

  @override
  String get mapShowAmounts => 'Show amounts';

  @override
  String get mapHideAmounts => 'Hide amounts';

  @override
  String get mapCurrencies => 'Currency';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'total';

  @override
  String get mapIncome => 'Income';

  @override
  String get mapExpenses => 'Expenses';

  @override
  String get mapPayables => 'Bills due';

  @override
  String get mapOpenBreakdown => 'See where Safe to Spend comes from';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'On track · $days days left',
      one: 'On track · 1 day left',
      zero: 'On track · last day',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Last day of the period',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Main currency';

  @override
  String get mapEstimate => 'Estimate based on your data';

  @override
  String get mapNegative =>
      'Your commitments this period are more than your available balance';

  @override
  String get mapError => 'We couldn\'t calculate your Safe to Spend';

  @override
  String get mapRetry => 'Try again';

  @override
  String get mapEmptyTitle => 'Your map is empty';

  @override
  String get mapEmptyBody => 'Add your income to see how much you can spend';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Back';

  @override
  String get safeToSpendBalance => 'Current balance';

  @override
  String get safeToSpendRecurring => 'Fixed payments';

  @override
  String get safeToSpendPlannedSavings => 'Planned savings';

  @override
  String get safeToSpendGoals => 'Goal contributions';

  @override
  String get safeToSpendFree => 'Left over';

  @override
  String get safeToSpendEditSavings => 'Edit planned savings';

  @override
  String get safeToSpendDefineSavings => 'Set';

  @override
  String get safeToSpendChart =>
      'Current balance minus pending fixed payments, planned savings, and goal contributions: what\'s left free';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Period from $start to $end';
  }

  @override
  String get mapCash => 'Cash';

  @override
  String get mapCard => 'Card';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count more',
      one: '+1 more',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'See all accounts';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Card •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Complete your map';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get mapSetupIncome => 'Add your income';

  @override
  String get mapSetupFixedExpenses => 'Add fixed expenses';

  @override
  String get mapSetupFirstExpense => 'Record your first expense';

  @override
  String get mapSetupDone => 'Done';

  @override
  String get mapBudgetsTitle => 'Budgets';

  @override
  String get mapBudgetsEmpty =>
      'Set a monthly limit for a category and see your spending pace.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % used';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Needs';

  @override
  String get mapFlowLifestyle => 'Lifestyle';

  @override
  String get mapFlowGoals => 'Goals';

  @override
  String get mapFlowAvailable => 'Available';

  @override
  String get mapAllCurrencies => 'All';

  @override
  String get mapAllNote => 'Each currency separately, not added together';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · main';
  }

  @override
  String get mapNoAccounts => 'Add an account to see how much you can spend';

  @override
  String get loginLogoLabel => 'MoneyMap logo';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginSubmit => 'Sign in';

  @override
  String get loginOrContinueWith => 'or continue with';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continue with Google';

  @override
  String get loginAppleSemantics => 'Continue with Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Couldn\'t open Google on this phone';

  @override
  String get loginErrorGoogle =>
      'Google didn\'t confirm your account. Try again';

  @override
  String get loginErrorAppleUnavailable => 'Couldn\'t open Apple on this phone';

  @override
  String get loginErrorApple => 'Apple didn\'t confirm your account. Try again';

  @override
  String get profileTitle => 'Complete your profile';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Too much time passed. Sign in with $provider again';
  }

  @override
  String get profileErrorEmailRequired =>
      'Enter your email to create the account';

  @override
  String get loginNewHere => 'New here? ';

  @override
  String get loginCreateAccount => 'Create account';

  @override
  String get loginErrorInvalidCredentials => 'Email or password is incorrect';

  @override
  String get loginErrorRateLimited =>
      'Too many attempts. Wait a moment and try again';

  @override
  String onboardingStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get onboardingLoadError => 'We couldn\'t load your data';

  @override
  String get onboardingRetry => 'Try again';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingErrorPlanLimit =>
      'Your plan doesn\'t allow another card. You can add it later from Plans';

  @override
  String get onboardingErrorCurrency =>
      'That currency isn\'t available. Choose another';

  @override
  String get onboardingErrorCategory =>
      'We couldn\'t find that category. You can add it later';

  @override
  String get onboardingCountryTitle => 'What country do you live in?';

  @override
  String get onboardingCountrySubtitle =>
      'We\'ll suggest your currency and the banks in your country';

  @override
  String get onboardingCountrySearch => 'Search country';

  @override
  String get onboardingCountryEmpty => 'We couldn\'t find that country';

  @override
  String get onboardingSuggestedCurrency => 'Suggested currency';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banks',
      one: '1 bank',
      zero: 'No banks',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Choose your main currency';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Suggested for $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Change';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGGESTED';

  @override
  String get onboardingCurrencyFreePlan =>
      'With the Free plan you use 1 currency.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'See all $count currencies';
  }

  @override
  String get onboardingCurrencySeeLess => 'Show fewer';

  @override
  String get onboardingCurrencyNoConversion =>
      'You can have accounts in other currencies. MoneyMap doesn\'t convert between them';

  @override
  String get onboardingAccountsTitle => 'Where is your money?';

  @override
  String get onboardingAccountsSubtitle => 'Your cash and the cards you use';

  @override
  String get onboardingCash => 'Cash';

  @override
  String onboardingCashLabel(String currency) {
    return 'Cash balance in $currency';
  }

  @override
  String get onboardingCards => 'Your cards';

  @override
  String get onboardingCardsFreeChip => 'Free · 1 card';

  @override
  String get onboardingBankSearch => 'Search bank or wallet';

  @override
  String get onboardingBankCustom => 'Custom';

  @override
  String get onboardingErrorAmount =>
      'Check the amount: it has more decimals than the currency uses';

  @override
  String get onboardingErrorValidation => 'Check the details and try again';

  @override
  String get onboardingErrorIncomplete =>
      'A step is missing: we\'ll take you there';

  @override
  String get onboardingBankOthers => 'Others';

  @override
  String get onboardingBankAllTitle => 'Banks and wallets';

  @override
  String get onboardingCardSaved => 'Card added';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return '$bank card ending in $last4, added';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Free plan: 1 card from 1 institution. For more, see the plans';

  @override
  String get onboardingCardBankName => 'Bank or wallet';

  @override
  String get onboardingCardLast4 => 'Last 4 digits';

  @override
  String get onboardingCardLast4Invalid => 'It\'s 4 numbers';

  @override
  String get onboardingCardLast4Required => 'Enter the last 4 digits';

  @override
  String get onboardingCardBalance => 'Current balance';

  @override
  String get onboardingCardTitle => 'Your card';

  @override
  String get onboardingCustomCardTitle => 'Custom card';

  @override
  String get onboardingCardEntity => 'Institution';

  @override
  String get onboardingCardWriteManual => 'Type it manually';

  @override
  String get onboardingCardFromCatalog => 'Choose from the list';

  @override
  String get onboardingCardChange => 'Change';

  @override
  String get onboardingCardDefaultBank => 'My bank';

  @override
  String get onboardingCardPreviewBalance => 'Balance';

  @override
  String get onboardingCardSave => 'Save card';

  @override
  String get onboardingCashOnly => 'Cash only for now';

  @override
  String get onboardingPeriodTitle => 'How often do you plan?';

  @override
  String get onboardingPeriodSubtitle =>
      'This is how we calculate what you have free each period';

  @override
  String get onboardingPeriodWeekly => 'Weekly';

  @override
  String get onboardingPeriodWeeklyDetail => 'Every Monday';

  @override
  String get onboardingPeriodSemiMonthly => 'Twice a month';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Days 1 and 15';

  @override
  String get onboardingPeriodMonthly => 'Monthly';

  @override
  String get onboardingPeriodMonthlyDetail => 'Day 1 of each month';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Skip income and expenses';

  @override
  String onboardingCardName(String bank) {
    return '$bank card';
  }

  @override
  String get onboardingTotalAvailable => 'Total available';

  @override
  String get onboardingIncomeTitle => 'How much do you get each month?';

  @override
  String get onboardingOptional => 'Optional. You can add it later.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Monthly income in $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Every month';

  @override
  String get onboardingIncomeOther => 'Other income';

  @override
  String get onboardingIncomeFallback => 'Monthly income';

  @override
  String get onboardingExpensesTitle => 'Your fixed expenses this month';

  @override
  String get onboardingExpensesSubtitle => 'Optional. You can add them later.';

  @override
  String get onboardingExpenseAdd => 'Add fixed expense';

  @override
  String get onboardingExpenseName => 'Expense name';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Amount for $name';
  }

  @override
  String get onboardingExpenseFallback => 'Fixed expense';

  @override
  String get onboardingCommittedMonth => 'Committed per month';

  @override
  String get onboardingSeeMoneyMap => 'See my MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Income';

  @override
  String get onboardingCommitted => 'Committed';

  @override
  String get onboardingBalance => 'Balance';

  @override
  String get onboardingGoalsLater => 'Goals later';

  @override
  String get onboardingBudgetsLater => 'Budgets later';

  @override
  String get onboardingFirstExpense => 'Record my first expense';

  @override
  String get onboardingGoToMap => 'Go to Map';

  @override
  String get onboardingAmountInvalid => 'Check the amount';

  @override
  String get onboardingAmountTooLarge => 'The amount is too large';

  @override
  String get onboardingAmountZero => 'Enter an amount greater than 0';

  @override
  String get onboardingCardNameRequired => 'Enter the bank or wallet name';

  @override
  String get onboardingExpenseNameRequired => 'Give the expense a name';

  @override
  String get onboardingNameTooLong => 'It\'s too long';

  @override
  String get nameNeedsText =>
      'Use letters or numbers in the name, not only symbols or emojis';

  @override
  String get onboardingClearSearch => 'Clear search';

  @override
  String get commonRetry => 'Try again';

  @override
  String get placeholderPlansTitle => 'Plans';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsNew => 'New account';

  @override
  String get accountsNewTitle => 'New account';

  @override
  String get accountsEditTitle => 'Edit account';

  @override
  String get accountsEmpty =>
      'You don\'t have any accounts yet. Add your cash or your card to get started.';

  @override
  String get accountsNotFound => 'We couldn\'t find this account.';

  @override
  String get accountsDefault => 'Default';

  @override
  String get accountsTypeLabel => 'Account type';

  @override
  String get accountsTypeCash => 'Cash';

  @override
  String get accountsTypeCard => 'Card';

  @override
  String get accountsName => 'Name';

  @override
  String get accountsNameHintCash => 'Cash';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Current balance';

  @override
  String get accountsCurrency => 'Currency';

  @override
  String get accountsCurrencyHint =>
      'The currency can only be corrected while the account has no transactions.';

  @override
  String get accountsCurrencySearch => 'Search by code or name';

  @override
  String get accountsCurrencyNoMatch => 'No currencies with that name';

  @override
  String get accountsMyCurrencies => 'My currencies';

  @override
  String get accountsOtherCurrencies => 'Other currencies';

  @override
  String get accountsMainCurrency => 'Main currency';

  @override
  String get accountsLast4 => 'Last 4';

  @override
  String get accountsBank => 'Financial institution';

  @override
  String get accountsBankHint => 'Choose your bank';

  @override
  String get accountsSave => 'Save';

  @override
  String get accountsSeePlans => 'See plans';

  @override
  String get accountsCreateAnother => 'Create another account';

  @override
  String get accountsErrorNameEmpty => 'Give the account a name';

  @override
  String get accountsErrorNameTooLong => 'It\'s too long';

  @override
  String get accountsErrorLast4 => 'Enter the last 4 digits';

  @override
  String get accountsErrorBank => 'Choose the financial institution';

  @override
  String get accountsErrorAmount => 'Check the amount';

  @override
  String get accountsErrorPlanLimit => 'Your plan doesn\'t allow more cards';

  @override
  String get accountsErrorNameTaken =>
      'You already have an account with that name';

  @override
  String get accountsErrorCurrencyLocked =>
      'This account already has transactions: its currency can\'t be changed. Create another account in that currency.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'That currency is no longer available';

  @override
  String get accountsErrorValidation => 'Check the account details';

  @override
  String get quickAddTitle => 'Add';

  @override
  String get quickAddKind => 'Transaction type';

  @override
  String get quickAddExpense => 'Expense';

  @override
  String get quickAddIncome => 'Income';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Amount: $amount';
  }

  @override
  String get quickAddCategory => 'Category';

  @override
  String get quickAddMoreCategories => 'More';

  @override
  String get quickAddKeypad => 'Number keypad';

  @override
  String get quickAddComma => 'Decimal comma';

  @override
  String get quickAddDelete => 'Delete';

  @override
  String get quickAddToday => 'Today';

  @override
  String get quickAddSave => 'Save';

  @override
  String get quickAddDescription => 'Description (optional)';

  @override
  String get quickAddDescriptionHint => 'E.g.: Lunch with the team';

  @override
  String get descriptionTooLong =>
      'The description can have up to 200 characters';

  @override
  String get quickAddSavedExpense => 'Expense recorded';

  @override
  String get quickAddSavedIncome => 'Income recorded';

  @override
  String get quickAddReceiptFailed =>
      'Expense recorded, but we couldn\'t upload the receipt. Attach it from the expense.';

  @override
  String get quickAddNoAccounts =>
      'To record a transaction, first create an account.';

  @override
  String get quickAddErrorNetwork =>
      'No connection. Your data is still here: tap Save to retry.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'That amount isn\'t in this account\'s currency';

  @override
  String get movementsEmpty =>
      'You haven\'t recorded any transactions yet. Tap + for the first one.';

  @override
  String get movementsNoMatch => 'No transactions match this filter.';

  @override
  String get movementsToday => 'Today';

  @override
  String get movementsYesterday => 'Yesterday';

  @override
  String get movementsMore => 'See more';

  @override
  String get movementsLoading => 'Loading…';

  @override
  String get movementsAll => 'All';

  @override
  String get movementsExpenses => 'Expenses';

  @override
  String get movementsIncomes => 'Income';

  @override
  String get movementsTransfers => 'Transfers';

  @override
  String get movementsGoals => 'Goals';

  @override
  String movementsGoalContribution(String goal) {
    return 'Contribution to $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Withdrawal from $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'No goal contributions or withdrawals match these filters.';

  @override
  String get movementsAccountFilter => 'Filter by account';

  @override
  String get movementsAllAccounts => 'All accounts';

  @override
  String get movementsTransfer => 'Transfer';

  @override
  String get movementsNoCategory => 'No category';

  @override
  String get movementTitle => 'Transaction';

  @override
  String get movementNotFound => 'We couldn\'t find this transaction.';

  @override
  String get movementAccount => 'Account';

  @override
  String get movementOtherCurrency =>
      'To use another currency, delete this transaction and record it in an account in that currency.';

  @override
  String get movementDate => 'Date';

  @override
  String get movementDescription => 'Description';

  @override
  String get movementDescriptionText =>
      'The description needs letters or numbers, not only symbols or emojis';

  @override
  String get movementAmount => 'Amount';

  @override
  String get movementSave => 'Save changes';

  @override
  String get movementDelete => 'Delete transaction';

  @override
  String get movementDeleteTitle => 'Delete this transaction?';

  @override
  String get movementDeleteBody =>
      'The amount goes back to its account\'s balance.';

  @override
  String get movementDeleteCancel => 'Cancel';

  @override
  String get movementDeleteConfirm => 'Delete';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Income';

  @override
  String get moneyFlowNeeds => 'Needs';

  @override
  String get moneyFlowLifestyle => 'Lifestyle';

  @override
  String get moneyFlowGoals => 'Goals';

  @override
  String get moneyFlowAvailable => 'Available';

  @override
  String get moneyFlowNoAccounts =>
      'Create an account to see where your money goes.';

  @override
  String get moneyFlowNoCategories => 'No expenses in this group this period.';

  @override
  String get moneyFlowMonth => 'Month';

  @override
  String get goalsNew => 'New goal';

  @override
  String get goalsNewTitle => 'New goal';

  @override
  String get goalsEditTitle => 'Edit goal';

  @override
  String get goalsEmpty =>
      'You don\'t have goals yet. Create your first one to see how your savings progress.';

  @override
  String get goalsNotFound => 'We couldn\'t find this goal.';

  @override
  String get goalsAchieved => 'Achieved';

  @override
  String get goalsPaused => 'Paused';

  @override
  String goalsProgress(int percent) {
    return '$percent percent progress';
  }

  @override
  String get goalsPriority => 'Priority';

  @override
  String get goalsPriority1 => 'Very high';

  @override
  String get goalsPriority2 => 'High';

  @override
  String get goalsPriority3 => 'Medium';

  @override
  String get goalsPriority4 => 'Low';

  @override
  String get goalsPriority5 => 'Very low';

  @override
  String get goalsName => 'Name';

  @override
  String get goalsNameHint => 'Emergency fund';

  @override
  String get goalsTarget => 'Target amount';

  @override
  String get goalsDate => 'Target date';

  @override
  String get goalsNoDate => 'No date';

  @override
  String get goalsCreate => 'Create goal';

  @override
  String get goalsSave => 'Save changes';

  @override
  String get goalsErrorName => 'Give the goal a name';

  @override
  String get goalsErrorPlanLimit =>
      'Your plan doesn\'t allow more active goals';

  @override
  String get goalsOf => 'of';

  @override
  String get goalsContribute => 'Contribute';

  @override
  String goalsContributeTo(String name) {
    return 'Contribute to $name';
  }

  @override
  String get goalsWithdraw => 'Withdraw';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Withdraw from $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Saved in the goal';

  @override
  String get goalsWithdrawTo => 'Which account does it go back to?';

  @override
  String get goalsContributeFrom => 'Which account does it come from?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'You don\'t have an account in $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'You can\'t take out more than the goal has';

  @override
  String get goalsErrorAccountBalance =>
      'The account doesn\'t have enough balance';

  @override
  String get goalsContributeRemaining => 'Still needs';

  @override
  String get goalsContributeComplete => 'Complete goal';

  @override
  String get goalsErrorExceedsRemaining =>
      'The goal only needs what is left: you can\'t add more';

  @override
  String get goalsErrorClosed =>
      'This goal is already achieved or archived: it can\'t take more contributions';

  @override
  String get goalsErrorCurrency =>
      'The account must be in the goal\'s currency';

  @override
  String get goalsDelete => 'Delete goal';

  @override
  String goalsDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get goalsDeleteBody => 'The goal and its contributions are deleted.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'This goal has $amount saved';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Choose the account the money goes back to before deleting it.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Withdraw and delete';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'You don\'t have an account in $currency. Create one to return the money.';
  }

  @override
  String get goalsErrorHasSaved =>
      'This goal has savings. Withdraw them to an account before deleting it.';

  @override
  String get loginBiometric => 'Face or fingerprint';

  @override
  String get unlockOfferTitle =>
      'Next time, sign in with your face or fingerprint?';

  @override
  String get unlockOfferBody =>
      'Your phone verifies it\'s you. MoneyMap never sees or stores your biometrics.';

  @override
  String get unlockOfferEnableFace => 'Enable face';

  @override
  String get unlockOfferEnableFingerprint => 'Enable fingerprint';

  @override
  String get unlockOfferLater => 'Not now';

  @override
  String unlockHello(String name) {
    return 'Hi, $name';
  }

  @override
  String get unlockHelloAlone => 'Hi';

  @override
  String get unlockPrivacy =>
      'Verified by your phone · we don\'t store biometrics';

  @override
  String get unlockReason => 'Open your MoneyMap session';

  @override
  String get unlockUseFace => 'Use face';

  @override
  String get unlockUseFingerprint => 'Use fingerprint';

  @override
  String get unlockPassword => 'Password';

  @override
  String get settingsLogout => 'Sign out';

  @override
  String get settingsLogoutTitle => 'Sign out?';

  @override
  String get settingsLogoutBody =>
      'To sign in again on this phone you\'ll need your password. Face or fingerprint unlock will be turned off.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'How much does it cost?';

  @override
  String get affordCategory => 'Category';

  @override
  String get affordNoCategory => 'No category';

  @override
  String get affordAnalyze => 'Analyze';

  @override
  String get affordYesTitle => 'You can afford it';

  @override
  String affordYesLeft(String amount) {
    return 'You\'d have $amount left after everything';
  }

  @override
  String get affordNotYetTitle => 'You can\'t afford it yet';

  @override
  String affordNotYetMissing(String amount) {
    return 'You\'re $amount short';
  }

  @override
  String get affordAvailable => 'Available for this purchase';

  @override
  String get affordBalance => 'Balance today';

  @override
  String get affordPending => 'Bills due';

  @override
  String get affordPlannedSavings => 'Planned savings';

  @override
  String get affordGoalContributions => 'Goals';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Income still to come';

  @override
  String get affordVariableLeft => 'Variable spending left';

  @override
  String get affordBreakdownNote =>
      'We only subtract the variable spending for the days left in the period.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months behind',
      one: '1 month behind',
      zero: 'No delay',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'No savings pace';

  @override
  String affordNotYetWhen(String month) {
    return 'You could buy it in $month';
  }

  @override
  String get affordCurveToday => 'Today';

  @override
  String get affordCurveSavings => 'Your savings';

  @override
  String get affordCurvePrice => 'Price';

  @override
  String get affordCurveNote =>
      'The curve starts at what is available, not at the balance: it already counts the income still to come.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Your savings grow $surplus a month and reach $amount in $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'With your current income and expenses, the numbers don\'t add up. Adjust your recurring items or your savings to see a date.';

  @override
  String get affordGoalsInfo => 'If you paid for it with your goals:';

  @override
  String get affordLimitedHistory =>
      'There are no full months of history yet: variable spending is estimated from this month so far.';

  @override
  String get affordMonthly => 'Per month';

  @override
  String affordPeriod(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String get affordMonthlyIncome => 'Income';

  @override
  String get affordMonthlyExpenses => 'Expenses';

  @override
  String get affordMonthlyGoals => 'Goals';

  @override
  String get affordMonthlySavings => 'Savings';

  @override
  String get affordMonthlySurplus => 'You have left';

  @override
  String get affordEstimate => 'It\'s an estimate, not advice.';

  @override
  String get affordEmpty =>
      'Enter the price and tap Analyze to see if you can afford it after your income and expenses. Nothing is saved.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Your first Money Story arrives when the month closes.';

  @override
  String get storyFirstMonth =>
      'It\'s your first month in this currency: there\'s no previous month to compare yet.';

  @override
  String get storyRate => 'savings';

  @override
  String storyRateLabel(String rate) {
    return 'You saved $rate of what came in';
  }

  @override
  String get storyIncome => 'You earned';

  @override
  String get storyExpense => 'You spent';

  @override
  String get storySavings => 'You saved';

  @override
  String get storyDeficit => 'You overspent';

  @override
  String get storyMapEntry => 'How last month went';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Savings';

  @override
  String get storySame => '= same';

  @override
  String storyTopBefore(String category) {
    return 'Highest expense last month · $category';
  }

  @override
  String get storyGoalsBefore => 'Goal contributions last month';

  @override
  String storySummary(String month, String income, String expense) {
    return 'In $month, $income came in and $expense went out.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'You saved $savings: $rate % of what came in.';
  }

  @override
  String storyOverspent(String deficit) {
    return '$deficit more went out than came in. Here\'s something you might want to look at.';
  }

  @override
  String get storyBalanced => 'What went out matched what came in.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Your biggest expense was $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'You contributed $amount to your goals.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return '$difference more came in than in $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return '$difference less came in than in $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'The same amount came in as in $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'You saved $difference more than in $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'You saved $difference less than in $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'You saved the same as in $month.';
  }

  @override
  String get settingsPersonalization => 'Personalization';

  @override
  String get settingsCategories => 'Categories';

  @override
  String get settingsBiometric => 'Face or fingerprint';

  @override
  String get settingsPassword => 'Password';

  @override
  String get settingsProfile => 'Profile';

  @override
  String get settingsSaveFailed => 'We couldn\'t save the change. Try again';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsThemeSystem => 'Phone setting';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsAccent => 'Accent color';

  @override
  String get settingsPrivateMode => 'Open with amounts hidden';

  @override
  String get settingsPrivateModeHint =>
      '\"•••\" is shown until you tap the eye';

  @override
  String get settingsWeekStart => 'Week starts on';

  @override
  String get settingsWeekMonday => 'Monday';

  @override
  String get settingsWeekSunday => 'Sunday';

  @override
  String get settingsWeekStartHint =>
      'Choose the day your week starts on. It\'s used in calendars and weekly summaries.';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsLanguageHint =>
      'Changes right away. With \"System\" we use your phone\'s language.';

  @override
  String get settingsLanguageOnly => 'For now MoneyMap is only in Spanish.';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get settingsLanguageSpanish => 'Español';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsLanguagePortuguese => 'Português';

  @override
  String get settingsLanguageFrench => 'Français';

  @override
  String get settingsLanguageItalian => 'Italiano';

  @override
  String get settingsLanguageGerman => 'Deutsch';

  @override
  String get settingsLanguageDutch => 'Nederlands';

  @override
  String get settingsLanguagePolish => 'Polski';

  @override
  String get settingsLanguageSwedish => 'Svenska';

  @override
  String get settingsLanguageRomanian => 'Română';

  @override
  String get profileFirstName => 'First name';

  @override
  String get profileLastName => 'Last name';

  @override
  String get profileDisplayName => 'What should we call you?';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileCountry => 'Country';

  @override
  String get profileCity => 'City';

  @override
  String get profileOccupation => 'Occupation';

  @override
  String get profileRequired => 'This field is required';

  @override
  String get profileSave => 'Save';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationEmployee => 'Employee';

  @override
  String get occupationSelfEmployed => 'Self-employed';

  @override
  String get occupationEntrepreneur => 'Entrepreneur';

  @override
  String get occupationUnemployed => 'Unemployed';

  @override
  String get occupationRetired => 'Retired';

  @override
  String get occupationOther => 'Other';

  @override
  String get categoriesNew => 'New category';

  @override
  String get categoriesEdit => 'Edit category';

  @override
  String get categoriesExpenses => 'Expenses';

  @override
  String get categoriesIncomes => 'Income';

  @override
  String get categoriesExpense => 'Expense';

  @override
  String get categoriesIncome => 'Income';

  @override
  String get categoriesName => 'Name';

  @override
  String get categoriesIcon => 'Icon';

  @override
  String get categoriesColor => 'Color';

  @override
  String get categoriesDelete => 'Delete category';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Its transactions aren\'t lost: they become \"No category\".';

  @override
  String get categoriesErrorNameTaken =>
      'You already have a category with that name';

  @override
  String get categoriesErrorTypeInUse =>
      'It already has transactions: it can\'t switch from expense to income or vice versa';

  @override
  String get categoriesErrorInUse =>
      'A fixed expense or income uses it. Change its category and try again';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete account';

  @override
  String get deleteAccountLead =>
      'Your account and all your data (accounts, transactions, goals, and settings) are deleted in 30 days.';

  @override
  String get deleteAccountCancelHint =>
      'If you sign in again before that date, the deletion is canceled.';

  @override
  String get deleteAccountSessions => 'You\'re signed out on all your devices.';

  @override
  String get deleteAccountPasswordLabel => 'Confirm with your password';

  @override
  String get deleteAccountConfirm => 'Delete my account';

  @override
  String get deleteAccountOr => 'or confirm with';

  @override
  String get deleteAccountGoogleSemantics => 'Confirm with Google';

  @override
  String get deleteAccountAppleSemantics => 'Confirm with Apple';

  @override
  String get deleteAccountWrongPassword => 'The password doesn\'t match';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Your account will be deleted on $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'If you change your mind, sign in before that date and the deletion is canceled.';

  @override
  String get deleteAccountDoneOk => 'Got it';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Horizon';

  @override
  String forecastDays(int days) {
    return '$days d';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days days';
  }

  @override
  String get forecastToday => 'Today';

  @override
  String forecastOnDate(String date) {
    return 'On $date you\'ll have';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs today';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Projected balance: $today today, $d30 in 30 days, $d60 in 60, and $d90 in 90';
  }

  @override
  String get forecastAssumptionsTitle => 'WHERE IT COMES FROM';

  @override
  String get forecastEvery30 => 'EVERY 30 DAYS';

  @override
  String get forecastRowBalance => 'You have today';

  @override
  String get forecastRowBalanceSub => 'Balance of your accounts';

  @override
  String get forecastRowIncome => 'Fixed income';

  @override
  String get forecastRowIncomeSub => 'Those due in the next 30 days';

  @override
  String get forecastRowExpenses => 'Fixed payments';

  @override
  String get forecastRowExpensesSub => 'Those due in the next 30 days';

  @override
  String get forecastRowGoals => 'Goals';

  @override
  String get forecastRowGoalsSub => 'What you set aside each month';

  @override
  String get forecastRowVariable => 'Day to day';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your average over the last $count months',
      one: 'Your last month\'s average',
      zero: 'What\'s spent so far this month, scaled to 30 days',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Estimate using your averages · not a recommendation';

  @override
  String forecastGoesNegative(String date) {
    return 'At this pace, your balance would go below zero around $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'You still have little history: the estimate improves with more transactions.';

  @override
  String get forecastNoAccounts =>
      'Add an account to see where your balance is heading.';

  @override
  String mapForecastTitle(String date) {
    return 'In 30 days · $date';
  }

  @override
  String get mapForecastToday => 'You have today';

  @override
  String get mapForecastIncome => 'Coming in';

  @override
  String get mapForecastExpenses => 'Fixed payments';

  @override
  String get mapForecastOpen => 'Open Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Period';

  @override
  String get whatIfPeriodMonth => 'Month';

  @override
  String get whatIfPeriodSemiMonthly => 'Fortnight';

  @override
  String get whatIfPeriodWeekly => 'Week';

  @override
  String get whatIfCurrency => 'Currency';

  @override
  String get whatIfSource => 'Where does it come from?';

  @override
  String get whatIfAllAccounts => 'All accounts';

  @override
  String get whatIfTotal => 'Period total';

  @override
  String whatIfRange(String start, String end) {
    return 'From $start to $end';
  }

  @override
  String get whatIfGeneral => 'How you\'re doing overall';

  @override
  String whatIfToday(String amount) {
    return 'Today $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs actual';
  }

  @override
  String get whatIfReset => 'Reset';

  @override
  String get whatIfExpensesTitle => 'Expenses';

  @override
  String get whatIfIncomeTitle => 'Income';

  @override
  String get whatIfOtherExpenses => 'Other expenses';

  @override
  String get whatIfOtherIncome => 'Other income';

  @override
  String get whatIfNoCategory => 'No category';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You get there in $count months',
      one: 'You get there in 1 month',
      zero: 'Already there',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Never';

  @override
  String get whatIfNothingSaved =>
      'Nothing is saved: it\'s an estimate, not advice.';

  @override
  String whatIfAmountOf(String name) {
    return 'Amount for $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'What changes';

  @override
  String get whatIfKindIncome => 'Income';

  @override
  String get whatIfKindExpense => 'Fixed expense';

  @override
  String get whatIfKindGoal => 'Goal contribution';

  @override
  String get whatIfKindSavings => 'Savings';

  @override
  String get whatIfIncomeUp => 'Goes up';

  @override
  String get whatIfIncomeDown => 'Goes down';

  @override
  String get whatIfExpenseAdd => 'Add it';

  @override
  String get whatIfExpenseRemove => 'Remove it';

  @override
  String get whatIfAmountMonthly => 'How much per month?';

  @override
  String get whatIfAmountGoal => 'New contribution per month';

  @override
  String get whatIfAmountSavings => 'New savings for the period';

  @override
  String get whatIfGoalPick => 'Goal';

  @override
  String get whatIfNoGoals => 'You don\'t have active goals in this currency';

  @override
  String whatIfChangeNumber(int number) {
    return 'Change $number';
  }

  @override
  String get whatIfSecond => 'Second change';

  @override
  String get whatIfRemove => 'Remove this change';

  @override
  String get whatIfSimulate => 'Simulate';

  @override
  String get whatIfEmpty =>
      'Choose what changes and tap Simulate to see your Safe to Spend, balance, and goals before and after. Nothing is saved.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend goes from $before to $after';
  }

  @override
  String get whatIfBefore => 'Before';

  @override
  String get whatIfAfter => 'With the changes';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Balance at 30, 60, and 90 days. Before: $before. With the changes: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Your goals';

  @override
  String whatIfGoalSame(String month) {
    return '$month · same';
  }

  @override
  String whatIfGoalMove(String from, String to) {
    return '$from → $to';
  }

  @override
  String whatIfGoalLater(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months behind',
      one: '1 month behind',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months earlier',
      one: '1 month earlier',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'With these changes, your balance would go below zero around $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Assumptions: period from $start to $end and savings of $before per month ($after with the changes). It\'s an estimate, not advice.';
  }

  @override
  String get whatIfErrorGoal =>
      'That goal is no longer available: choose another';

  @override
  String get menuTitle => 'All screens';

  @override
  String get menuOpen => 'All screens';

  @override
  String get menuSectionToday => 'Your money today';

  @override
  String get menuSectionMoney => 'Accounts and transactions';

  @override
  String get menuSectionPlans => 'Goals and scenarios';

  @override
  String get menuSectionAccount => 'Your account';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'New account';

  @override
  String get menuIncome => 'Fixed income';

  @override
  String get menuFixedExpenses => 'Fixed expenses';

  @override
  String get menuSoon => 'Soon';

  @override
  String menuSoonSemantics(String name) {
    return '$name, coming soon';
  }

  @override
  String get movementsSearch => 'Search';

  @override
  String get movementsFilters => 'Filters';

  @override
  String get movementsClear => 'Clear';

  @override
  String get movementsDates => 'Date';

  @override
  String get movementsDatesAll => 'All';

  @override
  String get movementsThisMonth => 'This month';

  @override
  String get movementsLastMonth => 'Last month';

  @override
  String get movementsRange => 'Range';

  @override
  String get movementsCategory => 'Category';

  @override
  String get movementsAccount => 'Account';

  @override
  String get movementsAllCategories => 'All';

  @override
  String get movementsShow => 'Show transactions';

  @override
  String get movementsThisWeek => 'This week';

  @override
  String get movementsLastWeek => 'Last week';

  @override
  String get movementsThisHalf => 'This half-month';

  @override
  String get movementsLastHalf => 'Previous half-month';

  @override
  String get movementsThisPeriod => 'This period';

  @override
  String get movementsLastPeriod => 'Last period';

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsNew => 'New budget';

  @override
  String get budgetsNewTitle => 'New budget';

  @override
  String get budgetsEditTitle => 'Edit budget';

  @override
  String get budgetsEmpty =>
      'You don\'t have budgets yet. Set a monthly limit for a category and see your spending pace.';

  @override
  String get budgetsNotFound => 'We couldn\'t find this budget.';

  @override
  String get budgetsCategory => 'Category';

  @override
  String get budgetsNoFreeCategory =>
      'All your expense categories already have a budget in this currency.';

  @override
  String get budgetsErrorCategory => 'Choose an expense category';

  @override
  String get budgetsLimit => 'Monthly limit';

  @override
  String get budgetsRepeats => 'Repeats every month';

  @override
  String get budgetsAlerts => 'Alert at 80 % and 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'It doesn\'t change your Safe to Spend. What you don\'t spend doesn\'t roll over to next month.';

  @override
  String get budgetsCreate => 'Create budget';

  @override
  String get budgetsSave => 'Save changes';

  @override
  String get budgetsDelete => 'Delete budget';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Delete the $category budget?';
  }

  @override
  String get budgetsDeleteBody =>
      'Your expenses don\'t change; you just stop seeing the limit and its pace.';

  @override
  String get budgetsErrorPlanLimit => 'Your plan doesn\'t allow more budgets';

  @override
  String get budgetsErrorExists =>
      'That category already has a budget in this currency';

  @override
  String get budgetsPaceOnTrack => 'On pace';

  @override
  String get budgetsPaceABitFast => 'A bit fast';

  @override
  String get budgetsPaceTooFast => 'Too fast';

  @override
  String get budgetsOverspent => 'Over the limit';

  @override
  String get budgetsPaceTooEarly =>
      'The pace shows up from the fourth day of the month.';

  @override
  String get budgetsProjection => 'Month end ≈';

  @override
  String get budgetsProjectionLead => 'At this pace you\'d end the month at';

  @override
  String get budgetsLeft => 'You have left';

  @override
  String get budgetsOverBy => 'You\'re over by';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Month: day $day of $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Month at $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Each budget resets to zero at the start of the month.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % used; the month is at $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Your spending and its projection at month close, next to the ideal pace to the limit';

  @override
  String get budgetsChartSpent => 'Your spending';

  @override
  String get budgetsChartIdeal => 'Ideal pace';

  @override
  String get placeholderBudgetsTitle => 'Budgets';

  @override
  String goalsForecast(String name, String month) {
    return 'At your current pace, you\'ll reach $name in $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Behind schedule: at your current pace, you\'ll reach it in $month.';
  }

  @override
  String get goalsForecastNone =>
      'Make a contribution to estimate when you\'ll reach it.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'a week',
      'semi_monthly': 'every two weeks',
      'other': 'a month',
    });
    return 'To reach your date, contribute $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'At this pace the date is too far away. Contribute more to estimate.';

  @override
  String get goalsReached => 'You did it!';

  @override
  String get goalsEstimated => 'Estimated';

  @override
  String get goalsLeft => 'Left';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
      zero: 'This month',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Transfer';

  @override
  String get transferFrom => 'From';

  @override
  String get transferTo => 'To';

  @override
  String transferNoDestination(String currency) {
    return 'You don\'t have another account in $currency';
  }

  @override
  String get transferNote =>
      'Only between accounts in the same currency. It doesn\'t change your Safe to Spend.';

  @override
  String get transferSave => 'Transfer';

  @override
  String get transferSaved => 'Transfer recorded';

  @override
  String get transferErrorCurrency =>
      'Both accounts have to be in the same currency';

  @override
  String get transferErrorAccount =>
      'One of the accounts no longer exists. Choose another.';

  @override
  String get recurringIncomeTitle => 'Fixed income';

  @override
  String get recurringExpenseTitle => 'Fixed expenses';

  @override
  String get recurringNewIncome => 'New fixed income';

  @override
  String get recurringNewExpense => 'New fixed expense';

  @override
  String get recurringEditTitle => 'Edit';

  @override
  String get recurringIncomeEmpty =>
      'You don\'t have fixed income yet. Add your salary so Safe to Spend knows when it comes in.';

  @override
  String get recurringExpenseEmpty =>
      'You don\'t have fixed expenses yet. Add rent, utilities, or subscriptions.';

  @override
  String get recurringWeekly => 'Every week';

  @override
  String get recurringBiweekly => 'Every two weeks';

  @override
  String get recurringMonthly => 'Every month';

  @override
  String get recurringYearly => 'Every year';

  @override
  String recurringNextDue(String date) {
    return 'Next: $date';
  }

  @override
  String get recurringMarkPaid => 'Mark as paid';

  @override
  String get recurringMarkReceived => 'Mark as received';

  @override
  String get recurringPayBody =>
      'It\'s recorded today, with its amount, in the account you choose, and moves to the next due date.';

  @override
  String get recurringPayConfirm => 'Record';

  @override
  String get recurringPaid => 'Recorded';

  @override
  String get recurringSkip => 'I already paid it elsewhere';

  @override
  String get recurringSkipIncome => 'I already got it elsewhere';

  @override
  String get recurringSkipped => 'Moved to the next due date';

  @override
  String get recurringDescription => 'What is it?';

  @override
  String get recurringIncomeHint => 'Salary';

  @override
  String get recurringExpenseHint => 'Rent';

  @override
  String get recurringAccount => 'Account';

  @override
  String get recurringAmount => 'Amount';

  @override
  String get recurringFrequency => 'Repeats';

  @override
  String get recurringStart => 'First due date';

  @override
  String get recurringErrorDescription => 'Say what it is';

  @override
  String get recurringErrorCategory => 'Choose a category';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend deducts it while it\'s pending in the period. The currency is the account\'s.';

  @override
  String get recurringCreate => 'Save';

  @override
  String get recurringDelete => 'Deactivate';

  @override
  String recurringDeleteTitle(String name) {
    return 'Deactivate $name?';
  }

  @override
  String get recurringDeleteBody =>
      'It stops coming due. The transactions it already recorded stay.';

  @override
  String get recurringErrorPlanLimit =>
      'Your plan doesn\'t allow more recurring items';

  @override
  String get recurringNotFound => 'We couldn\'t find this recurring item.';

  @override
  String get moneySettingsTitle => 'Currency and savings';

  @override
  String get moneySettingsMain => 'Main currency';

  @override
  String get moneySettingsMainHint =>
      'It\'s the one the Map and reports show first. Chosen from My currencies.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Use $code as your main currency?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Your amounts don\'t change: only which currency you see first.';

  @override
  String get moneySettingsChange => 'Change';

  @override
  String get moneySettingsMine => 'My currencies';

  @override
  String get moneySettingsAdd => 'Add currency';

  @override
  String moneySettingsRemove(String code) {
    return 'Remove $code';
  }

  @override
  String get moneySettingsLockedMain => 'It\'s your main currency';

  @override
  String get moneySettingsLockedAccounts => 'It has active accounts';

  @override
  String get moneySettingsSavings => 'Planned savings';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'What you set aside each period, in $code. Safe to Spend deducts it; 0 if you don\'t set anything aside.';
  }

  @override
  String get moneySettingsSaved => 'Saved';

  @override
  String get moneySettingsErrorInUse =>
      'It can\'t be removed: it\'s the main one or has active accounts';

  @override
  String get noticesSettingsTitle => 'Notifications';

  @override
  String get noticeMoneyStory => 'Monthly Money Story';

  @override
  String get noticeRecurring => 'Upcoming payments';

  @override
  String get noticeGoalMilestone => 'Goal milestones';

  @override
  String get noticeGoalAchieved => 'Goal achieved';

  @override
  String get noticeBudgetThreshold => 'Budget at 80 %';

  @override
  String get noticeBudgetExceeded => 'Budget exceeded';

  @override
  String get noticeSecurity => 'Account security';

  @override
  String get noticeAlwaysOn => 'Always on';

  @override
  String get noticeSaveError => 'We couldn\'t save the change. Try again.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      one: '1 unread',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'All read';

  @override
  String get inboxMarkRead => 'Mark all as read';

  @override
  String get inboxMarkError => 'Couldn\'t mark them as read. Try again.';

  @override
  String get inboxSettings => 'Notification settings';

  @override
  String get inboxEmpty =>
      'You don\'t have any notifications yet. Here you\'ll see your goals, budgets and upcoming payments.';

  @override
  String get inboxMore => 'See earlier notifications';

  @override
  String get inboxUnreadLabel => 'Unread';

  @override
  String get inboxToday => 'Today';

  @override
  String get inboxYesterday => 'Yesterday';

  @override
  String get voiceTitle => 'Voice entry';

  @override
  String get voiceDictate => 'Dictate';

  @override
  String get voiceStop => 'Stop';

  @override
  String get voiceHint =>
      'Tap the microphone and say your expense or income, for example: “Lunch 35 on the Visa”.';

  @override
  String get voiceListening => 'Listening… tap to stop (up to 60 seconds).';

  @override
  String get voiceProcessing => 'Understanding what you said…';

  @override
  String get voiceCancel => 'Cancel';

  @override
  String get voiceWriteLabel => 'Or type it';

  @override
  String get voiceWriteHint => 'Taxi 20 in cash';

  @override
  String get voiceSend => 'Send';

  @override
  String get voicePrivacy =>
      'Audio is not stored · your balances never go to the AI';

  @override
  String get voiceConfirmTitle => 'Review and confirm';

  @override
  String get voiceCategory => 'Category';

  @override
  String get voiceAccount => 'Account';

  @override
  String get voiceDate => 'Date';

  @override
  String get voiceToday => 'Today';

  @override
  String get voiceMissing => 'Missing';

  @override
  String get voiceMissingAmount => 'Amount missing';

  @override
  String voiceNoAccountIn(String currency) {
    return 'You don\'t have an account in $currency. Create one or record it in another account?';
  }

  @override
  String get voiceCreateAccount => 'Create an account';

  @override
  String get voiceOtherAccount => 'Record it in another account';

  @override
  String get voiceCorrect => 'Edit';

  @override
  String get voiceConfirm => 'Confirm';

  @override
  String get voiceErrorMic =>
      'To dictate, allow the microphone in your phone\'s settings.';

  @override
  String get voiceErrorFailed =>
      'We couldn\'t understand what you said. Try again or type it.';

  @override
  String get voiceErrorPlanLimit =>
      'You\'ve used all your plan\'s voice entries this month.';

  @override
  String get voiceErrorAudio =>
      'The audio couldn\'t be sent. Record again, up to 60 seconds.';

  @override
  String get voiceErrorQueue =>
      'Voice entry isn\'t available right now. Try again in a little while.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used of $limit voice entries used this month';
  }

  @override
  String voiceListHint(int count) {
    return 'Your phrase had $count transactions. Tap one to edit it.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Confirm $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions recorded',
      one: 'Transaction recorded',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plan';

  @override
  String get plansTitle => 'Plans';

  @override
  String get plansClose => 'Close';

  @override
  String get plansBilling => 'How to pay';

  @override
  String get plansMonthly => 'Monthly';

  @override
  String get plansYearly => 'Yearly';

  @override
  String get plansFree => 'Free';

  @override
  String get plansPerMonth => 'per month';

  @override
  String get plansPerYear => 'per year';

  @override
  String plansSaving(String pct) {
    return 'Save $pct %';
  }

  @override
  String get plansUnlimited => 'Unlimited';

  @override
  String get plansCash => 'Cash';

  @override
  String get plansIncluded => 'Included';

  @override
  String get plansNotIncluded => 'Not included';

  @override
  String get plansCurrent => 'Your plan';

  @override
  String plansYourPlan(String name) {
    return 'Your plan: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used of $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'You\'ve reached your plan\'s limit on: $features';
  }

  @override
  String get plansFeature => 'What\'s included';

  @override
  String plansChoose(String name) {
    return 'Choose $name';
  }

  @override
  String get plansSoon =>
      'Soon you\'ll be able to pay for a plan in the app. For now everyone uses the Free plan.';

  @override
  String get plansKeepFree => 'Stay on Free';

  @override
  String get plansStatusTrial => 'On trial';

  @override
  String get plansStatusGrace => 'Check your payment';

  @override
  String get plansStatusOnHold =>
      'Payment pending: you have the Free plan\'s limits';

  @override
  String categoriesMore(int count) {
    return 'More ($count)';
  }

  @override
  String get categoriesFewer => 'Less';

  @override
  String get statusNotFoundCode => 'Error 404';

  @override
  String get statusNotFoundTitle => 'This screen doesn\'t exist';

  @override
  String get statusNotFoundBody =>
      'The link may be wrong or the screen may have moved.';

  @override
  String get statusNotFoundHome => 'Go to the Map';

  @override
  String get planLimitTitle => 'You\'ve reached your plan\'s limit';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used of $limit. Change your plan to get more.';
  }

  @override
  String get planLimitSeePlans => 'See plans';

  @override
  String planLimitLeft(int left, int limit) {
    return '$left of $limit left this month';
  }

  @override
  String plansChanged(String name) {
    return 'Done: you now have the $name plan';
  }

  @override
  String get plansNoCharge =>
      'No charge for now: the change is immediate and you can switch back anytime.';

  @override
  String plansChooseFree(String name) {
    return 'Go back to $name';
  }

  @override
  String get plansChangeError => 'We couldn\'t change your plan. Try again.';

  @override
  String get plansDowngradeNote =>
      'Moving to a smaller plan deletes nothing: what you have stays, but you can\'t create more until you\'re within the limit.';

  @override
  String get recurringCurrency => 'Currency';

  @override
  String get recurringPayWith => 'Which account do you pay with?';

  @override
  String get recurringPayPickAccount => 'Pick the account you pay with';

  @override
  String get errorAccountInsufficient =>
      'The account doesn\'t have enough balance';

  @override
  String get goalsErrorNameTaken => 'You already have a goal with that name';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread notifications',
      one: '1 unread notification',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Due $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count payments due today',
      one: 'You have a payment due today',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Pay it now and pick the account: cash or card.';

  @override
  String get mapDuePay => 'Pay';

  @override
  String get mapForecastVariable =>
      'It also subtracts your everyday spending, per month:';

  @override
  String get voiceNotInPlanTitle => 'Voice entry is part of the paid plans';

  @override
  String get voiceNotInPlanBody =>
      'With Premium you dictate your expenses and income and MoneyMap records them for you.';

  @override
  String get categoriesErrorEmoji =>
      'Category names can\'t have emojis: the icon already shows it';

  @override
  String recurringOverdue(String date) {
    return 'Was due on $date';
  }

  @override
  String get recurringDueToday => 'Due today';

  @override
  String recurringDueOn(String date) {
    return 'Due on $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Paid after the $date one';
  }

  @override
  String get recurringErrorDuplicate =>
      'You already have the same one: same name, amount and frequency';

  @override
  String get onboardingCardBalanceRequired =>
      'Enter the card\'s balance, even if it\'s 0';

  @override
  String mapThisMonth(String month) {
    return '$month · this month';
  }

  @override
  String get mapPastMonthNote =>
      'What came in, what went out and what you saved that month. Safe to Spend and To pay are only for the current month.';

  @override
  String get mapPastMonthBalance => 'Balance at the end';

  @override
  String mapPastMonthMovements(String month) {
    return 'See $month\'s transactions';
  }

  @override
  String get mapBackToNow => 'Back to this month';

  @override
  String get receiptTitle => 'Receipt';

  @override
  String get receiptAttach => 'Attach a photo of the receipt';

  @override
  String get receiptCamera => 'Take a photo';

  @override
  String get receiptGallery => 'Choose from gallery';

  @override
  String get receiptReplace => 'Change photo';

  @override
  String get receiptRemove => 'Remove';

  @override
  String get receiptAttached => 'Receipt saved';

  @override
  String get receiptRemoved => 'Receipt removed';

  @override
  String get receiptLoadError =>
      'We couldn\'t load the photo. Tap to try again.';

  @override
  String get receiptErrorInvalid =>
      'The photo must be a JPEG, PNG or WebP of up to 5 MB';

  @override
  String get receiptSemantics =>
      'Photo of the receipt. Tap to see it full size.';

  @override
  String get quickAddNeedBoth =>
      'Enter the amount and choose a category to save';

  @override
  String get quickAddNeedAmount => 'Enter the amount to save';

  @override
  String get quickAddNeedCategory => 'Choose a category to save';

  @override
  String get receiptAttachOptional => 'Attach receipt';

  @override
  String get receiptOptional => 'Optional';

  @override
  String get receiptAttachedLabel => 'Receipt attached';

  @override
  String get receiptReminderTitle => 'Save without a receipt?';

  @override
  String get receiptReminderBody =>
      'We recommend uploading a photo of the ticket or invoice: that way you keep proof of every expense. You can attach it now or later, from the expense.';

  @override
  String get receiptReminderSkip => 'Save without receipt';

  @override
  String get receiptReminderAttach => 'Attach receipt';

  @override
  String get receiptReminderDontShow => 'Don\'t show this again';

  @override
  String get agendaErrorNotFound => 'The event was not found or was deleted.';

  @override
  String get agendaErrorValidation => 'The event data is not valid.';

  @override
  String get agendaLoadError => 'Could not load the activity.';

  @override
  String get agendaFormLoadError => 'Could not load the event.';

  @override
  String get agendaEventNotFound => 'Event not found';

  @override
  String get agendaDetailTitle => 'Activity Details';

  @override
  String get agendaNewTitle => 'New Activity';

  @override
  String get agendaEditTitle => 'Edit Activity';

  @override
  String get agendaSettingsTitle => 'Agenda Settings';

  @override
  String get agendaSync => 'Sync';

  @override
  String get agendaSettingsTooltip => 'Settings';

  @override
  String get agendaFilters => 'Filters';

  @override
  String get agendaCreate => 'Create Activity';

  @override
  String get agendaSaveChanges => 'Save changes';

  @override
  String get agendaSaving => 'Saving...';

  @override
  String get agendaDelete => 'Delete';

  @override
  String get agendaEdit => 'Edit';

  @override
  String get agendaCancel => 'Cancel';

  @override
  String get agendaSeeAll => 'See all';

  @override
  String get agendaApplyFilters => 'Apply filters';

  @override
  String get agendaClearFilters => 'Clear';

  @override
  String get agendaViewList => 'List';

  @override
  String get agendaViewCalendar => 'Calendar';

  @override
  String get agendaViewDay => 'Day';

  @override
  String get agendaFilterAll => 'All';

  @override
  String get agendaFilterActivities => 'Activities';

  @override
  String get agendaFilterPayments => 'Payments';

  @override
  String get agendaBackToCalendar => 'Back to calendar';

  @override
  String get agendaEmptyTitle => 'No scheduled events';

  @override
  String get agendaEmptyBody =>
      'Tap \"+\" to create a new activity or reminder.';

  @override
  String get agendaPaymentsSection => 'Scheduled fixed payments';

  @override
  String get agendaToday => 'Today';

  @override
  String get agendaTomorrow => 'Tomorrow';

  @override
  String agendaNextDue(String date) {
    return 'Next due: $date';
  }

  @override
  String get agendaPayment => 'Payment';

  @override
  String get agendaUpcomingEvents => 'Upcoming events';

  @override
  String get agendaNoUpcomingEvents => 'No upcoming events.';

  @override
  String get agendaFieldDate => 'Date';

  @override
  String get agendaFieldSchedule => 'Time';

  @override
  String get agendaFieldRecurrence => 'Repetition';

  @override
  String get agendaFieldDescription => 'Description';

  @override
  String get agendaFieldFrom => 'From';

  @override
  String get agendaFieldUntil => 'Until';

  @override
  String get agendaTitleLabel => 'Title *';

  @override
  String get agendaTitleHint => 'E.g. Training, Meeting with client';

  @override
  String get agendaTitleRequired => 'Title is required';

  @override
  String get agendaTitleMaxLength => 'Maximum 120 characters';

  @override
  String get agendaDescriptionLabel => 'Description (optional)';

  @override
  String get agendaDescriptionHint => 'Add notes or details...';

  @override
  String get agendaActivityTypeLabel => 'Activity type';

  @override
  String get agendaRepeatLabel => 'Repeat (optional)';

  @override
  String get agendaSchedulePayment => 'Schedule payment';

  @override
  String get agendaRecurrenceNone => 'Does not repeat';

  @override
  String get agendaRecurrenceWeekly => 'Every week';

  @override
  String get agendaRecurrenceMonthly => 'Every month';

  @override
  String get agendaRecurrenceYearly => 'Every year';

  @override
  String get agendaReminderNone => 'No reminder';

  @override
  String get agendaReminderAtEvent => 'At the event time';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minutes before';
  }

  @override
  String get agendaReminderHour => '1 hour before';

  @override
  String agendaReminderHours(int hours) {
    return '$hours hours before';
  }

  @override
  String get agendaReminderDay => '1 day before';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Study';

  @override
  String get agendaWork => 'Work';

  @override
  String get agendaMeeting => 'Meeting';

  @override
  String get agendaAppointment => 'Appointment';

  @override
  String get agendaPersonal => 'Personal';

  @override
  String get agendaOther => 'Other';

  @override
  String get agendaDeleteTitle => 'Delete this activity?';

  @override
  String agendaDeleteBody(String title) {
    return 'This action cannot be undone. All future occurrences of \"$title\" will be deleted.';
  }

  @override
  String get agendaExternalCalendar => 'External calendar';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Coming soon';

  @override
  String get agendaRemindersSection => 'Reminders';

  @override
  String get agendaRemindersTitle => 'Activity reminders';

  @override
  String get agendaRemindersLead => 'Get notified before your activities start';

  @override
  String get agendaLeadTime => 'Lead time';

  @override
  String get agendaDefaultView => 'Default view';

  @override
  String get agendaViewListDay => 'List grouped by day';

  @override
  String get agendaViewCalendarMonth => 'Monthly calendar';

  @override
  String get agendaSyncConnect => 'Connect your calendar';

  @override
  String get agendaSyncBody =>
      'Sync your events with external calendars to see your activities and finances in one place.';

  @override
  String get agendaSyncPhase2 => 'Integration under development (Phase 2)';

  @override
  String get agendaActivity => 'Activity';

  @override
  String get agendaReminder => 'Reminder';

  @override
  String get agendaCalendars => 'Calendars';

  @override
  String get agendaMyCalendar => 'My calendar';

  @override
  String get agendaErrorNetwork => 'Check your connection and try again';
}
