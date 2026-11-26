// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Wstecz';

  @override
  String get commonComingSoon => 'Wkrótce dostępne';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Ukryta kwota';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Brak połączenia';

  @override
  String get errorUnknown => 'Coś poszło nie tak. Spróbuj ponownie.';

  @override
  String get sessionExpired => 'Twoja sesja wygasła. Zaloguj się ponownie';

  @override
  String get registerTitle => 'Załóż konto';

  @override
  String get registerEmailTitle => 'Twój e-mail';

  @override
  String get registerEmailSubtitle => 'Wyślemy ci link, żeby go potwierdzić';

  @override
  String get registerEmailInvalid => 'Sprawdź e-mail, czegoś brakuje';

  @override
  String get registerEmailTaken => 'Ten e-mail ma już konto';

  @override
  String get registerEmailTakenTitle => 'Masz już konto';

  @override
  String get registerEmailTakenBody => 'Zaloguj się hasłem';

  @override
  String get registerForgotPassword => 'Nie pamiętasz hasła?';

  @override
  String get registerSendLink => 'Wyślij link';

  @override
  String get verifyEmailTitle => 'Sprawdź skrzynkę';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Link wygaśnie za $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Kliknij link, który ci wysłaliśmy';

  @override
  String get verifyEmailContinue => 'Potwierdzone · Dalej';

  @override
  String get verifyEmailResend => 'Wyślij link ponownie';

  @override
  String verifyEmailResendIn(String time) {
    return 'Wyślij ponownie za $time';
  }

  @override
  String get verifyEmailResent => 'Link wysłany ponownie';

  @override
  String get verifyEmailChange => 'Zmień e-mail';

  @override
  String get verifyEmailNotSeenTitle => 'Jeszcze nie potwierdzono';

  @override
  String get verifyEmailNotSeenBody => 'Otwórz link z e-maila';

  @override
  String get verifyEmailExpiredTitle => 'Link wygasł';

  @override
  String get verifyEmailExpiredBody => 'Jest ważny 5 minut. Poproś o nowy.';

  @override
  String get verifyEmailSendNew => 'Wyślij nowy link';

  @override
  String get verifyEmailVerifiedTitle => 'E-mail potwierdzony';

  @override
  String get verifyEmailVerifiedBody => 'Możesz już założyć konto';

  @override
  String get verifyEmailVerifiedContinue => 'Dalej';

  @override
  String get verifyEmailRestart => 'Potwierdź e-mail jeszcze raz';

  @override
  String get detailsTitle => 'Twoje dane';

  @override
  String get resetEmailTitle => 'Nie pamiętasz hasła?';

  @override
  String get resetEmailSubtitle =>
      'Wpisz e-mail, a wyślemy ci 6-cyfrowy kod do ustawienia nowego hasła';

  @override
  String get resetBackToLogin => 'Wróć do logowania';

  @override
  String resetExpiresIn(int minutes) {
    return 'Jeśli twój e-mail ma konto, wyślemy ci 6-cyfrowy kod. Wygaśnie za $minutes min';
  }

  @override
  String get resetSendCode => 'Wyślij kod';

  @override
  String get resetCodeLabel => '6-cyfrowy kod';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Kod się nie zgadza albo wygasł. Poproś o nowy';

  @override
  String get resetVerifyCode => 'Sprawdź kod';

  @override
  String get resetResendCode => 'Wyślij kod ponownie';

  @override
  String get resetCodeResent => 'Kod wysłany ponownie';

  @override
  String get resetDemoCode => 'Tryb demo: kod to 123456';

  @override
  String get resetNewTitle => 'Ustaw nowe hasło';

  @override
  String get resetNewSubtitle =>
      'Po zapisaniu zostaniesz wylogowany na innych urządzeniach';

  @override
  String get resetNewPasswordLabel => 'Nowe hasło';

  @override
  String get resetSave => 'Zapisz hasło';

  @override
  String get resetDoneTitle => 'Hasło zaktualizowane';

  @override
  String get resetDoneBody => 'Możesz już zalogować się nowym hasłem';

  @override
  String get resetSignIn => 'Zaloguj się';

  @override
  String detailsEmailVerified(String email) {
    return '$email potwierdzony';
  }

  @override
  String get registerFirstNameLabel => 'Imię';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Nazwisko';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-mail';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Hasło';

  @override
  String get registerPasswordConfirmLabel => 'Potwierdź hasło';

  @override
  String get registerPasswordsMatch => 'Hasła są zgodne';

  @override
  String get registerPasswordsDontMatch => 'Hasła nie są zgodne';

  @override
  String get passwordShow => 'Pokaż hasło';

  @override
  String get passwordHide => 'Ukryj hasło';

  @override
  String get registerPasswordStrengthWeak => 'Słabe hasło';

  @override
  String get registerPasswordStrengthFair => 'Średnie hasło';

  @override
  String get registerPasswordStrengthGood => 'Silne hasło';

  @override
  String get registerPasswordStrengthStrong => 'Bardzo silne hasło';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level z $total';
  }

  @override
  String get registerTermsPrefix => 'Akceptuję ';

  @override
  String get registerTermsLink => 'Regulamin';

  @override
  String get registerTermsMiddle => ' i ';

  @override
  String get registerPrivacyLink => 'Politykę prywatności';

  @override
  String get registerSubmit => 'Załóż konto';

  @override
  String get registerHaveAccount => 'Masz już konto? ';

  @override
  String get registerSignIn => 'Zaloguj się';

  @override
  String get registerErrorRequired => 'To pole jest wymagane';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Użyj co najmniej $min znaków';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Regulamin się zmienił. Zaktualizuj aplikację, aby go zaakceptować';

  @override
  String get registerErrorVerificationExpired =>
      'Twoje potwierdzenie wygasło. Poproś o nowy link';

  @override
  String get registerErrorEmailNotVerified =>
      'Twój e-mail nie jest jeszcze potwierdzony';

  @override
  String get placeholderQuickAddTitle => 'Dodaj';

  @override
  String get placeholderSettingsTitle => 'Ustawienia';

  @override
  String get placeholderNoticesTitle => 'Powiadomienia';

  @override
  String get placeholderAccountsTitle => 'Konta';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Transakcje';

  @override
  String get navGoals => 'Cele';

  @override
  String get navScenarios => 'Scenariusze';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Dodaj transakcję';

  @override
  String get navMain => 'Start';

  @override
  String get mapProfile => 'Profil i ustawienia';

  @override
  String get mapNotices => 'Powiadomienia';

  @override
  String get mapShowAmounts => 'Pokaż kwoty';

  @override
  String get mapHideAmounts => 'Ukryj kwoty';

  @override
  String get mapCurrencies => 'Waluta';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'łącznie';

  @override
  String get mapIncome => 'Wpływy';

  @override
  String get mapExpenses => 'Wydatki';

  @override
  String get mapPayables => 'Do zapłaty';

  @override
  String get mapOpenBreakdown => 'Zobacz, skąd bierze się Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zgodnie z planem · zostało $days dnia',
      many: 'Zgodnie z planem · zostało $days dni',
      few: 'Zgodnie z planem · zostały $days dni',
      one: 'Zgodnie z planem · został 1 dzień',
      zero: 'Zgodnie z planem · ostatni dzień',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zostało $days dnia',
      many: 'Zostało $days dni',
      few: 'Zostały $days dni',
      one: 'Został 1 dzień',
      zero: 'Ostatni dzień okresu',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Waluta główna';

  @override
  String get mapEstimate => 'Szacunek na podstawie twoich danych';

  @override
  String get mapNegative =>
      'Twoje zobowiązania w tym okresie przekraczają dostępne saldo';

  @override
  String get mapError => 'Nie udało się obliczyć twojego Safe to Spend';

  @override
  String get mapRetry => 'Spróbuj ponownie';

  @override
  String get mapEmptyTitle => 'Twoja mapa jest pusta';

  @override
  String get mapEmptyBody =>
      'Dodaj swoje wpływy, aby zobaczyć, ile możesz wydać';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Wstecz';

  @override
  String get safeToSpendBalance => 'Obecne saldo';

  @override
  String get safeToSpendRecurring => 'Stałe płatności';

  @override
  String get safeToSpendPlannedSavings => 'Planowane oszczędności';

  @override
  String get safeToSpendGoals => 'Wpłaty na cele';

  @override
  String get safeToSpendFree => 'Wolne';

  @override
  String get safeToSpendEditSavings => 'Edytuj planowane oszczędności';

  @override
  String get safeToSpendDefineSavings => 'Ustaw';

  @override
  String get safeToSpendChart =>
      'Obecne saldo minus zaległe stałe płatności, planowane oszczędności i wpłaty na cele: to, co zostaje wolne';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Okres od $start do $end';
  }

  @override
  String get mapCash => 'Gotówka';

  @override
  String get mapCard => 'Karta';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count więcej',
      many: '+$count więcej',
      few: '+$count więcej',
      one: '+1 więcej',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Zobacz wszystkie konta';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Karta •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Uzupełnij swoją mapę';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done z $total';
  }

  @override
  String get mapSetupIncome => 'Dodaj swoje wpływy';

  @override
  String get mapSetupFixedExpenses => 'Dodaj stałe wydatki';

  @override
  String get mapSetupFirstExpense => 'Zapisz swój pierwszy wydatek';

  @override
  String get mapSetupDone => 'Gotowe';

  @override
  String get mapBudgetsTitle => 'Budżety';

  @override
  String get mapBudgetsEmpty =>
      'Ustaw miesięczny limit dla kategorii i zobacz, w jakim tempie wydajesz.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: wykorzystano $value %';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Potrzeby';

  @override
  String get mapFlowLifestyle => 'Styl życia';

  @override
  String get mapFlowGoals => 'Cele';

  @override
  String get mapFlowAvailable => 'Dostępne';

  @override
  String get mapAllCurrencies => 'Wszystkie';

  @override
  String get mapAllNote => 'Każda waluta osobno, bez sumowania';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · główna';
  }

  @override
  String get mapNoAccounts => 'Dodaj konto, aby zobaczyć, ile możesz wydać';

  @override
  String get loginLogoLabel => 'Logo MoneyMap';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Hasło';

  @override
  String get loginSubmit => 'Zaloguj się';

  @override
  String get loginOrContinueWith => 'lub kontynuuj przez';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Kontynuuj przez Google';

  @override
  String get loginAppleSemantics => 'Kontynuuj przez Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Nie udało się otworzyć Google na tym telefonie';

  @override
  String get loginErrorGoogle =>
      'Google nie potwierdził twojego konta. Spróbuj ponownie';

  @override
  String get loginErrorAppleUnavailable =>
      'Nie udało się otworzyć Apple na tym telefonie';

  @override
  String get loginErrorApple =>
      'Apple nie potwierdził twojego konta. Spróbuj ponownie';

  @override
  String get profileTitle => 'Uzupełnij swój profil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Minęło zbyt dużo czasu. Zaloguj się ponownie przez $provider';
  }

  @override
  String get profileErrorEmailRequired => 'Wpisz e-mail, aby założyć konto';

  @override
  String get loginNewHere => 'Pierwszy raz tutaj? ';

  @override
  String get loginCreateAccount => 'Załóż konto';

  @override
  String get loginErrorInvalidCredentials => 'Nieprawidłowy e-mail lub hasło';

  @override
  String get loginErrorRateLimited =>
      'Zbyt wiele prób. Odczekaj chwilę i spróbuj ponownie';

  @override
  String onboardingStep(int step, int total) {
    return 'Krok $step z $total';
  }

  @override
  String get onboardingLoadError => 'Nie udało się wczytać twoich danych';

  @override
  String get onboardingRetry => 'Spróbuj ponownie';

  @override
  String get onboardingContinue => 'Dalej';

  @override
  String get onboardingErrorPlanLimit =>
      'Twój plan nie pozwala na kolejną kartę. Możesz ją dodać później w sekcji Plany';

  @override
  String get onboardingErrorCurrency =>
      'Ta waluta jest niedostępna. Wybierz inną';

  @override
  String get onboardingErrorCategory =>
      'Nie znaleźliśmy kategorii. Możesz ją dodać później';

  @override
  String get onboardingCountryTitle => 'W jakim kraju mieszkasz?';

  @override
  String get onboardingCountrySubtitle =>
      'Na podstawie kraju podpowiemy ci walutę i banki';

  @override
  String get onboardingCountrySearch => 'Szukaj kraju';

  @override
  String get onboardingCountryEmpty => 'Nie znaleźliśmy tego kraju';

  @override
  String get onboardingSuggestedCurrency => 'Sugerowana waluta';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banku',
      many: '$count banków',
      few: '$count banki',
      one: '1 bank',
      zero: 'Brak banków',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Wybierz walutę główną';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Sugerowana dla kraju $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Zmień';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGEROWANA';

  @override
  String get onboardingCurrencyFreePlan =>
      'W planie Darmowym używasz 1 waluty.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Zobacz wszystkie waluty ($count)';
  }

  @override
  String get onboardingCurrencySeeLess => 'Pokaż mniej';

  @override
  String get onboardingCurrencyNoConversion =>
      'Możesz mieć konta w innych walutach. MoneyMap ich nie przelicza';

  @override
  String get onboardingAccountsTitle => 'Gdzie są twoje pieniądze?';

  @override
  String get onboardingAccountsSubtitle =>
      'Twoja gotówka i karty, których używasz';

  @override
  String get onboardingCash => 'Gotówka';

  @override
  String onboardingCashLabel(String currency) {
    return 'Saldo gotówki w $currency';
  }

  @override
  String get onboardingCards => 'Twoje karty';

  @override
  String get onboardingCardsFreeChip => 'Darmowy · 1 karta';

  @override
  String get onboardingBankSearch => 'Szukaj banku lub portfela';

  @override
  String get onboardingBankCustom => 'Własna';

  @override
  String get onboardingErrorAmount =>
      'Sprawdź kwotę: ma więcej miejsc po przecinku, niż używa waluta';

  @override
  String get onboardingErrorValidation => 'Sprawdź dane i spróbuj ponownie';

  @override
  String get onboardingErrorIncomplete =>
      'Brakuje jednego kroku: przeniesiemy cię tam';

  @override
  String get onboardingBankOthers => 'Inne';

  @override
  String get onboardingBankAllTitle => 'Banki i portfele';

  @override
  String get onboardingCardSaved => 'Karta dodana';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Karta $bank z końcówką $last4 dodana';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Plan Darmowy: 1 karta z 1 instytucji. Aby mieć więcej, zobacz plany';

  @override
  String get onboardingCardBankName => 'Bank lub portfel';

  @override
  String get onboardingCardLast4 => 'Ostatnie 4 cyfry';

  @override
  String get onboardingCardLast4Invalid => 'To 4 cyfry';

  @override
  String get onboardingCardLast4Required => 'Wpisz ostatnie 4 cyfry';

  @override
  String get onboardingCardBalance => 'Obecne saldo';

  @override
  String get onboardingCardTitle => 'Twoja karta';

  @override
  String get onboardingCustomCardTitle => 'Własna karta';

  @override
  String get onboardingCardEntity => 'Instytucja';

  @override
  String get onboardingCardWriteManual => 'Wpisz ręcznie';

  @override
  String get onboardingCardFromCatalog => 'Wybierz z listy';

  @override
  String get onboardingCardChange => 'Zmień';

  @override
  String get onboardingCardDefaultBank => 'Mój bank';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Zapisz kartę';

  @override
  String get onboardingCashOnly => 'Na razie tylko gotówka';

  @override
  String get onboardingPeriodTitle => 'Jak często planujesz?';

  @override
  String get onboardingPeriodSubtitle =>
      'Tak obliczamy, ile zostaje ci wolne w każdym okresie';

  @override
  String get onboardingPeriodWeekly => 'Co tydzień';

  @override
  String get onboardingPeriodWeeklyDetail => 'W każdy poniedziałek';

  @override
  String get onboardingPeriodSemiMonthly => 'Co pół miesiąca';

  @override
  String get onboardingPeriodSemiMonthlyDetail => '1. i 15. dnia';

  @override
  String get onboardingPeriodMonthly => 'Co miesiąc';

  @override
  String get onboardingPeriodMonthlyDetail => '1. dnia każdego miesiąca';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Pomiń wpływy i wydatki';

  @override
  String onboardingCardName(String bank) {
    return 'Karta $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Łącznie dostępne';

  @override
  String get onboardingIncomeTitle => 'Ile dostajesz miesięcznie?';

  @override
  String get onboardingOptional => 'Opcjonalne. Możesz dodać to później.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Miesięczne wpływy w $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Co miesiąc';

  @override
  String get onboardingIncomeOther => 'Inny wpływ';

  @override
  String get onboardingIncomeFallback => 'Miesięczne wpływy';

  @override
  String get onboardingExpensesTitle => 'Twoje stałe wydatki w miesiącu';

  @override
  String get onboardingExpensesSubtitle =>
      'Opcjonalne. Możesz dodać je później.';

  @override
  String get onboardingExpenseAdd => 'Dodaj stały wydatek';

  @override
  String get onboardingExpenseName => 'Nazwa wydatku';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Kwota: $name';
  }

  @override
  String get onboardingExpenseFallback => 'Stały wydatek';

  @override
  String get onboardingCommittedMonth => 'Zobowiązania miesięcznie';

  @override
  String get onboardingSeeMoneyMap => 'Zobacz mój MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Wpływy';

  @override
  String get onboardingCommitted => 'Zobowiązania';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Cele później';

  @override
  String get onboardingBudgetsLater => 'Budżety później';

  @override
  String get onboardingFirstExpense => 'Zapisz mój pierwszy wydatek';

  @override
  String get onboardingGoToMap => 'Przejdź do Map';

  @override
  String get onboardingAmountInvalid => 'Sprawdź kwotę';

  @override
  String get onboardingAmountTooLarge => 'Kwota jest za duża';

  @override
  String get onboardingAmountZero => 'Wpisz kwotę większą niż 0';

  @override
  String get onboardingCardNameRequired => 'Wpisz nazwę banku lub portfela';

  @override
  String get onboardingExpenseNameRequired => 'Nadaj wydatkowi nazwę';

  @override
  String get onboardingNameTooLong => 'To za długie';

  @override
  String get nameNeedsText =>
      'Użyj liter lub cyfr w nazwie, nie tylko symboli lub emoji';

  @override
  String get onboardingClearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get commonRetry => 'Spróbuj ponownie';

  @override
  String get placeholderPlansTitle => 'Plany';

  @override
  String get accountsTitle => 'Konta';

  @override
  String get accountsNew => 'Nowe konto';

  @override
  String get accountsNewTitle => 'Nowe konto';

  @override
  String get accountsEditTitle => 'Edytuj konto';

  @override
  String get accountsEmpty =>
      'Nie masz jeszcze kont. Dodaj gotówkę lub kartę, aby zacząć.';

  @override
  String get accountsNotFound => 'Nie znaleźliśmy tego konta.';

  @override
  String get accountsDefault => 'Domyślne';

  @override
  String get accountsTypeLabel => 'Rodzaj konta';

  @override
  String get accountsTypeCash => 'Gotówka';

  @override
  String get accountsTypeCard => 'Karta';

  @override
  String get accountsName => 'Nazwa';

  @override
  String get accountsNameHintCash => 'Gotówka';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Obecne saldo';

  @override
  String get accountsCurrency => 'Waluta';

  @override
  String get accountsCurrencyHint =>
      'Walutę można poprawić tylko wtedy, gdy konto nie ma transakcji.';

  @override
  String get accountsCurrencySearch => 'Szukaj po kodzie lub nazwie';

  @override
  String get accountsCurrencyNoMatch => 'Brak walut o tej nazwie';

  @override
  String get accountsMyCurrencies => 'Moje waluty';

  @override
  String get accountsOtherCurrencies => 'Inne waluty';

  @override
  String get accountsMainCurrency => 'Waluta główna';

  @override
  String get accountsLast4 => 'Ostatnie 4';

  @override
  String get accountsBank => 'Instytucja finansowa';

  @override
  String get accountsBankHint => 'Wybierz swój bank';

  @override
  String get accountsSave => 'Zapisz';

  @override
  String get accountsSeePlans => 'Zobacz plany';

  @override
  String get accountsCreateAnother => 'Utwórz kolejne konto';

  @override
  String get accountsErrorNameEmpty => 'Nadaj kontu nazwę';

  @override
  String get accountsErrorNameTooLong => 'To za długie';

  @override
  String get accountsErrorLast4 => 'Wpisz ostatnie 4 cyfry';

  @override
  String get accountsErrorBank => 'Wybierz instytucję finansową';

  @override
  String get accountsErrorAmount => 'Sprawdź kwotę';

  @override
  String get accountsErrorPlanLimit => 'Twój plan nie pozwala na więcej kart';

  @override
  String get accountsErrorNameTaken => 'Masz już konto o tej nazwie';

  @override
  String get accountsErrorCurrencyLocked =>
      'To konto ma już transakcje: jego waluty nie można zmienić. Utwórz inne konto w tej walucie.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Ta waluta nie jest już dostępna';

  @override
  String get accountsErrorValidation => 'Sprawdź dane konta';

  @override
  String get quickAddTitle => 'Dodaj';

  @override
  String get quickAddKind => 'Rodzaj transakcji';

  @override
  String get quickAddExpense => 'Wydatek';

  @override
  String get quickAddIncome => 'Wpływ';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Kwota: $amount';
  }

  @override
  String get quickAddCategory => 'Kategoria';

  @override
  String get quickAddMoreCategories => 'Więcej';

  @override
  String get quickAddKeypad => 'Klawiatura numeryczna';

  @override
  String get quickAddComma => 'Przecinek dziesiętny';

  @override
  String get quickAddDelete => 'Usuń';

  @override
  String get quickAddToday => 'Dziś';

  @override
  String get quickAddSave => 'Zapisz';

  @override
  String get quickAddDescription => 'Opis (opcjonalnie)';

  @override
  String get quickAddDescriptionHint => 'Np.: Lunch z zespołem';

  @override
  String get descriptionTooLong => 'Opis może mieć do 200 znaków';

  @override
  String get quickAddSavedExpense => 'Wydatek zapisany';

  @override
  String get quickAddSavedIncome => 'Wpływ zapisany';

  @override
  String get quickAddReceiptFailed =>
      'Wydatek zapisany, ale nie udało się wysłać paragonu. Dodaj go z poziomu wydatku.';

  @override
  String get quickAddNoAccounts =>
      'Aby zapisać transakcję, najpierw utwórz konto.';

  @override
  String get quickAddErrorNetwork =>
      'Brak połączenia. Twoje dane nadal tu są: dotknij Zapisz, aby spróbować ponownie.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Ta kwota nie jest w walucie tego konta';

  @override
  String get movementsEmpty =>
      'Nie masz jeszcze żadnych transakcji. Dotknij +, aby dodać pierwszą.';

  @override
  String get movementsNoMatch => 'Brak transakcji dla tego filtra.';

  @override
  String get movementsToday => 'Dziś';

  @override
  String get movementsYesterday => 'Wczoraj';

  @override
  String get movementsMore => 'Pokaż więcej';

  @override
  String get movementsLoading => 'Wczytywanie…';

  @override
  String get movementsAll => 'Wszystko';

  @override
  String get movementsExpenses => 'Wydatki';

  @override
  String get movementsIncomes => 'Wpływy';

  @override
  String get movementsTransfers => 'Przelewy';

  @override
  String get movementsGoals => 'Cele';

  @override
  String movementsGoalContribution(String goal) {
    return 'Wpłata na $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Wypłata z $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Brak wpłat i wypłat z celów dla tych filtrów.';

  @override
  String get movementsAccountFilter => 'Filtruj według konta';

  @override
  String get movementsAllAccounts => 'Wszystkie konta';

  @override
  String get movementsTransfer => 'Przelew';

  @override
  String get movementsNoCategory => 'Bez kategorii';

  @override
  String get movementTitle => 'Transakcja';

  @override
  String get movementNotFound => 'Nie znaleźliśmy tej transakcji.';

  @override
  String get movementAccount => 'Konto';

  @override
  String get movementOtherCurrency =>
      'Aby użyć innej waluty, usuń tę transakcję i zapisz ją na koncie w tej walucie.';

  @override
  String get movementDate => 'Data';

  @override
  String get movementDescription => 'Opis';

  @override
  String get movementDescriptionText =>
      'Opis musi zawierać litery lub cyfry, nie tylko symbole lub emoji';

  @override
  String get movementAmount => 'Kwota';

  @override
  String get movementSave => 'Zapisz zmiany';

  @override
  String get movementDelete => 'Usuń transakcję';

  @override
  String get movementDeleteTitle => 'Usunąć tę transakcję?';

  @override
  String get movementDeleteBody => 'Kwota wraca na saldo konta.';

  @override
  String get movementDeleteCancel => 'Anuluj';

  @override
  String get movementDeleteConfirm => 'Usuń';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Wpływy';

  @override
  String get moneyFlowNeeds => 'Potrzeby';

  @override
  String get moneyFlowLifestyle => 'Styl życia';

  @override
  String get moneyFlowGoals => 'Cele';

  @override
  String get moneyFlowAvailable => 'Dostępne';

  @override
  String get moneyFlowNoAccounts =>
      'Utwórz konto, aby zobaczyć, na co idą twoje pieniądze.';

  @override
  String get moneyFlowNoCategories =>
      'Brak wydatków w tej grupie w tym okresie.';

  @override
  String get moneyFlowMonth => 'Miesiąc';

  @override
  String get goalsNew => 'Nowy cel';

  @override
  String get goalsNewTitle => 'Nowy cel';

  @override
  String get goalsEditTitle => 'Edytuj cel';

  @override
  String get goalsEmpty =>
      'Nie masz jeszcze celów. Utwórz pierwszy i zobacz, jak rosną twoje oszczędności.';

  @override
  String get goalsNotFound => 'Nie znaleźliśmy tego celu.';

  @override
  String get goalsAchieved => 'Osiągnięty';

  @override
  String get goalsPaused => 'Wstrzymany';

  @override
  String goalsProgress(int percent) {
    return 'Postęp $percent procent';
  }

  @override
  String get goalsPriority => 'Priorytet';

  @override
  String get goalsPriority1 => 'Bardzo wysoki';

  @override
  String get goalsPriority2 => 'Wysoki';

  @override
  String get goalsPriority3 => 'Średni';

  @override
  String get goalsPriority4 => 'Niski';

  @override
  String get goalsPriority5 => 'Bardzo niski';

  @override
  String get goalsName => 'Nazwa';

  @override
  String get goalsNameHint => 'Fundusz awaryjny';

  @override
  String get goalsTarget => 'Kwota docelowa';

  @override
  String get goalsDate => 'Data docelowa';

  @override
  String get goalsNoDate => 'Bez daty';

  @override
  String get goalsCreate => 'Utwórz cel';

  @override
  String get goalsSave => 'Zapisz zmiany';

  @override
  String get goalsErrorName => 'Nadaj celowi nazwę';

  @override
  String get goalsErrorPlanLimit =>
      'Twój plan nie pozwala na więcej aktywnych celów';

  @override
  String get goalsOf => 'z';

  @override
  String get goalsContribute => 'Wpłać';

  @override
  String goalsContributeTo(String name) {
    return 'Wpłać na $name';
  }

  @override
  String get goalsWithdraw => 'Wypłać';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Wypłać z $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Odłożone w celu';

  @override
  String get goalsWithdrawTo => 'Na które konto wracają?';

  @override
  String get goalsContributeFrom => 'Z którego konta?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Nie masz konta w $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Nie możesz wypłacić więcej, niż jest w celu';

  @override
  String get goalsErrorAccountBalance => 'Na koncie jest za mało środków';

  @override
  String get goalsContributeRemaining => 'Brakuje';

  @override
  String get goalsContributeComplete => 'Zakończ cel';

  @override
  String get goalsErrorExceedsRemaining =>
      'Celowi brakuje już tylko reszty: nie możesz wpłacić więcej';

  @override
  String get goalsErrorClosed =>
      'Ten cel jest już osiągnięty lub zarchiwizowany: nie przyjmuje kolejnych wpłat';

  @override
  String get goalsErrorCurrency => 'Konto musi być w walucie celu';

  @override
  String get goalsDelete => 'Usuń cel';

  @override
  String goalsDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get goalsDeleteBody => 'Cel i jego wpłaty zostaną usunięte.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'W tym celu odłożono $amount';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Przed usunięciem wybierz, na które konto wrócą pieniądze.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Wypłać i usuń';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Nie masz konta w $currency. Utwórz je, aby odzyskać pieniądze.';
  }

  @override
  String get goalsErrorHasSaved =>
      'W tym celu są pieniądze. Przed usunięciem wypłać je na konto.';

  @override
  String get loginBiometric => 'Twarz lub odcisk palca';

  @override
  String get unlockOfferTitle =>
      'Następnym razem logować się twarzą lub odciskiem palca?';

  @override
  String get unlockOfferBody =>
      'Twój telefon sprawdza, czy to ty. MoneyMap nigdy nie widzi ani nie przechowuje twoich danych biometrycznych.';

  @override
  String get unlockOfferEnableFace => 'Włącz twarz';

  @override
  String get unlockOfferEnableFingerprint => 'Włącz odcisk palca';

  @override
  String get unlockOfferLater => 'Nie teraz';

  @override
  String unlockHello(String name) {
    return 'Cześć, $name';
  }

  @override
  String get unlockHelloAlone => 'Cześć';

  @override
  String get unlockPrivacy =>
      'Potwierdzone przez telefon · nie przechowujemy biometrii';

  @override
  String get unlockReason => 'Otwórz sesję MoneyMap';

  @override
  String get unlockUseFace => 'Użyj twarzy';

  @override
  String get unlockUseFingerprint => 'Użyj odcisku palca';

  @override
  String get unlockPassword => 'Hasło';

  @override
  String get settingsLogout => 'Wyloguj się';

  @override
  String get settingsLogoutTitle => 'Wylogować się?';

  @override
  String get settingsLogoutBody =>
      'Aby ponownie zalogować się na tym telefonie, będziesz potrzebować hasła. Odblokowanie twarzą lub odciskiem palca zostanie wyłączone.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Ile to kosztuje?';

  @override
  String get affordCategory => 'Kategoria';

  @override
  String get affordNoCategory => 'Bez kategorii';

  @override
  String get affordAnalyze => 'Analizuj';

  @override
  String get affordYesTitle => 'Stać cię na to';

  @override
  String affordYesLeft(String amount) {
    return 'Po wszystkim zostałoby ci $amount';
  }

  @override
  String get affordNotYetTitle => 'Jeszcze nie';

  @override
  String affordNotYetMissing(String amount) {
    return 'Brakuje ci $amount';
  }

  @override
  String get affordAvailable => 'Dostępne na ten zakup';

  @override
  String get affordBalance => 'Saldo dziś';

  @override
  String get affordPending => 'Do zapłaty';

  @override
  String get affordPlannedSavings => 'Planowane oszczędności';

  @override
  String get affordGoalContributions => 'Cele';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Wpływy, które jeszcze przyjdą';

  @override
  String get affordVariableLeft => 'Pozostałe wydatki zmienne';

  @override
  String get affordBreakdownNote =>
      'Odejmujemy tylko wydatki zmienne z dni, które zostały do końca okresu.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Opóźnienie o $count miesiąca',
      many: 'Opóźnienie o $count miesięcy',
      few: 'Opóźnienie o $count miesiące',
      one: 'Opóźnienie o 1 miesiąc',
      zero: 'Bez opóźnienia',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Brak tempa oszczędzania';

  @override
  String affordNotYetWhen(String month) {
    return 'Mógłbyś to kupić: $month';
  }

  @override
  String get affordCurveToday => 'Dziś';

  @override
  String get affordCurveSavings => 'Twoje oszczędności';

  @override
  String get affordCurvePrice => 'Cena';

  @override
  String get affordCurveNote =>
      'Krzywa zaczyna się od dostępnych środków, nie od salda: uwzględnia już pensję, która jeszcze przyjdzie.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Twoje oszczędności rosną o $surplus miesięcznie i osiągną $amount: $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Przy obecnych wpływach i wydatkach to się nie spina. Zmień płatności cykliczne lub oszczędności, aby zobaczyć datę.';

  @override
  String get affordGoalsInfo => 'Gdybyś zapłacił z celów:';

  @override
  String get affordLimitedHistory =>
      'Nie ma jeszcze pełnych miesięcy historii: wydatki zmienne są szacowane na podstawie bieżącego miesiąca.';

  @override
  String get affordMonthly => 'Miesięcznie';

  @override
  String affordPeriod(String start, String end) {
    return 'Od $start do $end';
  }

  @override
  String get affordMonthlyIncome => 'Wpływy';

  @override
  String get affordMonthlyExpenses => 'Wydatki';

  @override
  String get affordMonthlyGoals => 'Cele';

  @override
  String get affordMonthlySavings => 'Oszczędności';

  @override
  String get affordMonthlySurplus => 'Zostaje ci';

  @override
  String get affordEstimate => 'To szacunek, nie porada.';

  @override
  String get affordEmpty =>
      'Wpisz cenę i dotknij Analizuj, aby sprawdzić, czy stać cię na to po wpływach i wydatkach. Nic nie jest zapisywane.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Twoja pierwsza Money Story pojawi się po zamknięciu miesiąca.';

  @override
  String get storyFirstMonth =>
      'To twój pierwszy miesiąc w tej walucie: nie ma jeszcze poprzedniego miesiąca do porównania.';

  @override
  String get storyRate => 'oszczędności';

  @override
  String storyRateLabel(String rate) {
    return 'Odłożyłeś $rate tego, co wpłynęło';
  }

  @override
  String get storyIncome => 'Zarobiłeś';

  @override
  String get storyExpense => 'Wydałeś';

  @override
  String get storySavings => 'Odłożyłeś';

  @override
  String get storyDeficit => 'Wydałeś za dużo';

  @override
  String get storyMapEntry => 'Jak ci poszło w zeszłym miesiącu';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Oszczędności';

  @override
  String get storySame => '= bez zmian';

  @override
  String storyTopBefore(String category) {
    return 'Największy wydatek w poprzednim miesiącu · $category';
  }

  @override
  String get storyGoalsBefore => 'Wpłaty na cele w poprzednim miesiącu';

  @override
  String storySummary(String month, String income, String expense) {
    return '$month: wpłynęło $income, wydano $expense.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Odłożyłeś $savings: $rate % tego, co wpłynęło.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Wydano o $deficit więcej, niż wpłynęło. Może warto się temu przyjrzeć.';
  }

  @override
  String get storyBalanced => 'Wydano tyle, ile wpłynęło.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Twój największy wydatek to $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Wpłaciłeś $amount na swoje cele.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Wpłynęło o $difference więcej niż w okresie $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Wpłynęło o $difference mniej niż w okresie $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Wpłynęło tyle samo co w okresie $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Odłożyłeś o $difference więcej niż w okresie $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Odłożyłeś o $difference mniej niż w okresie $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Odłożyłeś tyle samo co w okresie $month.';
  }

  @override
  String get settingsPersonalization => 'Personalizacja';

  @override
  String get settingsCategories => 'Kategorie';

  @override
  String get settingsBiometric => 'Twarz lub odcisk palca';

  @override
  String get settingsPassword => 'Hasło';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsSaveFailed =>
      'Nie udało się zapisać zmiany. Spróbuj ponownie';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get settingsThemeSystem => 'Jak w telefonie';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsAccent => 'Kolor akcentu';

  @override
  String get settingsPrivateMode => 'Otwieraj z ukrytymi kwotami';

  @override
  String get settingsPrivateModeHint => 'Widać „•••”, dopóki nie dotkniesz oka';

  @override
  String get settingsWeekStart => 'Tydzień zaczyna się w';

  @override
  String get settingsWeekMonday => 'Poniedziałek';

  @override
  String get settingsWeekSunday => 'Niedzielę';

  @override
  String get settingsWeekStartHint =>
      'Wybierz, od którego dnia zaczyna się twój tydzień. Używane w kalendarzach i podsumowaniach tygodniowych.';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageHint =>
      'Zmienia się od razu. Przy opcji „System” używamy języka telefonu.';

  @override
  String get settingsLanguageOnly =>
      'Na razie MoneyMap jest tylko po hiszpańsku.';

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
  String get profileFirstName => 'Imię';

  @override
  String get profileLastName => 'Nazwisko';

  @override
  String get profileDisplayName => 'Jak mamy się do ciebie zwracać?';

  @override
  String get profileEmail => 'E-mail';

  @override
  String get profileCountry => 'Kraj';

  @override
  String get profileCity => 'Miasto';

  @override
  String get profileOccupation => 'Zajęcie';

  @override
  String get profileRequired => 'To pole jest wymagane';

  @override
  String get profileSave => 'Zapisz';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationEmployee => 'Pracownik etatowy';

  @override
  String get occupationSelfEmployed => 'Samozatrudniony';

  @override
  String get occupationEntrepreneur => 'Przedsiębiorca';

  @override
  String get occupationUnemployed => 'Bez pracy';

  @override
  String get occupationRetired => 'Emeryt';

  @override
  String get occupationOther => 'Inne';

  @override
  String get categoriesNew => 'Nowa kategoria';

  @override
  String get categoriesEdit => 'Edytuj kategorię';

  @override
  String get categoriesExpenses => 'Wydatki';

  @override
  String get categoriesIncomes => 'Wpływy';

  @override
  String get categoriesExpense => 'Wydatek';

  @override
  String get categoriesIncome => 'Wpływ';

  @override
  String get categoriesName => 'Nazwa';

  @override
  String get categoriesIcon => 'Ikona';

  @override
  String get categoriesColor => 'Kolor';

  @override
  String get categoriesDelete => 'Usuń kategorię';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Jej transakcje nie przepadną: trafią do „Bez kategorii”.';

  @override
  String get categoriesErrorNameTaken => 'Masz już kategorię o tej nazwie';

  @override
  String get categoriesErrorTypeInUse =>
      'Ma już transakcje: nie może zmienić się z wydatku na wpływ ani odwrotnie';

  @override
  String get categoriesErrorInUse =>
      'Używa jej stały wydatek lub wpływ. Zmień tam kategorię i spróbuj ponownie';

  @override
  String get settingsDeleteAccount => 'Usuń konto';

  @override
  String get deleteAccountTitle => 'Usuń konto';

  @override
  String get deleteAccountLead =>
      'Twoje konto i wszystkie dane (konta, transakcje, cele i ustawienia) zostaną usunięte za 30 dni.';

  @override
  String get deleteAccountCancelHint =>
      'Jeśli zalogujesz się ponownie przed tą datą, usunięcie zostanie anulowane.';

  @override
  String get deleteAccountSessions =>
      'Zostaniesz wylogowany na wszystkich urządzeniach.';

  @override
  String get deleteAccountPasswordLabel => 'Potwierdź hasłem';

  @override
  String get deleteAccountConfirm => 'Usuń moje konto';

  @override
  String get deleteAccountOr => 'lub potwierdź przez';

  @override
  String get deleteAccountGoogleSemantics => 'Potwierdź przez Google';

  @override
  String get deleteAccountAppleSemantics => 'Potwierdź przez Apple';

  @override
  String get deleteAccountWrongPassword => 'Hasło się nie zgadza';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Twoje konto zostanie usunięte $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Jeśli zmienisz zdanie, zaloguj się przed tą datą, a usunięcie zostanie anulowane.';

  @override
  String get deleteAccountDoneOk => 'Rozumiem';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Horyzont';

  @override
  String forecastDays(int days) {
    return '$days d';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days dni';
  }

  @override
  String get forecastToday => 'Dziś';

  @override
  String forecastOnDate(String date) {
    return '$date będziesz mieć';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs dziś';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Prognozowane saldo: dziś $today, $d30 za 30 dni, $d60 za 60 i $d90 za 90';
  }

  @override
  String get forecastAssumptionsTitle => 'SKĄD TO SIĘ BIERZE';

  @override
  String get forecastEvery30 => 'CO 30 DNI';

  @override
  String get forecastRowBalance => 'Masz dziś';

  @override
  String get forecastRowBalanceSub => 'Saldo twoich kont';

  @override
  String get forecastRowIncome => 'Stałe wpływy';

  @override
  String get forecastRowIncomeSub => 'Te z terminem w ciągu 30 dni';

  @override
  String get forecastRowExpenses => 'Stałe płatności';

  @override
  String get forecastRowExpensesSub => 'Te z terminem w ciągu 30 dni';

  @override
  String get forecastRowGoals => 'Cele';

  @override
  String get forecastRowGoalsSub => 'To, co odkładasz co miesiąc';

  @override
  String get forecastRowVariable => 'Na co dzień';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Średnia z ostatnich $count miesiąca',
      many: 'Średnia z ostatnich $count miesięcy',
      few: 'Średnia z ostatnich $count miesięcy',
      one: 'Średnia z ostatniego miesiąca',
      zero: 'Bieżący miesiąc przeliczony na 30 dni',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Szacunek na podstawie twoich średnich · to nie jest rekomendacja';

  @override
  String forecastGoesNegative(String date) {
    return 'W tym tempie twoje saldo spadnie poniżej zera około $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Masz jeszcze krótką historię: szacunek będzie dokładniejszy z większą liczbą transakcji.';

  @override
  String get forecastNoAccounts =>
      'Dodaj konto, aby zobaczyć, jak będzie wyglądać twoje saldo.';

  @override
  String mapForecastTitle(String date) {
    return 'Za 30 dni · $date';
  }

  @override
  String get mapForecastToday => 'Masz dziś';

  @override
  String get mapForecastIncome => 'Wpłynie';

  @override
  String get mapForecastExpenses => 'Stałe płatności';

  @override
  String get mapForecastOpen => 'Otwórz Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Okres';

  @override
  String get whatIfPeriodMonth => 'Miesiąc';

  @override
  String get whatIfPeriodSemiMonthly => 'Pół miesiąca';

  @override
  String get whatIfPeriodWeekly => 'Tydzień';

  @override
  String get whatIfCurrency => 'Waluta';

  @override
  String get whatIfSource => 'Skąd to pochodzi?';

  @override
  String get whatIfAllAccounts => 'Wszystkie konta';

  @override
  String get whatIfTotal => 'Suma okresu';

  @override
  String whatIfRange(String start, String end) {
    return 'Od $start do $end';
  }

  @override
  String get whatIfGeneral => 'Jak ci idzie ogólnie';

  @override
  String whatIfToday(String amount) {
    return 'Dziś $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs rzeczywistość';
  }

  @override
  String get whatIfReset => 'Przywróć';

  @override
  String get whatIfExpensesTitle => 'Wydatki';

  @override
  String get whatIfIncomeTitle => 'Wpływy';

  @override
  String get whatIfOtherExpenses => 'Inne wydatki';

  @override
  String get whatIfOtherIncome => 'Inne wpływy';

  @override
  String get whatIfNoCategory => 'Bez kategorii';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dotrzesz za $count miesiąca',
      many: 'Dotrzesz za $count miesięcy',
      few: 'Dotrzesz za $count miesiące',
      one: 'Dotrzesz za 1 miesiąc',
      zero: 'Już jesteś u celu',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Nigdy';

  @override
  String get whatIfNothingSaved =>
      'Nic nie jest zapisywane: to szacunek, nie porada.';

  @override
  String whatIfAmountOf(String name) {
    return 'Kwota: $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Co się zmienia';

  @override
  String get whatIfKindIncome => 'Wpływ';

  @override
  String get whatIfKindExpense => 'Stały wydatek';

  @override
  String get whatIfKindGoal => 'Wpłata na cel';

  @override
  String get whatIfKindSavings => 'Oszczędności';

  @override
  String get whatIfIncomeUp => 'Rośnie';

  @override
  String get whatIfIncomeDown => 'Spada';

  @override
  String get whatIfExpenseAdd => 'Dodaję';

  @override
  String get whatIfExpenseRemove => 'Usuwam';

  @override
  String get whatIfAmountMonthly => 'Ile miesięcznie?';

  @override
  String get whatIfAmountGoal => 'Nowa wpłata miesięcznie';

  @override
  String get whatIfAmountSavings => 'Nowe oszczędności w okresie';

  @override
  String get whatIfGoalPick => 'Cel';

  @override
  String get whatIfNoGoals => 'Nie masz aktywnych celów w tej walucie';

  @override
  String whatIfChangeNumber(int number) {
    return 'Zmiana $number';
  }

  @override
  String get whatIfSecond => 'Druga zmiana';

  @override
  String get whatIfRemove => 'Usuń tę zmianę';

  @override
  String get whatIfSimulate => 'Symuluj';

  @override
  String get whatIfEmpty =>
      'Wybierz, co się zmienia, i dotknij Symuluj, aby zobaczyć Safe to Spend, saldo i cele przed i po. Nic nie jest zapisywane.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend zmienia się z $before na $after';
  }

  @override
  String get whatIfBefore => 'Przed';

  @override
  String get whatIfAfter => 'Po zmianach';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo za 30, 60 i 90 dni. Przed: $before. Po zmianach: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Twoje cele';

  @override
  String whatIfGoalSame(String month) {
    return '$month · bez zmian';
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
      other: 'Opóźnienie o $count miesiąca',
      many: 'Opóźnienie o $count miesięcy',
      few: 'Opóźnienie o $count miesiące',
      one: 'Opóźnienie o 1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Wcześniej o $count miesiąca',
      many: 'Wcześniej o $count miesięcy',
      few: 'Wcześniej o $count miesiące',
      one: 'Wcześniej o 1 miesiąc',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Po tych zmianach twoje saldo spadnie poniżej zera około $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Założenia: okres od $start do $end i oszczędności $before miesięcznie ($after po zmianach). To szacunek, nie porada.';
  }

  @override
  String get whatIfErrorGoal => 'Ten cel nie jest już dostępny: wybierz inny';

  @override
  String get menuTitle => 'Wszystkie ekrany';

  @override
  String get menuOpen => 'Wszystkie ekrany';

  @override
  String get menuSectionToday => 'Twoje pieniądze dziś';

  @override
  String get menuSectionMoney => 'Konta i transakcje';

  @override
  String get menuSectionPlans => 'Cele i scenariusze';

  @override
  String get menuSectionAccount => 'Twoje konto';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nowe konto';

  @override
  String get menuIncome => 'Stałe wpływy';

  @override
  String get menuFixedExpenses => 'Stałe wydatki';

  @override
  String get menuSoon => 'Wkrótce';

  @override
  String menuSoonSemantics(String name) {
    return '$name, wkrótce dostępne';
  }

  @override
  String get movementsSearch => 'Szukaj';

  @override
  String get movementsFilters => 'Filtry';

  @override
  String get movementsClear => 'Wyczyść';

  @override
  String get movementsDates => 'Data';

  @override
  String get movementsDatesAll => 'Wszystko';

  @override
  String get movementsThisMonth => 'Ten miesiąc';

  @override
  String get movementsLastMonth => 'Poprzedni miesiąc';

  @override
  String get movementsRange => 'Zakres';

  @override
  String get movementsCategory => 'Kategoria';

  @override
  String get movementsAccount => 'Konto';

  @override
  String get movementsAllCategories => 'Wszystkie';

  @override
  String get movementsShow => 'Pokaż transakcje';

  @override
  String get movementsThisWeek => 'Ten tydzień';

  @override
  String get movementsLastWeek => 'Poprzedni tydzień';

  @override
  String get movementsThisHalf => 'Ta połowa miesiąca';

  @override
  String get movementsLastHalf => 'Poprzednia połowa miesiąca';

  @override
  String get movementsThisPeriod => 'Ten okres';

  @override
  String get movementsLastPeriod => 'Poprzedni okres';

  @override
  String get budgetsTitle => 'Budżety';

  @override
  String get budgetsNew => 'Nowy budżet';

  @override
  String get budgetsNewTitle => 'Nowy budżet';

  @override
  String get budgetsEditTitle => 'Edytuj budżet';

  @override
  String get budgetsEmpty =>
      'Nie masz jeszcze budżetów. Ustaw miesięczny limit dla kategorii i zobacz, w jakim tempie wydajesz.';

  @override
  String get budgetsNotFound => 'Nie znaleźliśmy tego budżetu.';

  @override
  String get budgetsCategory => 'Kategoria';

  @override
  String get budgetsNoFreeCategory =>
      'Wszystkie twoje kategorie wydatków mają już budżet w tej walucie.';

  @override
  String get budgetsErrorCategory => 'Wybierz kategorię wydatków';

  @override
  String get budgetsLimit => 'Limit miesięczny';

  @override
  String get budgetsRepeats => 'Powtarza się co miesiąc';

  @override
  String get budgetsAlerts => 'Powiadomienie przy 80 % i 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Nie zmienia twojego Safe to Spend. To, czego nie wydasz, nie przechodzi na następny miesiąc.';

  @override
  String get budgetsCreate => 'Utwórz budżet';

  @override
  String get budgetsSave => 'Zapisz zmiany';

  @override
  String get budgetsDelete => 'Usuń budżet';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Usunąć budżet dla $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Twoje wydatki się nie zmienią; po prostu przestaniesz widzieć limit i tempo.';

  @override
  String get budgetsErrorPlanLimit =>
      'Twój plan nie pozwala na więcej budżetów';

  @override
  String get budgetsErrorExists => 'Ta kategoria ma już budżet w tej walucie';

  @override
  String get budgetsPaceOnTrack => 'W normie';

  @override
  String get budgetsPaceABitFast => 'Trochę za szybko';

  @override
  String get budgetsPaceTooFast => 'Za szybko';

  @override
  String get budgetsOverspent => 'Przekroczono';

  @override
  String get budgetsPaceTooEarly =>
      'Tempo pojawia się od czwartego dnia miesiąca.';

  @override
  String get budgetsProjection => 'Koniec miesiąca ≈';

  @override
  String get budgetsProjectionLead => 'W tym tempie zakończysz miesiąc na';

  @override
  String get budgetsLeft => 'Zostaje ci';

  @override
  String get budgetsOverBy => 'Przekroczono o';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Miesiąc: dzień $day z $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Miesiąc w $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Każdy budżet zaczyna się od zera na początku miesiąca.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return 'Wykorzystano $used %; miesiąc jest w $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Twoje wydatki i ich prognoza na koniec miesiąca obok idealnego tempa do limitu';

  @override
  String get budgetsChartSpent => 'Twoje wydatki';

  @override
  String get budgetsChartIdeal => 'Idealne tempo';

  @override
  String get placeholderBudgetsTitle => 'Budżety';

  @override
  String goalsForecast(String name, String month) {
    return 'W obecnym tempie osiągniesz $name: $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Opóźniony: w obecnym tempie osiągniesz go: $month.';
  }

  @override
  String get goalsForecastNone =>
      'Wpłać coś, abyśmy mogli oszacować, kiedy go osiągniesz.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'co tydzień',
      'semi_monthly': 'co pół miesiąca',
      'other': 'co miesiąc',
    });
    return 'Aby zdążyć na swoją datę, wpłacaj $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'W tym tempie data jest zbyt odległa. Wpłacaj więcej, aby ją oszacować.';

  @override
  String get goalsReached => 'Udało się!';

  @override
  String get goalsEstimated => 'Szacowana';

  @override
  String get goalsLeft => 'Brakuje';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miesiąca',
      many: '$count miesięcy',
      few: '$count miesiące',
      one: '1 miesiąc',
      zero: 'Ten miesiąc',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Przelej';

  @override
  String get transferFrom => 'Z';

  @override
  String get transferTo => 'Na';

  @override
  String transferNoDestination(String currency) {
    return 'Nie masz innego konta w $currency';
  }

  @override
  String get transferNote =>
      'Tylko między kontami w tej samej walucie. Nie zmienia twojego Safe to Spend.';

  @override
  String get transferSave => 'Przelej';

  @override
  String get transferSaved => 'Przelew zapisany';

  @override
  String get transferErrorCurrency => 'Oba konta muszą być w tej samej walucie';

  @override
  String get transferErrorAccount =>
      'Jedno z kont już nie istnieje. Wybierz inne.';

  @override
  String get recurringIncomeTitle => 'Stałe wpływy';

  @override
  String get recurringExpenseTitle => 'Stałe wydatki';

  @override
  String get recurringNewIncome => 'Nowy stały wpływ';

  @override
  String get recurringNewExpense => 'Nowy stały wydatek';

  @override
  String get recurringEditTitle => 'Edytuj';

  @override
  String get recurringIncomeEmpty =>
      'Nie masz jeszcze stałych wpływów. Dodaj pensję, aby Safe to Spend wiedział, kiedy wpływa.';

  @override
  String get recurringExpenseEmpty =>
      'Nie masz jeszcze stałych wydatków. Dodaj czynsz, rachunki lub subskrypcje.';

  @override
  String get recurringWeekly => 'Co tydzień';

  @override
  String get recurringBiweekly => 'Co dwa tygodnie';

  @override
  String get recurringMonthly => 'Co miesiąc';

  @override
  String get recurringYearly => 'Co rok';

  @override
  String recurringNextDue(String date) {
    return 'Następna: $date';
  }

  @override
  String get recurringMarkPaid => 'Oznacz jako zapłacone';

  @override
  String get recurringMarkReceived => 'Oznacz jako otrzymane';

  @override
  String get recurringPayBody =>
      'Zostanie zapisane dziś, z tą kwotą, na wybranym koncie i przejdzie do następnego terminu.';

  @override
  String get recurringPayConfirm => 'Zapisz';

  @override
  String get recurringPaid => 'Zapisano';

  @override
  String get recurringSkip => 'Już zapłaciłem gdzie indziej';

  @override
  String get recurringSkipIncome => 'Już otrzymałem gdzie indziej';

  @override
  String get recurringSkipped => 'Przeniesiono na następny termin';

  @override
  String get recurringDescription => 'Co to jest?';

  @override
  String get recurringIncomeHint => 'Pensja';

  @override
  String get recurringExpenseHint => 'Czynsz';

  @override
  String get recurringAccount => 'Konto';

  @override
  String get recurringAmount => 'Kwota';

  @override
  String get recurringFrequency => 'Powtarza się';

  @override
  String get recurringStart => 'Pierwszy termin';

  @override
  String get recurringErrorDescription => 'Wpisz, co to jest';

  @override
  String get recurringErrorCategory => 'Wybierz kategorię';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend odejmuje to, dopóki jest do zapłaty w tym okresie. Waluta jest taka jak konta.';

  @override
  String get recurringCreate => 'Zapisz';

  @override
  String get recurringDelete => 'Wyłącz';

  @override
  String recurringDeleteTitle(String name) {
    return 'Wyłączyć $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Przestanie mieć terminy. Transakcje, które już zapisało, zostają.';

  @override
  String get recurringErrorPlanLimit =>
      'Twój plan nie pozwala na więcej płatności cyklicznych';

  @override
  String get recurringNotFound => 'Nie znaleźliśmy tej płatności cyklicznej.';

  @override
  String get moneySettingsTitle => 'Waluta i oszczędności';

  @override
  String get moneySettingsMain => 'Waluta główna';

  @override
  String get moneySettingsMainHint =>
      'Map i raporty pokazują ją jako pierwszą. Wybierasz ją spośród Moich walut.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Ustawić $code jako walutę główną?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Twoje kwoty się nie zmienią: zmienia się tylko waluta, którą widzisz jako pierwszą.';

  @override
  String get moneySettingsChange => 'Zmień';

  @override
  String get moneySettingsMine => 'Moje waluty';

  @override
  String get moneySettingsAdd => 'Dodaj walutę';

  @override
  String moneySettingsRemove(String code) {
    return 'Usuń $code';
  }

  @override
  String get moneySettingsLockedMain => 'To twoja waluta główna';

  @override
  String get moneySettingsLockedAccounts => 'Ma aktywne konta';

  @override
  String get moneySettingsSavings => 'Planowane oszczędności';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'To, co odkładasz w każdym okresie, w $code. Safe to Spend to odejmuje; 0, jeśli nic nie odkładasz.';
  }

  @override
  String get moneySettingsSaved => 'Zapisano';

  @override
  String get moneySettingsErrorInUse =>
      'Nie można usunąć: to waluta główna lub ma aktywne konta';

  @override
  String get noticesSettingsTitle => 'Powiadomienia';

  @override
  String get noticeMoneyStory => 'Miesięczna Money Story';

  @override
  String get noticeRecurring => 'Nadchodzące płatności';

  @override
  String get noticeGoalMilestone => 'Etapy celów';

  @override
  String get noticeGoalAchieved => 'Cel osiągnięty';

  @override
  String get noticeBudgetThreshold => 'Budżet w 80 %';

  @override
  String get noticeBudgetExceeded => 'Budżet przekroczony';

  @override
  String get noticeSecurity => 'Bezpieczeństwo konta';

  @override
  String get noticeAlwaysOn => 'Zawsze włączone';

  @override
  String get noticeSaveError =>
      'Nie udało się zapisać zmiany. Spróbuj ponownie.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanego',
      many: '$count nieprzeczytanych',
      few: '$count nieprzeczytane',
      one: '1 nieprzeczytane',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Wszystko przeczytane';

  @override
  String get inboxMarkRead => 'Oznacz wszystko jako przeczytane';

  @override
  String get inboxMarkError =>
      'Nie udało się oznaczyć jako przeczytane. Spróbuj ponownie.';

  @override
  String get inboxSettings => 'Ustawienia powiadomień';

  @override
  String get inboxEmpty =>
      'Nie masz jeszcze powiadomień. Tutaj zobaczysz swoje cele, budżety i nadchodzące płatności.';

  @override
  String get inboxMore => 'Pokaż wcześniejsze powiadomienia';

  @override
  String get inboxUnreadLabel => 'Nieprzeczytane';

  @override
  String get inboxToday => 'Dziś';

  @override
  String get inboxYesterday => 'Wczoraj';

  @override
  String get voiceTitle => 'Wprowadzanie głosowe';

  @override
  String get voiceDictate => 'Dyktuj';

  @override
  String get voiceStop => 'Zatrzymaj';

  @override
  String get voiceHint =>
      'Dotknij mikrofonu i powiedz wydatek lub wpływ, na przykład: „Lunch 35 kartą Visa”.';

  @override
  String get voiceListening =>
      'Słucham… dotknij, aby zatrzymać (do 60 sekund).';

  @override
  String get voiceProcessing => 'Rozumiem, co mówisz…';

  @override
  String get voiceCancel => 'Anuluj';

  @override
  String get voiceWriteLabel => 'Albo wpisz';

  @override
  String get voiceWriteHint => 'Taksówka 20 gotówką';

  @override
  String get voiceSend => 'Wyślij';

  @override
  String get voicePrivacy =>
      'Nagranie nie jest zapisywane · twoje salda nie trafiają do AI';

  @override
  String get voiceConfirmTitle => 'Sprawdź i potwierdź';

  @override
  String get voiceCategory => 'Kategoria';

  @override
  String get voiceAccount => 'Konto';

  @override
  String get voiceDate => 'Data';

  @override
  String get voiceToday => 'Dziś';

  @override
  String get voiceMissing => 'Brakuje';

  @override
  String get voiceMissingAmount => 'Brakuje kwoty';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Nie masz konta w $currency. Utworzyć je czy zapisać na innym koncie?';
  }

  @override
  String get voiceCreateAccount => 'Utwórz konto';

  @override
  String get voiceOtherAccount => 'Zapisz na innym koncie';

  @override
  String get voiceCorrect => 'Popraw';

  @override
  String get voiceConfirm => 'Potwierdź';

  @override
  String get voiceErrorMic =>
      'Aby dyktować, zezwól na mikrofon w ustawieniach telefonu.';

  @override
  String get voiceErrorFailed =>
      'Nie udało się zrozumieć. Spróbuj ponownie albo wpisz.';

  @override
  String get voiceErrorPlanLimit =>
      'W tym miesiącu wykorzystałeś już dyktowania ze swojego planu.';

  @override
  String get voiceErrorAudio =>
      'Nie udało się wysłać nagrania. Nagraj ponownie, do 60 sekund.';

  @override
  String get voiceErrorQueue =>
      'Wprowadzanie głosowe jest teraz niedostępne. Spróbuj za chwilę.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return 'Wykorzystano $used z $limit dyktowań w tym miesiącu';
  }

  @override
  String voiceListHint(int count) {
    return 'Twoje zdanie zawierało $count transakcje. Dotknij jednej, aby ją poprawić.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Potwierdź $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transakcji zapisanej',
      many: '$count transakcji zapisanych',
      few: '$count transakcje zapisane',
      one: 'Transakcja zapisana',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plan';

  @override
  String get plansTitle => 'Plany';

  @override
  String get plansClose => 'Zamknij';

  @override
  String get plansBilling => 'Płatność';

  @override
  String get plansMonthly => 'Miesięcznie';

  @override
  String get plansYearly => 'Rocznie';

  @override
  String get plansFree => 'Darmowy';

  @override
  String get plansPerMonth => 'miesięcznie';

  @override
  String get plansPerYear => 'rocznie';

  @override
  String plansSaving(String pct) {
    return 'Oszczędzasz $pct %';
  }

  @override
  String get plansUnlimited => 'Bez limitu';

  @override
  String get plansCash => 'Gotówka';

  @override
  String get plansIncluded => 'W cenie';

  @override
  String get plansNotIncluded => 'Poza planem';

  @override
  String get plansCurrent => 'Twój plan';

  @override
  String plansYourPlan(String name) {
    return 'Twój plan: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used z $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Osiągnąłeś limit planu w: $features';
  }

  @override
  String get plansFeature => 'Co obejmuje';

  @override
  String plansChoose(String name) {
    return 'Wybierz $name';
  }

  @override
  String get plansSoon =>
      'Wkrótce zapłacisz za plan w aplikacji. Na razie wszyscy korzystają z planu Darmowego.';

  @override
  String get plansKeepFree => 'Zostań przy Darmowym';

  @override
  String get plansStatusTrial => 'Okres próbny';

  @override
  String get plansStatusGrace => 'Sprawdź płatność';

  @override
  String get plansStatusOnHold =>
      'Płatność oczekuje: masz limity planu Darmowego';

  @override
  String categoriesMore(int count) {
    return 'Więcej ($count)';
  }

  @override
  String get categoriesFewer => 'Mniej';

  @override
  String get statusNotFoundCode => 'Błąd 404';

  @override
  String get statusNotFoundTitle => 'Ten ekran nie istnieje';

  @override
  String get statusNotFoundBody =>
      'Link może być błędny albo ekran został przeniesiony.';

  @override
  String get statusNotFoundHome => 'Przejdź do Map';

  @override
  String get planLimitTitle => 'Osiągnąłeś limit swojego planu';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used z $limit. Zmień plan, aby mieć więcej.';
  }

  @override
  String get planLimitSeePlans => 'Zobacz plany';

  @override
  String planLimitLeft(int left, int limit) {
    return 'W tym miesiącu zostało ci $left z $limit';
  }

  @override
  String plansChanged(String name) {
    return 'Gotowe: masz teraz plan $name';
  }

  @override
  String get plansNoCharge =>
      'Na razie bez opłat: zmiana działa od razu i możesz wrócić, kiedy chcesz.';

  @override
  String plansChooseFree(String name) {
    return 'Wróć do $name';
  }

  @override
  String get plansChangeError =>
      'Nie udało się zmienić planu. Spróbuj ponownie.';

  @override
  String get plansDowngradeNote =>
      'Przejście na mniejszy plan niczego nie usuwa: to, co masz, zostaje, ale nie utworzysz nic nowego, dopóki nie zmieścisz się w limicie.';

  @override
  String get recurringCurrency => 'Waluta';

  @override
  String get recurringPayWith => 'Którym kontem płacisz?';

  @override
  String get recurringPayPickAccount => 'Wybierz konto, którym płacisz';

  @override
  String get errorAccountInsufficient => 'Na koncie jest za mało środków';

  @override
  String get goalsErrorNameTaken => 'Masz już cel o tej nazwie';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieprzeczytanego powiadomienia',
      many: '$count nieprzeczytanych powiadomień',
      few: '$count nieprzeczytane powiadomienia',
      one: '1 nieprzeczytane powiadomienie',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Termin: $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Masz dziś $count płatności',
      many: 'Masz dziś $count płatności',
      few: 'Masz dziś $count płatności',
      one: 'Masz dziś jedną płatność',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Zapłać teraz i wybierz konto: gotówka lub karta.';

  @override
  String get mapDuePay => 'Zapłać';

  @override
  String get mapForecastVariable =>
      'Odejmuje też twoje codzienne wydatki, miesięcznie:';

  @override
  String get voiceNotInPlanTitle =>
      'Wprowadzanie głosowe jest w płatnych planach';

  @override
  String get voiceNotInPlanBody =>
      'Z Premium dyktujesz wydatki i wpływy, a MoneyMap zapisuje je za ciebie.';

  @override
  String get categoriesErrorEmoji =>
      'Nazwa kategorii nie ma emoji: ikona już ją oznacza';

  @override
  String recurringOverdue(String date) {
    return 'Termin minął $date';
  }

  @override
  String get recurringDueToday => 'Termin dziś';

  @override
  String recurringDueOn(String date) {
    return 'Termin: $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Płatne po tej z $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Masz już taką samą: ta sama nazwa, kwota i częstotliwość';

  @override
  String get onboardingCardBalanceRequired =>
      'Wpisz saldo karty, nawet jeśli wynosi 0';

  @override
  String mapThisMonth(String month) {
    return '$month · ten miesiąc';
  }

  @override
  String get mapPastMonthNote =>
      'Co wpłynęło, wyszło i co odłożyłeś w tamtym miesiącu. Safe to Spend i Do zapłaty dotyczą tylko bieżącego miesiąca.';

  @override
  String get mapPastMonthBalance => 'Saldo na koniec';

  @override
  String mapPastMonthMovements(String month) {
    return 'Zobacz transakcje: $month';
  }

  @override
  String get mapBackToNow => 'Wróć do tego miesiąca';

  @override
  String get receiptTitle => 'Paragon';

  @override
  String get receiptAttach => 'Dodaj zdjęcie paragonu';

  @override
  String get receiptCamera => 'Zrób zdjęcie';

  @override
  String get receiptGallery => 'Wybierz z galerii';

  @override
  String get receiptReplace => 'Zmień zdjęcie';

  @override
  String get receiptRemove => 'Usuń';

  @override
  String get receiptAttached => 'Paragon zapisany';

  @override
  String get receiptRemoved => 'Paragon usunięty';

  @override
  String get receiptLoadError =>
      'Nie udało się wczytać zdjęcia. Dotknij, aby spróbować ponownie.';

  @override
  String get receiptErrorInvalid =>
      'Zdjęcie musi być w formacie JPEG, PNG lub WebP, do 5 MB';

  @override
  String get receiptSemantics =>
      'Zdjęcie paragonu. Dotknij, aby zobaczyć je w pełnym rozmiarze.';

  @override
  String get quickAddNeedBoth => 'Wpisz kwotę i wybierz kategorię, aby zapisać';

  @override
  String get quickAddNeedAmount => 'Wpisz kwotę, aby zapisać';

  @override
  String get quickAddNeedCategory => 'Wybierz kategorię, aby zapisać';

  @override
  String get receiptAttachOptional => 'Dodaj paragon';

  @override
  String get receiptOptional => 'Opcjonalnie';

  @override
  String get receiptAttachedLabel => 'Paragon dodany';

  @override
  String get receiptReminderTitle => 'Zapisać bez paragonu?';

  @override
  String get receiptReminderBody =>
      'Zalecamy dodanie zdjęcia paragonu lub faktury: tak masz potwierdzenie każdego wydatku. Możesz dodać je teraz albo później, z poziomu wydatku.';

  @override
  String get receiptReminderSkip => 'Zapisz bez paragonu';

  @override
  String get receiptReminderAttach => 'Dodaj paragon';

  @override
  String get receiptReminderDontShow => 'Nie pokazuj ponownie';

  @override
  String get agendaErrorNotFound =>
      'Nie znaleziono wydarzenia lub zostało ono usunięte.';

  @override
  String get agendaErrorValidation => 'Dane wydarzenia są nieprawidłowe.';

  @override
  String get agendaLoadError => 'Nie udało się załadować aktywności.';

  @override
  String get agendaFormLoadError => 'Nie udało się załadować wydarzenia.';

  @override
  String get agendaEventNotFound => 'Nie znaleziono wydarzenia';

  @override
  String get agendaDetailTitle => 'Szczegóły aktywności';

  @override
  String get agendaNewTitle => 'Nowa aktywność';

  @override
  String get agendaEditTitle => 'Edytuj aktywność';

  @override
  String get agendaSettingsTitle => 'Ustawienia agendy';

  @override
  String get agendaSync => 'Synchronizacja';

  @override
  String get agendaSettingsTooltip => 'Ustawienia';

  @override
  String get agendaFilters => 'Filtry';

  @override
  String get agendaCreate => 'Utwórz aktywność';

  @override
  String get agendaSaveChanges => 'Zapisz zmiany';

  @override
  String get agendaSaving => 'Zapisywanie...';

  @override
  String get agendaDelete => 'Usuń';

  @override
  String get agendaEdit => 'Edytuj';

  @override
  String get agendaCancel => 'Anuluj';

  @override
  String get agendaSeeAll => 'Zobacz wszystkie';

  @override
  String get agendaApplyFilters => 'Zastosuj filtry';

  @override
  String get agendaClearFilters => 'Wyczyść';

  @override
  String get agendaViewList => 'Lista';

  @override
  String get agendaViewCalendar => 'Kalendarz';

  @override
  String get agendaViewDay => 'Dzień';

  @override
  String get agendaFilterAll => 'Wszystkie';

  @override
  String get agendaFilterActivities => 'Aktywności';

  @override
  String get agendaFilterPayments => 'Płatności';

  @override
  String get agendaBackToCalendar => 'Wróć do kalendarza';

  @override
  String get agendaEmptyTitle => 'Brak zaplanowanych wydarzeń';

  @override
  String get agendaEmptyBody =>
      'Dotknij \"+\", aby utworzyć nową aktywność lub przypomnienie.';

  @override
  String get agendaPaymentsSection => 'Zaplanowane stałe płatności';

  @override
  String get agendaToday => 'Dziś';

  @override
  String get agendaTomorrow => 'Jutro';

  @override
  String agendaNextDue(String date) {
    return 'Następny termin: $date';
  }

  @override
  String get agendaPayment => 'Płatność';

  @override
  String get agendaUpcomingEvents => 'Nadchodzące wydarzenia';

  @override
  String get agendaNoUpcomingEvents => 'Brak nadchodzących wydarzeń.';

  @override
  String get agendaFieldDate => 'Data';

  @override
  String get agendaFieldSchedule => 'Godzina';

  @override
  String get agendaFieldRecurrence => 'Powtórzenie';

  @override
  String get agendaFieldDescription => 'Opis';

  @override
  String get agendaFieldFrom => 'Od';

  @override
  String get agendaFieldUntil => 'Do';

  @override
  String get agendaTitleLabel => 'Tytuł *';

  @override
  String get agendaTitleHint => 'Np. trening, spotkanie z klientem';

  @override
  String get agendaTitleRequired => 'Tytuł jest wymagany';

  @override
  String get agendaTitleMaxLength => 'Maksymalnie 120 znaków';

  @override
  String get agendaDescriptionLabel => 'Opis (opcjonalny)';

  @override
  String get agendaDescriptionHint => 'Dodaj notatki lub szczegóły...';

  @override
  String get agendaActivityTypeLabel => 'Typ aktywności';

  @override
  String get agendaRepeatLabel => 'Powtórz (opcjonalny)';

  @override
  String get agendaSchedulePayment => 'Zaplanuj płatność';

  @override
  String get agendaRecurrenceNone => 'Nie powtarza się';

  @override
  String get agendaRecurrenceWeekly => 'Co tydzień';

  @override
  String get agendaRecurrenceMonthly => 'Co miesiąc';

  @override
  String get agendaRecurrenceYearly => 'Co rocznie';

  @override
  String get agendaReminderNone => 'Bez przypomnienia';

  @override
  String get agendaReminderAtEvent => 'W momencie wydarzenia';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minut wcześniej';
  }

  @override
  String get agendaReminderHour => '1 godzinę wcześniej';

  @override
  String agendaReminderHours(int hours) {
    return '$hours godzin wcześniej';
  }

  @override
  String get agendaReminderDay => '1 dzień wcześniej';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Nauka';

  @override
  String get agendaWork => 'Praca';

  @override
  String get agendaMeeting => 'Spotkanie';

  @override
  String get agendaAppointment => 'Randka';

  @override
  String get agendaPersonal => 'Osobiste';

  @override
  String get agendaOther => 'Inne';

  @override
  String get agendaDeleteTitle => 'Usunąć tę aktywność?';

  @override
  String agendaDeleteBody(String title) {
    return 'Tej akcji nie można cofnąć. Wszystkie przyszłe wystąpienia \"$title\" zostaną usunięte.';
  }

  @override
  String get agendaExternalCalendar => 'Kalendarz zewnętrzny';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Wkrótce';

  @override
  String get agendaRemindersSection => 'Przypomnienia';

  @override
  String get agendaRemindersTitle => 'Przypomnienia o aktywnościach';

  @override
  String get agendaRemindersLead =>
      'Otrzymuj powiadomienia przed rozpoczęciem aktywności';

  @override
  String get agendaLeadTime => 'Czas wyprzedzenia';

  @override
  String get agendaDefaultView => 'Widok domyślny';

  @override
  String get agendaViewListDay => 'Lista grupowana po dniach';

  @override
  String get agendaViewCalendarMonth => 'Kalendarz miesięczny';

  @override
  String get agendaSyncConnect => 'Połącz swój kalendarz';

  @override
  String get agendaSyncBody =>
      'Synchronizuj swoje wydarzenia zewnętrznymi kalendarzami, aby zobaczyć aktywności i finanse w jednym miejscu.';

  @override
  String get agendaSyncPhase2 => 'Integracja w rozwoju (faza 2)';

  @override
  String get agendaActivity => 'Aktywność';

  @override
  String get agendaReminder => 'Przypomnienie';

  @override
  String get agendaCalendars => 'Kalendarze';

  @override
  String get agendaMyCalendar => 'Mój kalendarz';

  @override
  String get agendaErrorNetwork => 'Sprawdź połączenie i spróbuj ponownie';
}
