// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Terug';

  @override
  String get commonComingSoon => 'Binnenkort beschikbaar';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Verborgen bedrag';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Geen verbinding';

  @override
  String get errorUnknown => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get sessionExpired => 'Je sessie is verlopen. Log opnieuw in';

  @override
  String get registerTitle => 'Account aanmaken';

  @override
  String get registerEmailTitle => 'Je e-mailadres';

  @override
  String get registerEmailSubtitle =>
      'We sturen je een link om het te bevestigen';

  @override
  String get registerEmailInvalid =>
      'Controleer je e-mailadres, er ontbreekt iets';

  @override
  String get registerEmailTaken => 'Dit e-mailadres heeft al een account';

  @override
  String get registerEmailTakenTitle => 'Je hebt al een account';

  @override
  String get registerEmailTakenBody => 'Log in met je wachtwoord';

  @override
  String get registerForgotPassword => 'Wachtwoord vergeten?';

  @override
  String get registerSendLink => 'Link versturen';

  @override
  String get verifyEmailTitle => 'Check je e-mail';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'De link verloopt over $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Tik op de link die we je hebben gestuurd';

  @override
  String get verifyEmailContinue => 'Bevestigd · Doorgaan';

  @override
  String get verifyEmailResend => 'Link opnieuw versturen';

  @override
  String verifyEmailResendIn(String time) {
    return 'Opnieuw versturen over $time';
  }

  @override
  String get verifyEmailResent => 'Link opnieuw verstuurd';

  @override
  String get verifyEmailChange => 'E-mailadres wijzigen';

  @override
  String get verifyEmailNotSeenTitle => 'Nog niet bevestigd';

  @override
  String get verifyEmailNotSeenBody => 'Open de link vanuit je e-mail';

  @override
  String get verifyEmailExpiredTitle => 'De link is verlopen';

  @override
  String get verifyEmailExpiredBody =>
      'Hij is 5 minuten geldig. Vraag een nieuwe aan.';

  @override
  String get verifyEmailSendNew => 'Nieuwe link versturen';

  @override
  String get verifyEmailVerifiedTitle => 'E-mailadres bevestigd';

  @override
  String get verifyEmailVerifiedBody => 'Je kunt nu je account aanmaken';

  @override
  String get verifyEmailVerifiedContinue => 'Doorgaan';

  @override
  String get verifyEmailRestart => 'Bevestig je e-mailadres opnieuw';

  @override
  String get detailsTitle => 'Je gegevens';

  @override
  String get resetEmailTitle => 'Wachtwoord vergeten?';

  @override
  String get resetEmailSubtitle =>
      'Vul je e-mailadres in en we sturen je een code van 6 cijfers om een nieuw wachtwoord te maken';

  @override
  String get resetBackToLogin => 'Terug naar inloggen';

  @override
  String resetExpiresIn(int minutes) {
    return 'Als je e-mailadres een account heeft, sturen we je een code van 6 cijfers. Die verloopt over $minutes min';
  }

  @override
  String get resetSendCode => 'Code versturen';

  @override
  String get resetCodeLabel => 'Code van 6 cijfers';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'De code klopt niet of is verlopen. Vraag een nieuwe aan';

  @override
  String get resetVerifyCode => 'Code controleren';

  @override
  String get resetResendCode => 'Code opnieuw versturen';

  @override
  String get resetCodeResent => 'Code opnieuw verstuurd';

  @override
  String get resetDemoCode => 'Demomodus: de code is 123456';

  @override
  String get resetNewTitle => 'Maak je nieuwe wachtwoord';

  @override
  String get resetNewSubtitle =>
      'Als je het opslaat, word je op je andere apparaten uitgelogd';

  @override
  String get resetNewPasswordLabel => 'Nieuw wachtwoord';

  @override
  String get resetSave => 'Wachtwoord opslaan';

  @override
  String get resetDoneTitle => 'Wachtwoord bijgewerkt';

  @override
  String get resetDoneBody => 'Je kunt nu inloggen met je nieuwe wachtwoord';

  @override
  String get resetSignIn => 'Inloggen';

  @override
  String detailsEmailVerified(String email) {
    return '$email bevestigd';
  }

  @override
  String get registerFirstNameLabel => 'Voornaam';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Achternaam';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-mailadres';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Wachtwoord';

  @override
  String get registerPasswordConfirmLabel => 'Wachtwoord bevestigen';

  @override
  String get registerPasswordsMatch => 'De wachtwoorden komen overeen';

  @override
  String get registerPasswordsDontMatch => 'De wachtwoorden komen niet overeen';

  @override
  String get passwordShow => 'Wachtwoord tonen';

  @override
  String get passwordHide => 'Wachtwoord verbergen';

  @override
  String get registerPasswordStrengthWeak => 'Zwak wachtwoord';

  @override
  String get registerPasswordStrengthFair => 'Redelijk wachtwoord';

  @override
  String get registerPasswordStrengthGood => 'Sterk wachtwoord';

  @override
  String get registerPasswordStrengthStrong => 'Zeer sterk wachtwoord';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level van $total';
  }

  @override
  String get registerTermsPrefix => 'Ik ga akkoord met de ';

  @override
  String get registerTermsLink => 'Voorwaarden';

  @override
  String get registerTermsMiddle => ' en het ';

  @override
  String get registerPrivacyLink => 'Privacybeleid';

  @override
  String get registerSubmit => 'Account aanmaken';

  @override
  String get registerHaveAccount => 'Heb je al een account? ';

  @override
  String get registerSignIn => 'Inloggen';

  @override
  String get registerErrorRequired => 'Dit veld is verplicht';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Gebruik minstens $min tekens';
  }

  @override
  String get registerErrorTermsOutdated =>
      'De voorwaarden zijn gewijzigd. Werk de app bij om ze te accepteren';

  @override
  String get registerErrorVerificationExpired =>
      'Je bevestiging is verlopen. Vraag een nieuwe link aan';

  @override
  String get registerErrorEmailNotVerified =>
      'We zien je e-mailadres nog niet als bevestigd';

  @override
  String get placeholderQuickAddTitle => 'Vastleggen';

  @override
  String get placeholderSettingsTitle => 'Instellingen';

  @override
  String get placeholderNoticesTitle => 'Meldingen';

  @override
  String get placeholderAccountsTitle => 'Rekeningen';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Transacties';

  @override
  String get navGoals => 'Doelen';

  @override
  String get navScenarios => 'Scenario\'s';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Transactie vastleggen';

  @override
  String get navMain => 'Start';

  @override
  String get mapProfile => 'Profiel en instellingen';

  @override
  String get mapNotices => 'Meldingen';

  @override
  String get mapShowAmounts => 'Bedragen tonen';

  @override
  String get mapHideAmounts => 'Bedragen verbergen';

  @override
  String get mapCurrencies => 'Valuta';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'totaal';

  @override
  String get mapIncome => 'Inkomsten';

  @override
  String get mapExpenses => 'Uitgaven';

  @override
  String get mapPayables => 'Te betalen';

  @override
  String get mapOpenBreakdown => 'Bekijk waar Safe to Spend vandaan komt';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Op koers · nog $days dagen',
      one: 'Op koers · nog 1 dag',
      zero: 'Op koers · laatste dag',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Nog $days dagen',
      one: 'Nog 1 dag',
      zero: 'Laatste dag van de periode',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Hoofdvaluta';

  @override
  String get mapEstimate => 'Schatting op basis van je gegevens';

  @override
  String get mapNegative =>
      'Je verplichtingen in deze periode zijn hoger dan je beschikbare saldo';

  @override
  String get mapError => 'We konden je Safe to Spend niet berekenen';

  @override
  String get mapRetry => 'Opnieuw proberen';

  @override
  String get mapEmptyTitle => 'Je kaart is leeg';

  @override
  String get mapEmptyBody =>
      'Voeg je inkomen toe om te zien hoeveel je kunt uitgeven';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Terug';

  @override
  String get safeToSpendBalance => 'Huidig saldo';

  @override
  String get safeToSpendRecurring => 'Vaste betalingen';

  @override
  String get safeToSpendPlannedSavings => 'Gepland sparen';

  @override
  String get safeToSpendGoals => 'Inleg in doelen';

  @override
  String get safeToSpendFree => 'Vrij';

  @override
  String get safeToSpendEditSavings => 'Gepland sparen bewerken';

  @override
  String get safeToSpendDefineSavings => 'Instellen';

  @override
  String get safeToSpendChart =>
      'Huidig saldo min openstaande vaste betalingen, gepland sparen en inleg in doelen: wat er vrij overblijft';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Periode van $start tot $end';
  }

  @override
  String get mapCash => 'Contant';

  @override
  String get mapCard => 'Kaart';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count meer',
      one: '+1 meer',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Alle rekeningen bekijken';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Kaart •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Maak je kaart compleet';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done van $total';
  }

  @override
  String get mapSetupIncome => 'Voeg je inkomen toe';

  @override
  String get mapSetupFixedExpenses => 'Voeg vaste uitgaven toe';

  @override
  String get mapSetupFirstExpense => 'Leg je eerste uitgave vast';

  @override
  String get mapSetupDone => 'Klaar';

  @override
  String get mapBudgetsTitle => 'Budgetten';

  @override
  String get mapBudgetsEmpty =>
      'Stel een maandlimiet in voor een categorie en zie hoe snel je uitgeeft.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % gebruikt';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Behoeften';

  @override
  String get mapFlowLifestyle => 'Levensstijl';

  @override
  String get mapFlowGoals => 'Doelen';

  @override
  String get mapFlowAvailable => 'Beschikbaar';

  @override
  String get mapAllCurrencies => 'Alle';

  @override
  String get mapAllNote => 'Elke valuta apart, zonder ze op te tellen';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · hoofd';
  }

  @override
  String get mapNoAccounts =>
      'Voeg een rekening toe om te zien hoeveel je kunt uitgeven';

  @override
  String get loginLogoLabel => 'MoneyMap-logo';

  @override
  String get loginEmailLabel => 'E-mailadres';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Wachtwoord';

  @override
  String get loginSubmit => 'Inloggen';

  @override
  String get loginOrContinueWith => 'of ga verder met';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Doorgaan met Google';

  @override
  String get loginAppleSemantics => 'Doorgaan met Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Google kon niet worden geopend op deze telefoon';

  @override
  String get loginErrorGoogle =>
      'Google heeft je account niet bevestigd. Probeer het opnieuw';

  @override
  String get loginErrorAppleUnavailable =>
      'Apple kon niet worden geopend op deze telefoon';

  @override
  String get loginErrorApple =>
      'Apple heeft je account niet bevestigd. Probeer het opnieuw';

  @override
  String get profileTitle => 'Maak je profiel compleet';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Er is te veel tijd verstreken. Log opnieuw in met $provider';
  }

  @override
  String get profileErrorEmailRequired =>
      'Vul je e-mailadres in om het account aan te maken';

  @override
  String get loginNewHere => 'Nieuw hier? ';

  @override
  String get loginCreateAccount => 'Account aanmaken';

  @override
  String get loginErrorInvalidCredentials =>
      'E-mailadres of wachtwoord onjuist';

  @override
  String get loginErrorRateLimited =>
      'Te veel pogingen. Wacht even en probeer het opnieuw';

  @override
  String onboardingStep(int step, int total) {
    return 'Stap $step van $total';
  }

  @override
  String get onboardingLoadError => 'We konden je gegevens niet laden';

  @override
  String get onboardingRetry => 'Opnieuw proberen';

  @override
  String get onboardingContinue => 'Doorgaan';

  @override
  String get onboardingErrorPlanLimit =>
      'Je abonnement staat geen extra kaart toe. Je kunt hem later toevoegen via Abonnementen';

  @override
  String get onboardingErrorCurrency =>
      'Die valuta is niet beschikbaar. Kies een andere';

  @override
  String get onboardingErrorCategory =>
      'We vonden de categorie niet. Je kunt hem later toevoegen';

  @override
  String get onboardingCountryTitle => 'In welk land woon je?';

  @override
  String get onboardingCountrySubtitle =>
      'Op basis van je land stellen we je valuta en banken voor';

  @override
  String get onboardingCountrySearch => 'Land zoeken';

  @override
  String get onboardingCountryEmpty => 'We vonden dat land niet';

  @override
  String get onboardingSuggestedCurrency => 'Voorgestelde valuta';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banken',
      one: '1 bank',
      zero: 'Geen banken',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Kies je hoofdvaluta';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Voorgesteld voor $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Wijzigen';

  @override
  String get onboardingCurrencySuggestedBadge => 'VOORGESTELD';

  @override
  String get onboardingCurrencyFreePlan =>
      'Met het Gratis-abonnement gebruik je 1 valuta.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Alle $count valuta bekijken';
  }

  @override
  String get onboardingCurrencySeeLess => 'Minder tonen';

  @override
  String get onboardingCurrencyNoConversion =>
      'Je kunt rekeningen in andere valuta hebben. MoneyMap rekent niet tussen ze om';

  @override
  String get onboardingAccountsTitle => 'Waar staat je geld?';

  @override
  String get onboardingAccountsSubtitle =>
      'Je contant geld en de kaarten die je gebruikt';

  @override
  String get onboardingCash => 'Contant';

  @override
  String onboardingCashLabel(String currency) {
    return 'Contant saldo in $currency';
  }

  @override
  String get onboardingCards => 'Je kaarten';

  @override
  String get onboardingCardsFreeChip => 'Gratis · 1 kaart';

  @override
  String get onboardingBankSearch => 'Bank of wallet zoeken';

  @override
  String get onboardingBankCustom => 'Eigen';

  @override
  String get onboardingErrorAmount =>
      'Controleer het bedrag: het heeft meer decimalen dan de valuta gebruikt';

  @override
  String get onboardingErrorValidation =>
      'Controleer de gegevens en probeer het opnieuw';

  @override
  String get onboardingErrorIncomplete =>
      'Er ontbreekt een stap: we brengen je erheen';

  @override
  String get onboardingBankOthers => 'Overige';

  @override
  String get onboardingBankAllTitle => 'Banken en wallets';

  @override
  String get onboardingCardSaved => 'Kaart toegevoegd';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Kaart van $bank eindigend op $last4, toegevoegd';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Gratis-abonnement: 1 kaart van 1 instelling. Voor meer, bekijk de abonnementen';

  @override
  String get onboardingCardBankName => 'Bank of wallet';

  @override
  String get onboardingCardLast4 => 'Laatste 4 cijfers';

  @override
  String get onboardingCardLast4Invalid => 'Het zijn 4 cijfers';

  @override
  String get onboardingCardLast4Required => 'Vul de laatste 4 cijfers in';

  @override
  String get onboardingCardBalance => 'Huidig saldo';

  @override
  String get onboardingCardTitle => 'Je kaart';

  @override
  String get onboardingCustomCardTitle => 'Eigen kaart';

  @override
  String get onboardingCardEntity => 'Instelling';

  @override
  String get onboardingCardWriteManual => 'Handmatig invullen';

  @override
  String get onboardingCardFromCatalog => 'Kiezen uit de lijst';

  @override
  String get onboardingCardChange => 'Wijzigen';

  @override
  String get onboardingCardDefaultBank => 'Mijn bank';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Kaart opslaan';

  @override
  String get onboardingCashOnly => 'Voorlopig alleen contant';

  @override
  String get onboardingPeriodTitle => 'Hoe vaak plan je?';

  @override
  String get onboardingPeriodSubtitle =>
      'Zo berekenen we hoeveel je per periode vrij overhoudt';

  @override
  String get onboardingPeriodWeekly => 'Wekelijks';

  @override
  String get onboardingPeriodWeeklyDetail => 'Elke maandag';

  @override
  String get onboardingPeriodSemiMonthly => 'Halfmaandelijks';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Op de 1e en de 15e';

  @override
  String get onboardingPeriodMonthly => 'Maandelijks';

  @override
  String get onboardingPeriodMonthlyDetail => 'De 1e van elke maand';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Inkomen en uitgaven overslaan';

  @override
  String onboardingCardName(String bank) {
    return 'Kaart $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Totaal beschikbaar';

  @override
  String get onboardingIncomeTitle => 'Hoeveel ontvang je per maand?';

  @override
  String get onboardingOptional => 'Optioneel. Je kunt het later toevoegen.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Maandinkomen in $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Elke maand';

  @override
  String get onboardingIncomeOther => 'Ander inkomen';

  @override
  String get onboardingIncomeFallback => 'Maandinkomen';

  @override
  String get onboardingExpensesTitle => 'Je vaste uitgaven per maand';

  @override
  String get onboardingExpensesSubtitle =>
      'Optioneel. Je kunt ze later toevoegen.';

  @override
  String get onboardingExpenseAdd => 'Vaste uitgave toevoegen';

  @override
  String get onboardingExpenseName => 'Naam van de uitgave';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Bedrag voor $name';
  }

  @override
  String get onboardingExpenseFallback => 'Vaste uitgave';

  @override
  String get onboardingCommittedMonth => 'Vastgelegd per maand';

  @override
  String get onboardingSeeMoneyMap => 'Mijn MoneyMap bekijken';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Inkomsten';

  @override
  String get onboardingCommitted => 'Vastgelegd';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Doelen later';

  @override
  String get onboardingBudgetsLater => 'Budgetten later';

  @override
  String get onboardingFirstExpense => 'Mijn eerste uitgave vastleggen';

  @override
  String get onboardingGoToMap => 'Naar de Map';

  @override
  String get onboardingAmountInvalid => 'Controleer het bedrag';

  @override
  String get onboardingAmountTooLarge => 'Het bedrag is te hoog';

  @override
  String get onboardingAmountZero => 'Vul een bedrag groter dan 0 in';

  @override
  String get onboardingCardNameRequired =>
      'Vul de naam van de bank of wallet in';

  @override
  String get onboardingExpenseNameRequired => 'Geef de uitgave een naam';

  @override
  String get onboardingNameTooLong => 'Dat is te lang';

  @override
  String get nameNeedsText =>
      'Gebruik letters of cijfers in de naam, niet alleen symbolen of emoji';

  @override
  String get onboardingClearSearch => 'Zoekopdracht wissen';

  @override
  String get commonRetry => 'Opnieuw proberen';

  @override
  String get placeholderPlansTitle => 'Abonnementen';

  @override
  String get accountsTitle => 'Rekeningen';

  @override
  String get accountsNew => 'Nieuwe rekening';

  @override
  String get accountsNewTitle => 'Nieuwe rekening';

  @override
  String get accountsEditTitle => 'Rekening bewerken';

  @override
  String get accountsEmpty =>
      'Je hebt nog geen rekeningen. Voeg je contant geld of je kaart toe om te beginnen.';

  @override
  String get accountsNotFound => 'We vonden deze rekening niet.';

  @override
  String get accountsDefault => 'Standaard';

  @override
  String get accountsTypeLabel => 'Soort rekening';

  @override
  String get accountsTypeCash => 'Contant';

  @override
  String get accountsTypeCard => 'Kaart';

  @override
  String get accountsName => 'Naam';

  @override
  String get accountsNameHintCash => 'Contant';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Huidig saldo';

  @override
  String get accountsCurrency => 'Valuta';

  @override
  String get accountsCurrencyHint =>
      'De valuta kan alleen worden aangepast zolang de rekening geen transacties heeft.';

  @override
  String get accountsCurrencySearch => 'Zoeken op code of naam';

  @override
  String get accountsCurrencyNoMatch => 'Geen valuta met die naam';

  @override
  String get accountsMyCurrencies => 'Mijn valuta';

  @override
  String get accountsOtherCurrencies => 'Andere valuta';

  @override
  String get accountsMainCurrency => 'Hoofdvaluta';

  @override
  String get accountsLast4 => 'Laatste 4';

  @override
  String get accountsBank => 'Financiële instelling';

  @override
  String get accountsBankHint => 'Kies je bank';

  @override
  String get accountsSave => 'Opslaan';

  @override
  String get accountsSeePlans => 'Abonnementen bekijken';

  @override
  String get accountsCreateAnother => 'Nog een rekening aanmaken';

  @override
  String get accountsErrorNameEmpty => 'Geef de rekening een naam';

  @override
  String get accountsErrorNameTooLong => 'Dat is te lang';

  @override
  String get accountsErrorLast4 => 'Vul de laatste 4 cijfers in';

  @override
  String get accountsErrorBank => 'Kies de financiële instelling';

  @override
  String get accountsErrorAmount => 'Controleer het bedrag';

  @override
  String get accountsErrorPlanLimit =>
      'Je abonnement staat geen extra kaarten toe';

  @override
  String get accountsErrorNameTaken => 'Je hebt al een rekening met die naam';

  @override
  String get accountsErrorCurrencyLocked =>
      'Deze rekening heeft al transacties: de valuta kan niet meer veranderen. Maak een andere rekening in die valuta aan.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Die valuta is niet meer beschikbaar';

  @override
  String get accountsErrorValidation =>
      'Controleer de gegevens van de rekening';

  @override
  String get quickAddTitle => 'Vastleggen';

  @override
  String get quickAddKind => 'Soort transactie';

  @override
  String get quickAddExpense => 'Uitgave';

  @override
  String get quickAddIncome => 'Inkomsten';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Bedrag: $amount';
  }

  @override
  String get quickAddCategory => 'Categorie';

  @override
  String get quickAddMoreCategories => 'Meer';

  @override
  String get quickAddKeypad => 'Numeriek toetsenbord';

  @override
  String get quickAddComma => 'Decimale komma';

  @override
  String get quickAddDelete => 'Wissen';

  @override
  String get quickAddToday => 'Vandaag';

  @override
  String get quickAddSave => 'Opslaan';

  @override
  String get quickAddDescription => 'Omschrijving (optioneel)';

  @override
  String get quickAddDescriptionHint => 'Bijv.: Lunch met het team';

  @override
  String get descriptionTooLong =>
      'De omschrijving mag maximaal 200 tekens hebben';

  @override
  String get quickAddSavedExpense => 'Uitgave vastgelegd';

  @override
  String get quickAddSavedIncome => 'Inkomsten vastgelegd';

  @override
  String get quickAddReceiptFailed =>
      'Uitgave vastgelegd, maar we konden de bon niet uploaden. Voeg hem toe vanuit de uitgave.';

  @override
  String get quickAddNoAccounts =>
      'Maak eerst een rekening aan om een transactie vast te leggen.';

  @override
  String get quickAddErrorNetwork =>
      'Geen verbinding. Je gegevens staan er nog: tik op Opslaan om het opnieuw te proberen.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Dat bedrag is niet in de valuta van deze rekening';

  @override
  String get movementsEmpty =>
      'Je hebt nog geen transacties vastgelegd. Tik op + voor de eerste.';

  @override
  String get movementsNoMatch => 'Geen transacties met dit filter.';

  @override
  String get movementsToday => 'Vandaag';

  @override
  String get movementsYesterday => 'Gisteren';

  @override
  String get movementsMore => 'Meer bekijken';

  @override
  String get movementsLoading => 'Laden…';

  @override
  String get movementsAll => 'Alles';

  @override
  String get movementsExpenses => 'Uitgaven';

  @override
  String get movementsIncomes => 'Inkomsten';

  @override
  String get movementsTransfers => 'Overboekingen';

  @override
  String get movementsGoals => 'Doelen';

  @override
  String movementsGoalContribution(String goal) {
    return 'Inleg in $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Opname uit $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Geen inleg of opnames bij doelen met deze filters.';

  @override
  String get movementsAccountFilter => 'Filteren op rekening';

  @override
  String get movementsAllAccounts => 'Alle rekeningen';

  @override
  String get movementsTransfer => 'Overboeking';

  @override
  String get movementsNoCategory => 'Geen categorie';

  @override
  String get movementTitle => 'Transactie';

  @override
  String get movementNotFound => 'We vonden deze transactie niet.';

  @override
  String get movementAccount => 'Rekening';

  @override
  String get movementOtherCurrency =>
      'Wil je een andere valuta gebruiken? Verwijder deze transactie en leg hem vast op een rekening in die valuta.';

  @override
  String get movementDate => 'Datum';

  @override
  String get movementDescription => 'Omschrijving';

  @override
  String get movementDescriptionText =>
      'De omschrijving moet letters of cijfers bevatten, niet alleen symbolen of emoji';

  @override
  String get movementAmount => 'Bedrag';

  @override
  String get movementSave => 'Wijzigingen opslaan';

  @override
  String get movementDelete => 'Transactie verwijderen';

  @override
  String get movementDeleteTitle => 'Deze transactie verwijderen?';

  @override
  String get movementDeleteBody =>
      'Het bedrag gaat terug naar het saldo van de rekening.';

  @override
  String get movementDeleteCancel => 'Annuleren';

  @override
  String get movementDeleteConfirm => 'Verwijderen';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Inkomsten';

  @override
  String get moneyFlowNeeds => 'Behoeften';

  @override
  String get moneyFlowLifestyle => 'Levensstijl';

  @override
  String get moneyFlowGoals => 'Doelen';

  @override
  String get moneyFlowAvailable => 'Beschikbaar';

  @override
  String get moneyFlowNoAccounts =>
      'Maak een rekening aan om te zien waar je geld naartoe gaat.';

  @override
  String get moneyFlowNoCategories =>
      'Geen uitgaven in deze groep in deze periode.';

  @override
  String get moneyFlowMonth => 'Maand';

  @override
  String get goalsNew => 'Nieuw doel';

  @override
  String get goalsNewTitle => 'Nieuw doel';

  @override
  String get goalsEditTitle => 'Doel bewerken';

  @override
  String get goalsEmpty =>
      'Je hebt nog geen doelen. Maak het eerste aan en zie hoe je spaargeld groeit.';

  @override
  String get goalsNotFound => 'We vonden dit doel niet.';

  @override
  String get goalsAchieved => 'Bereikt';

  @override
  String get goalsPaused => 'Gepauzeerd';

  @override
  String goalsProgress(int percent) {
    return 'Voortgang $percent procent';
  }

  @override
  String get goalsPriority => 'Prioriteit';

  @override
  String get goalsPriority1 => 'Zeer hoog';

  @override
  String get goalsPriority2 => 'Hoog';

  @override
  String get goalsPriority3 => 'Gemiddeld';

  @override
  String get goalsPriority4 => 'Laag';

  @override
  String get goalsPriority5 => 'Zeer laag';

  @override
  String get goalsName => 'Naam';

  @override
  String get goalsNameHint => 'Noodfonds';

  @override
  String get goalsTarget => 'Doelbedrag';

  @override
  String get goalsDate => 'Streefdatum';

  @override
  String get goalsNoDate => 'Geen datum';

  @override
  String get goalsCreate => 'Doel aanmaken';

  @override
  String get goalsSave => 'Wijzigingen opslaan';

  @override
  String get goalsErrorName => 'Geef het doel een naam';

  @override
  String get goalsErrorPlanLimit =>
      'Je abonnement staat geen extra actieve doelen toe';

  @override
  String get goalsOf => 'van';

  @override
  String get goalsContribute => 'Inleggen';

  @override
  String goalsContributeTo(String name) {
    return 'Inleggen in $name';
  }

  @override
  String get goalsWithdraw => 'Opnemen';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Opnemen uit $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Gespaard in het doel';

  @override
  String get goalsWithdrawTo => 'Naar welke rekening gaat het terug?';

  @override
  String get goalsContributeFrom => 'Van welke rekening komt het?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Je hebt geen rekening in $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Je kunt niet meer opnemen dan er in het doel zit';

  @override
  String get goalsErrorAccountBalance => 'De rekening heeft onvoldoende saldo';

  @override
  String get goalsContributeRemaining => 'Nog nodig';

  @override
  String get goalsContributeComplete => 'Doel voltooien';

  @override
  String get goalsErrorExceedsRemaining =>
      'Het doel heeft alleen nog het restant nodig: je kunt niet meer inleggen';

  @override
  String get goalsErrorClosed =>
      'Dit doel is al bereikt of gearchiveerd: het ontvangt geen inleg meer';

  @override
  String get goalsErrorCurrency =>
      'De rekening moet in de valuta van het doel zijn';

  @override
  String get goalsDelete => 'Doel verwijderen';

  @override
  String goalsDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get goalsDeleteBody => 'Het doel en de inleg worden verwijderd.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'In dit doel zit $amount gespaard';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Kies voordat je het verwijdert naar welke rekening het geld teruggaat.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Opnemen en verwijderen';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Je hebt geen rekening in $currency. Maak er een aan om het geld terug te krijgen.';
  }

  @override
  String get goalsErrorHasSaved =>
      'In dit doel zit geld. Neem het op naar een rekening voordat je het verwijdert.';

  @override
  String get loginBiometric => 'Gezicht of vingerafdruk';

  @override
  String get unlockOfferTitle =>
      'Volgende keer inloggen met je gezicht of vingerafdruk?';

  @override
  String get unlockOfferBody =>
      'Je telefoon controleert of jij het bent. MoneyMap ziet of bewaart je biometrische gegevens nooit.';

  @override
  String get unlockOfferEnableFace => 'Gezicht inschakelen';

  @override
  String get unlockOfferEnableFingerprint => 'Vingerafdruk inschakelen';

  @override
  String get unlockOfferLater => 'Niet nu';

  @override
  String unlockHello(String name) {
    return 'Hoi $name';
  }

  @override
  String get unlockHelloAlone => 'Hoi';

  @override
  String get unlockPrivacy =>
      'Bevestigd door je telefoon · we bewaren geen biometrie';

  @override
  String get unlockReason => 'Open je MoneyMap-sessie';

  @override
  String get unlockUseFace => 'Gezicht gebruiken';

  @override
  String get unlockUseFingerprint => 'Vingerafdruk gebruiken';

  @override
  String get unlockPassword => 'Wachtwoord';

  @override
  String get settingsLogout => 'Uitloggen';

  @override
  String get settingsLogoutTitle => 'Uitloggen?';

  @override
  String get settingsLogoutBody =>
      'Om op deze telefoon weer in te loggen heb je je wachtwoord nodig. Ontgrendelen met gezicht of vingerafdruk wordt uitgeschakeld.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Hoeveel kost het?';

  @override
  String get affordCategory => 'Categorie';

  @override
  String get affordNoCategory => 'Geen categorie';

  @override
  String get affordAnalyze => 'Analyseren';

  @override
  String get affordYesTitle => 'Dat kun je je veroorloven';

  @override
  String affordYesLeft(String amount) {
    return 'Je houdt daarna nog $amount over';
  }

  @override
  String get affordNotYetTitle => 'Nog niet';

  @override
  String affordNotYetMissing(String amount) {
    return 'Je komt $amount tekort';
  }

  @override
  String get affordAvailable => 'Beschikbaar voor deze aankoop';

  @override
  String get affordBalance => 'Saldo vandaag';

  @override
  String get affordPending => 'Te betalen';

  @override
  String get affordPlannedSavings => 'Gepland sparen';

  @override
  String get affordGoalContributions => 'Doelen';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Inkomsten die nog komen';

  @override
  String get affordVariableLeft => 'Resterende variabele uitgaven';

  @override
  String get affordBreakdownNote =>
      'We trekken alleen de variabele uitgaven af voor de resterende dagen van de periode.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden later',
      one: '1 maand later',
      zero: 'Geen vertraging',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Geen spaartempo';

  @override
  String affordNotYetWhen(String month) {
    return 'Je zou het in $month kunnen kopen';
  }

  @override
  String get affordCurveToday => 'Vandaag';

  @override
  String get affordCurveSavings => 'Je spaargeld';

  @override
  String get affordCurvePrice => 'Prijs';

  @override
  String get affordCurveNote =>
      'De curve begint bij wat beschikbaar is, niet bij het saldo: het salaris dat nog komt telt al mee.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Je spaargeld groeit met $surplus per maand en bereikt $amount in $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Met je huidige inkomsten en uitgaven klopt de rekensom niet. Pas je terugkerende posten of je spaargeld aan om een datum te zien.';

  @override
  String get affordGoalsInfo => 'Als je het met je doelen zou betalen:';

  @override
  String get affordLimitedHistory =>
      'Er zijn nog geen volledige maanden geschiedenis: de variabele uitgaven worden geschat op basis van de lopende maand.';

  @override
  String get affordMonthly => 'Per maand';

  @override
  String affordPeriod(String start, String end) {
    return 'Van $start tot $end';
  }

  @override
  String get affordMonthlyIncome => 'Inkomsten';

  @override
  String get affordMonthlyExpenses => 'Uitgaven';

  @override
  String get affordMonthlyGoals => 'Doelen';

  @override
  String get affordMonthlySavings => 'Sparen';

  @override
  String get affordMonthlySurplus => 'Je houdt over';

  @override
  String get affordEstimate => 'Het is een schatting, geen advies.';

  @override
  String get affordEmpty =>
      'Vul de prijs in en tik op Analyseren om te zien of je het je kunt veroorloven na je inkomsten en uitgaven. Er wordt niets opgeslagen.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Je eerste Money Story komt als de maand is afgesloten.';

  @override
  String get storyFirstMonth =>
      'Het is je eerste maand in deze valuta: er is nog geen vorige maand om mee te vergelijken.';

  @override
  String get storyRate => 'gespaard';

  @override
  String storyRateLabel(String rate) {
    return 'Je hebt $rate gespaard van wat er binnenkwam';
  }

  @override
  String get storyIncome => 'Verdiend';

  @override
  String get storyExpense => 'Uitgegeven';

  @override
  String get storySavings => 'Gespaard';

  @override
  String get storyDeficit => 'Te veel uitgegeven';

  @override
  String get storyMapEntry => 'Hoe je vorige maand ging';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Gespaard';

  @override
  String get storySame => '= gelijk';

  @override
  String storyTopBefore(String category) {
    return 'Grootste uitgave vorige maand · $category';
  }

  @override
  String get storyGoalsBefore => 'Inleg in doelen vorige maand';

  @override
  String storySummary(String month, String income, String expense) {
    return 'In $month kwam er $income binnen en ging er $expense uit.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Je hebt $savings gespaard: $rate % van wat er binnenkwam.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Er ging $deficit meer uit dan er binnenkwam. Hier is iets wat je misschien wilt bekijken.';
  }

  @override
  String get storyBalanced => 'Er ging evenveel uit als er binnenkwam.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Je grootste uitgave was $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Je hebt $amount in je doelen gelegd.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Er kwam $difference meer binnen dan in $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Er kwam $difference minder binnen dan in $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Er kwam evenveel binnen als in $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Je hebt $difference meer gespaard dan in $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Je hebt $difference minder gespaard dan in $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Je hebt evenveel gespaard als in $month.';
  }

  @override
  String get settingsPersonalization => 'Personalisatie';

  @override
  String get settingsCategories => 'Categorieën';

  @override
  String get settingsBiometric => 'Gezicht of vingerafdruk';

  @override
  String get settingsPassword => 'Wachtwoord';

  @override
  String get settingsProfile => 'Profiel';

  @override
  String get settingsSaveFailed =>
      'We konden de wijziging niet opslaan. Probeer het opnieuw';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get settingsThemeSystem => 'Zoals de telefoon';

  @override
  String get settingsThemeLight => 'Licht';

  @override
  String get settingsThemeDark => 'Donker';

  @override
  String get settingsAccent => 'Accentkleur';

  @override
  String get settingsPrivateMode => 'Openen met verborgen bedragen';

  @override
  String get settingsPrivateModeHint =>
      'Je ziet \"•••\" tot je op het oog tikt';

  @override
  String get settingsWeekStart => 'De week begint op';

  @override
  String get settingsWeekMonday => 'Maandag';

  @override
  String get settingsWeekSunday => 'Zondag';

  @override
  String get settingsWeekStartHint =>
      'Kies op welke dag je week begint. Dit wordt gebruikt in agenda\'s en weekoverzichten.';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get settingsLanguageHint =>
      'Wordt meteen toegepast. Met \"Systeem\" gebruiken we de taal van je telefoon.';

  @override
  String get settingsLanguageOnly =>
      'MoneyMap is voorlopig alleen in het Spaans.';

  @override
  String get settingsLanguageSystem => 'Systeem';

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
  String get profileFirstName => 'Voornaam';

  @override
  String get profileLastName => 'Achternaam';

  @override
  String get profileDisplayName => 'Hoe mogen we je noemen?';

  @override
  String get profileEmail => 'E-mailadres';

  @override
  String get profileCountry => 'Land';

  @override
  String get profileCity => 'Stad';

  @override
  String get profileOccupation => 'Beroep';

  @override
  String get profileRequired => 'Dit gegeven is verplicht';

  @override
  String get profileSave => 'Opslaan';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationEmployee => 'In loondienst';

  @override
  String get occupationSelfEmployed => 'Zelfstandige';

  @override
  String get occupationEntrepreneur => 'Ondernemer';

  @override
  String get occupationUnemployed => 'Werkzoekend';

  @override
  String get occupationRetired => 'Gepensioneerd';

  @override
  String get occupationOther => 'Anders';

  @override
  String get categoriesNew => 'Nieuwe categorie';

  @override
  String get categoriesEdit => 'Categorie bewerken';

  @override
  String get categoriesExpenses => 'Uitgaven';

  @override
  String get categoriesIncomes => 'Inkomsten';

  @override
  String get categoriesExpense => 'Uitgave';

  @override
  String get categoriesIncome => 'Inkomsten';

  @override
  String get categoriesName => 'Naam';

  @override
  String get categoriesIcon => 'Icoon';

  @override
  String get categoriesColor => 'Kleur';

  @override
  String get categoriesDelete => 'Categorie verwijderen';

  @override
  String categoriesDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get categoriesDeleteBody =>
      'De transacties gaan niet verloren: ze komen onder \"Geen categorie\".';

  @override
  String get categoriesErrorNameTaken =>
      'Je hebt al een categorie met die naam';

  @override
  String get categoriesErrorTypeInUse =>
      'Er staan al transacties op: hij kan niet van uitgave naar inkomsten of andersom';

  @override
  String get categoriesErrorInUse =>
      'Een vaste uitgave of vast inkomen gebruikt hem. Kies daar een andere categorie en probeer het opnieuw';

  @override
  String get settingsDeleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountTitle => 'Account verwijderen';

  @override
  String get deleteAccountLead =>
      'Je account en al je gegevens (rekeningen, transacties, doelen en instellingen) worden over 30 dagen verwijderd.';

  @override
  String get deleteAccountCancelHint =>
      'Log je vóór die datum opnieuw in, dan wordt het verwijderen geannuleerd.';

  @override
  String get deleteAccountSessions => 'Je wordt op al je apparaten uitgelogd.';

  @override
  String get deleteAccountPasswordLabel => 'Bevestig met je wachtwoord';

  @override
  String get deleteAccountConfirm => 'Mijn account verwijderen';

  @override
  String get deleteAccountOr => 'of bevestig met';

  @override
  String get deleteAccountGoogleSemantics => 'Bevestigen met Google';

  @override
  String get deleteAccountAppleSemantics => 'Bevestigen met Apple';

  @override
  String get deleteAccountWrongPassword => 'Het wachtwoord klopt niet';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Je account wordt verwijderd op $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Bedenk je je? Log dan vóór die datum in en het verwijderen wordt geannuleerd.';

  @override
  String get deleteAccountDoneOk => 'Begrepen';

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
    return '$days dagen';
  }

  @override
  String get forecastToday => 'Vandaag';

  @override
  String forecastOnDate(String date) {
    return 'Op $date heb je';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs vandaag';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Verwacht saldo: vandaag $today, $d30 over 30 dagen, $d60 over 60 en $d90 over 90';
  }

  @override
  String get forecastAssumptionsTitle => 'WAAR HET VANDAAN KOMT';

  @override
  String get forecastEvery30 => 'ELKE 30 DAGEN';

  @override
  String get forecastRowBalance => 'Je hebt vandaag';

  @override
  String get forecastRowBalanceSub => 'Saldo van je rekeningen';

  @override
  String get forecastRowIncome => 'Vaste inkomsten';

  @override
  String get forecastRowIncomeSub => 'Die in de komende 30 dagen vervallen';

  @override
  String get forecastRowExpenses => 'Vaste betalingen';

  @override
  String get forecastRowExpensesSub => 'Die in de komende 30 dagen vervallen';

  @override
  String get forecastRowGoals => 'Doelen';

  @override
  String get forecastRowGoalsSub => 'Wat je elke maand opzijzet';

  @override
  String get forecastRowVariable => 'Dagelijks';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gemiddelde van je laatste $count maanden',
      one: 'Gemiddelde van je laatste maand',
      zero: 'De maand tot nu, omgerekend naar 30 dagen',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Schatting op basis van je gemiddelden · geen aanbeveling';

  @override
  String forecastGoesNegative(String date) {
    return 'In dit tempo zakt je saldo rond $date onder nul.';
  }

  @override
  String get forecastLimitedHistory =>
      'Je hebt nog weinig geschiedenis: de schatting wordt beter met meer transacties.';

  @override
  String get forecastNoAccounts =>
      'Voeg een rekening toe om te zien hoe je saldo zich ontwikkelt.';

  @override
  String mapForecastTitle(String date) {
    return 'Over 30 dagen · $date';
  }

  @override
  String get mapForecastToday => 'Je hebt vandaag';

  @override
  String get mapForecastIncome => 'Komt binnen';

  @override
  String get mapForecastExpenses => 'Vaste betalingen';

  @override
  String get mapForecastOpen => 'Forecast openen';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Periode';

  @override
  String get whatIfPeriodMonth => 'Maand';

  @override
  String get whatIfPeriodSemiMonthly => 'Halve maand';

  @override
  String get whatIfPeriodWeekly => 'Week';

  @override
  String get whatIfCurrency => 'Valuta';

  @override
  String get whatIfSource => 'Waar komt het vandaan?';

  @override
  String get whatIfAllAccounts => 'Alle rekeningen';

  @override
  String get whatIfTotal => 'Totaal van de periode';

  @override
  String whatIfRange(String start, String end) {
    return 'Van $start tot $end';
  }

  @override
  String get whatIfGeneral => 'Hoe je er in het algemeen voor staat';

  @override
  String whatIfToday(String amount) {
    return 'Vandaag $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs werkelijk';
  }

  @override
  String get whatIfReset => 'Herstellen';

  @override
  String get whatIfExpensesTitle => 'Uitgaven';

  @override
  String get whatIfIncomeTitle => 'Inkomsten';

  @override
  String get whatIfOtherExpenses => 'Overige uitgaven';

  @override
  String get whatIfOtherIncome => 'Overige inkomsten';

  @override
  String get whatIfNoCategory => 'Geen categorie';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je bereikt het over $count maanden',
      one: 'Je bereikt het over 1 maand',
      zero: 'Al bereikt',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Nooit';

  @override
  String get whatIfNothingSaved =>
      'Er wordt niets opgeslagen: het is een schatting, geen advies.';

  @override
  String whatIfAmountOf(String name) {
    return 'Bedrag voor $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Wat verandert er';

  @override
  String get whatIfKindIncome => 'Inkomsten';

  @override
  String get whatIfKindExpense => 'Vaste uitgave';

  @override
  String get whatIfKindGoal => 'Inleg doel';

  @override
  String get whatIfKindSavings => 'Sparen';

  @override
  String get whatIfIncomeUp => 'Stijgt';

  @override
  String get whatIfIncomeDown => 'Daalt';

  @override
  String get whatIfExpenseAdd => 'Toevoegen';

  @override
  String get whatIfExpenseRemove => 'Schrappen';

  @override
  String get whatIfAmountMonthly => 'Hoeveel per maand?';

  @override
  String get whatIfAmountGoal => 'Nieuwe inleg per maand';

  @override
  String get whatIfAmountSavings => 'Nieuw sparen in de periode';

  @override
  String get whatIfGoalPick => 'Doel';

  @override
  String get whatIfNoGoals => 'Je hebt geen actieve doelen in deze valuta';

  @override
  String whatIfChangeNumber(int number) {
    return 'Wijziging $number';
  }

  @override
  String get whatIfSecond => 'Tweede wijziging';

  @override
  String get whatIfRemove => 'Deze wijziging verwijderen';

  @override
  String get whatIfSimulate => 'Simuleren';

  @override
  String get whatIfEmpty =>
      'Kies wat er verandert en tik op Simuleren om je Safe to Spend, saldo en doelen voor en na te zien. Er wordt niets opgeslagen.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend gaat van $before naar $after';
  }

  @override
  String get whatIfBefore => 'Voor';

  @override
  String get whatIfAfter => 'Met de wijzigingen';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo na 30, 60 en 90 dagen. Voor: $before. Met de wijzigingen: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Je doelen';

  @override
  String whatIfGoalSame(String month) {
    return '$month · gelijk';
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
      other: '$count maanden later',
      one: '1 maand later',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden eerder',
      one: '1 maand eerder',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Met deze wijzigingen zakt je saldo rond $date onder nul.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Aannames: periode van $start tot $end en $before sparen per maand ($after met de wijzigingen). Het is een schatting, geen advies.';
  }

  @override
  String get whatIfErrorGoal =>
      'Dat doel is niet meer beschikbaar: kies een ander';

  @override
  String get menuTitle => 'Alle schermen';

  @override
  String get menuOpen => 'Alle schermen';

  @override
  String get menuSectionToday => 'Je geld vandaag';

  @override
  String get menuSectionMoney => 'Rekeningen en transacties';

  @override
  String get menuSectionPlans => 'Doelen en scenario\'s';

  @override
  String get menuSectionAccount => 'Je account';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nieuwe rekening';

  @override
  String get menuIncome => 'Vaste inkomsten';

  @override
  String get menuFixedExpenses => 'Vaste uitgaven';

  @override
  String get menuSoon => 'Binnenkort';

  @override
  String menuSoonSemantics(String name) {
    return '$name, binnenkort beschikbaar';
  }

  @override
  String get movementsSearch => 'Zoeken';

  @override
  String get movementsFilters => 'Filters';

  @override
  String get movementsClear => 'Wissen';

  @override
  String get movementsDates => 'Datum';

  @override
  String get movementsDatesAll => 'Alles';

  @override
  String get movementsThisMonth => 'Deze maand';

  @override
  String get movementsLastMonth => 'Vorige maand';

  @override
  String get movementsRange => 'Bereik';

  @override
  String get movementsCategory => 'Categorie';

  @override
  String get movementsAccount => 'Rekening';

  @override
  String get movementsAllCategories => 'Alle';

  @override
  String get movementsShow => 'Transacties bekijken';

  @override
  String get movementsThisWeek => 'Deze week';

  @override
  String get movementsLastWeek => 'Vorige week';

  @override
  String get movementsThisHalf => 'Deze halve maand';

  @override
  String get movementsLastHalf => 'Vorige halve maand';

  @override
  String get movementsThisPeriod => 'Deze periode';

  @override
  String get movementsLastPeriod => 'Vorige periode';

  @override
  String get budgetsTitle => 'Budgetten';

  @override
  String get budgetsNew => 'Nieuw budget';

  @override
  String get budgetsNewTitle => 'Nieuw budget';

  @override
  String get budgetsEditTitle => 'Budget bewerken';

  @override
  String get budgetsEmpty =>
      'Je hebt nog geen budgetten. Stel een maandlimiet in voor een categorie en zie hoe snel je uitgeeft.';

  @override
  String get budgetsNotFound => 'We vonden dit budget niet.';

  @override
  String get budgetsCategory => 'Categorie';

  @override
  String get budgetsNoFreeCategory =>
      'Al je uitgavencategorieën hebben al een budget in deze valuta.';

  @override
  String get budgetsErrorCategory => 'Kies een uitgavencategorie';

  @override
  String get budgetsLimit => 'Maandlimiet';

  @override
  String get budgetsRepeats => 'Herhaalt elke maand';

  @override
  String get budgetsAlerts => 'Melding bij 80 % en 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Het verandert je Safe to Spend niet. Wat je niet uitgeeft, gaat niet mee naar de volgende maand.';

  @override
  String get budgetsCreate => 'Budget aanmaken';

  @override
  String get budgetsSave => 'Wijzigingen opslaan';

  @override
  String get budgetsDelete => 'Budget verwijderen';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Budget voor $category verwijderen?';
  }

  @override
  String get budgetsDeleteBody =>
      'Je uitgaven veranderen niet; je ziet alleen de limiet en het tempo niet meer.';

  @override
  String get budgetsErrorPlanLimit =>
      'Je abonnement staat geen extra budgetten toe';

  @override
  String get budgetsErrorExists =>
      'Die categorie heeft al een budget in deze valuta';

  @override
  String get budgetsPaceOnTrack => 'Op koers';

  @override
  String get budgetsPaceABitFast => 'Iets te snel';

  @override
  String get budgetsPaceTooFast => 'Te snel';

  @override
  String get budgetsOverspent => 'Overschreden';

  @override
  String get budgetsPaceTooEarly =>
      'Het tempo verschijnt vanaf de vierde dag van de maand.';

  @override
  String get budgetsProjection => 'Einde maand ≈';

  @override
  String get budgetsProjectionLead => 'In dit tempo eindig je de maand op';

  @override
  String get budgetsLeft => 'Je houdt over';

  @override
  String get budgetsOverBy => 'Overschreden met';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Maand: dag $day van $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Maand op $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Elk budget begint aan het begin van de maand weer bij nul.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % gebruikt; de maand is op $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Je uitgaven en de verwachting voor het einde van de maand, naast het ideale tempo tot de limiet';

  @override
  String get budgetsChartSpent => 'Je uitgaven';

  @override
  String get budgetsChartIdeal => 'Ideaal tempo';

  @override
  String get placeholderBudgetsTitle => 'Budgetten';

  @override
  String goalsForecast(String name, String month) {
    return 'In het huidige tempo bereik je $name in $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Achter: in het huidige tempo bereik je het in $month.';
  }

  @override
  String get goalsForecastNone =>
      'Leg iets in om te schatten wanneer je het bereikt.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'per week',
      'semi_monthly': 'per halve maand',
      'other': 'per maand',
    });
    return 'Om je datum te halen, leg $amount $_temp0 in.';
  }

  @override
  String get goalsForecastTooFar =>
      'In dit tempo ligt de datum te ver weg. Leg meer in om te schatten.';

  @override
  String get goalsReached => 'Gelukt!';

  @override
  String get goalsEstimated => 'Geschat';

  @override
  String get goalsLeft => 'Nog nodig';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count maanden',
      one: '1 maand',
      zero: 'Deze maand',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Overboeken';

  @override
  String get transferFrom => 'Van';

  @override
  String get transferTo => 'Naar';

  @override
  String transferNoDestination(String currency) {
    return 'Je hebt geen andere rekening in $currency';
  }

  @override
  String get transferNote =>
      'Alleen tussen rekeningen in dezelfde valuta. Het verandert je Safe to Spend niet.';

  @override
  String get transferSave => 'Overboeken';

  @override
  String get transferSaved => 'Overboeking vastgelegd';

  @override
  String get transferErrorCurrency =>
      'Beide rekeningen moeten in dezelfde valuta zijn';

  @override
  String get transferErrorAccount =>
      'Een van de rekeningen bestaat niet meer. Kies een andere.';

  @override
  String get recurringIncomeTitle => 'Vaste inkomsten';

  @override
  String get recurringExpenseTitle => 'Vaste uitgaven';

  @override
  String get recurringNewIncome => 'Nieuw vast inkomen';

  @override
  String get recurringNewExpense => 'Nieuwe vaste uitgave';

  @override
  String get recurringEditTitle => 'Bewerken';

  @override
  String get recurringIncomeEmpty =>
      'Je hebt nog geen vaste inkomsten. Voeg je salaris toe zodat Safe to Spend weet wanneer het binnenkomt.';

  @override
  String get recurringExpenseEmpty =>
      'Je hebt nog geen vaste uitgaven. Voeg de huur, energierekening of abonnementen toe.';

  @override
  String get recurringWeekly => 'Elke week';

  @override
  String get recurringBiweekly => 'Om de twee weken';

  @override
  String get recurringMonthly => 'Elke maand';

  @override
  String get recurringYearly => 'Elk jaar';

  @override
  String recurringNextDue(String date) {
    return 'Volgende: $date';
  }

  @override
  String get recurringMarkPaid => 'Markeren als betaald';

  @override
  String get recurringMarkReceived => 'Markeren als ontvangen';

  @override
  String get recurringPayBody =>
      'Wordt vandaag met het bedrag vastgelegd op de rekening die je kiest en schuift door naar de volgende vervaldatum.';

  @override
  String get recurringPayConfirm => 'Vastleggen';

  @override
  String get recurringPaid => 'Vastgelegd';

  @override
  String get recurringSkip => 'Al ergens anders betaald';

  @override
  String get recurringSkipIncome => 'Al ergens anders ontvangen';

  @override
  String get recurringSkipped => 'Doorgeschoven naar de volgende vervaldatum';

  @override
  String get recurringDescription => 'Wat is het?';

  @override
  String get recurringIncomeHint => 'Salaris';

  @override
  String get recurringExpenseHint => 'Huur';

  @override
  String get recurringAccount => 'Rekening';

  @override
  String get recurringAmount => 'Bedrag';

  @override
  String get recurringFrequency => 'Herhaalt';

  @override
  String get recurringStart => 'Eerste vervaldatum';

  @override
  String get recurringErrorDescription => 'Vul in wat het is';

  @override
  String get recurringErrorCategory => 'Kies een categorie';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend trekt het af zolang het in de periode openstaat. De valuta is die van de rekening.';

  @override
  String get recurringCreate => 'Opslaan';

  @override
  String get recurringDelete => 'Stopzetten';

  @override
  String recurringDeleteTitle(String name) {
    return '$name stopzetten?';
  }

  @override
  String get recurringDeleteBody =>
      'Het vervalt niet meer. De transacties die al zijn vastgelegd blijven staan.';

  @override
  String get recurringErrorPlanLimit =>
      'Je abonnement staat geen extra terugkerende posten toe';

  @override
  String get recurringNotFound => 'We vonden deze terugkerende post niet.';

  @override
  String get moneySettingsTitle => 'Valuta en sparen';

  @override
  String get moneySettingsMain => 'Hoofdvaluta';

  @override
  String get moneySettingsMainHint =>
      'Die tonen de Map en de rapporten als eerste. Je kiest hem uit Mijn valuta.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return '$code als hoofdvaluta gebruiken?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Je bedragen veranderen niet: alleen de valuta die je als eerste ziet.';

  @override
  String get moneySettingsChange => 'Wijzigen';

  @override
  String get moneySettingsMine => 'Mijn valuta';

  @override
  String get moneySettingsAdd => 'Valuta toevoegen';

  @override
  String moneySettingsRemove(String code) {
    return '$code verwijderen';
  }

  @override
  String get moneySettingsLockedMain => 'Het is je hoofdvaluta';

  @override
  String get moneySettingsLockedAccounts => 'Er zijn actieve rekeningen in';

  @override
  String get moneySettingsSavings => 'Gepland sparen';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Wat je elke periode opzijzet, in $code. Safe to Spend trekt het af; 0 als je niets opzijzet.';
  }

  @override
  String get moneySettingsSaved => 'Opgeslagen';

  @override
  String get moneySettingsErrorInUse =>
      'Kan niet worden verwijderd: het is de hoofdvaluta of er zijn actieve rekeningen in';

  @override
  String get noticesSettingsTitle => 'Meldingen';

  @override
  String get noticeMoneyStory => 'Maandelijkse Money Story';

  @override
  String get noticeRecurring => 'Komende betalingen';

  @override
  String get noticeGoalMilestone => 'Mijlpalen van doelen';

  @override
  String get noticeGoalAchieved => 'Doel bereikt';

  @override
  String get noticeBudgetThreshold => 'Budget op 80 %';

  @override
  String get noticeBudgetExceeded => 'Budget overschreden';

  @override
  String get noticeSecurity => 'Beveiliging van je account';

  @override
  String get noticeAlwaysOn => 'Altijd aan';

  @override
  String get noticeSaveError =>
      'De wijziging kon niet worden opgeslagen. Probeer het opnieuw.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen',
      one: '1 ongelezen',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Alles gelezen';

  @override
  String get inboxMarkRead => 'Alles als gelezen markeren';

  @override
  String get inboxMarkError =>
      'Ze konden niet als gelezen worden gemarkeerd. Probeer het opnieuw.';

  @override
  String get inboxSettings => 'Meldingsinstellingen';

  @override
  String get inboxEmpty =>
      'Je hebt nog geen meldingen. Hier zie je je doelen, budgetten en komende betalingen.';

  @override
  String get inboxMore => 'Eerdere meldingen bekijken';

  @override
  String get inboxUnreadLabel => 'Ongelezen';

  @override
  String get inboxToday => 'Vandaag';

  @override
  String get inboxYesterday => 'Gisteren';

  @override
  String get voiceTitle => 'Spraakinvoer';

  @override
  String get voiceDictate => 'Inspreken';

  @override
  String get voiceStop => 'Stoppen';

  @override
  String get voiceHint =>
      'Tik op de microfoon en zeg je uitgave of inkomsten, bijvoorbeeld: \"Lunch 35 met de Visa\".';

  @override
  String get voiceListening => 'Luistert… tik om te stoppen (tot 60 seconden).';

  @override
  String get voiceProcessing => 'We begrijpen wat je zei…';

  @override
  String get voiceCancel => 'Annuleren';

  @override
  String get voiceWriteLabel => 'Of typ het';

  @override
  String get voiceWriteHint => 'Taxi 20 contant';

  @override
  String get voiceSend => 'Versturen';

  @override
  String get voicePrivacy =>
      'De audio wordt niet bewaard · je saldi gaan nooit naar de AI';

  @override
  String get voiceConfirmTitle => 'Controleer en bevestig';

  @override
  String get voiceCategory => 'Categorie';

  @override
  String get voiceAccount => 'Rekening';

  @override
  String get voiceDate => 'Datum';

  @override
  String get voiceToday => 'Vandaag';

  @override
  String get voiceMissing => 'Ontbreekt';

  @override
  String get voiceMissingAmount => 'Bedrag ontbreekt';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Je hebt geen rekening in $currency. Er een aanmaken of op een andere rekening vastleggen?';
  }

  @override
  String get voiceCreateAccount => 'Rekening aanmaken';

  @override
  String get voiceOtherAccount => 'Op een andere rekening vastleggen';

  @override
  String get voiceCorrect => 'Corrigeren';

  @override
  String get voiceConfirm => 'Bevestigen';

  @override
  String get voiceErrorMic =>
      'Sta de microfoon toe in de instellingen van je telefoon om in te spreken.';

  @override
  String get voiceErrorFailed =>
      'We begrepen je niet. Probeer het opnieuw of typ het.';

  @override
  String get voiceErrorPlanLimit =>
      'Je hebt de spraakinvoer van je abonnement deze maand al opgebruikt.';

  @override
  String get voiceErrorAudio =>
      'De audio kon niet worden verstuurd. Neem opnieuw op, tot 60 seconden.';

  @override
  String get voiceErrorQueue =>
      'Spraakinvoer is nu niet beschikbaar. Probeer het straks opnieuw.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used van $limit spraakinvoeren gebruikt deze maand';
  }

  @override
  String voiceListHint(int count) {
    return 'Je zin bevatte $count transacties. Tik op een transactie om die te corrigeren.';
  }

  @override
  String voiceConfirmAll(int count) {
    return '$count bevestigen';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transacties vastgelegd',
      one: 'Transactie vastgelegd',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Abonnement';

  @override
  String get plansTitle => 'Abonnementen';

  @override
  String get plansClose => 'Sluiten';

  @override
  String get plansBilling => 'Betaalwijze';

  @override
  String get plansMonthly => 'Maandelijks';

  @override
  String get plansYearly => 'Jaarlijks';

  @override
  String get plansFree => 'Gratis';

  @override
  String get plansPerMonth => 'per maand';

  @override
  String get plansPerYear => 'per jaar';

  @override
  String plansSaving(String pct) {
    return 'Je bespaart $pct %';
  }

  @override
  String get plansUnlimited => 'Onbeperkt';

  @override
  String get plansCash => 'Contant';

  @override
  String get plansIncluded => 'Inbegrepen';

  @override
  String get plansNotIncluded => 'Niet inbegrepen';

  @override
  String get plansCurrent => 'Je abonnement';

  @override
  String plansYourPlan(String name) {
    return 'Je abonnement: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used van $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Je hebt de limiet van je abonnement bereikt voor: $features';
  }

  @override
  String get plansFeature => 'Wat is inbegrepen';

  @override
  String plansChoose(String name) {
    return '$name kiezen';
  }

  @override
  String get plansSoon =>
      'Binnenkort kun je een abonnement in de app betalen. Voorlopig gebruikt iedereen het Gratis-abonnement.';

  @override
  String get plansKeepFree => 'Bij Gratis blijven';

  @override
  String get plansStatusTrial => 'Proefperiode';

  @override
  String get plansStatusGrace => 'Controleer je betaling';

  @override
  String get plansStatusOnHold =>
      'Betaling in behandeling: je hebt de limieten van het Gratis-abonnement';

  @override
  String categoriesMore(int count) {
    return 'Meer ($count)';
  }

  @override
  String get categoriesFewer => 'Minder';

  @override
  String get statusNotFoundCode => 'Fout 404';

  @override
  String get statusNotFoundTitle => 'Dit scherm bestaat niet';

  @override
  String get statusNotFoundBody =>
      'De link is misschien fout of het scherm is verplaatst.';

  @override
  String get statusNotFoundHome => 'Naar de Map';

  @override
  String get planLimitTitle => 'Je hebt de limiet van je abonnement bereikt';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used van $limit. Wissel van abonnement voor meer.';
  }

  @override
  String get planLimitSeePlans => 'Abonnementen bekijken';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Je hebt deze maand nog $left van $limit';
  }

  @override
  String plansChanged(String name) {
    return 'Klaar: je hebt nu het $name-abonnement';
  }

  @override
  String get plansNoCharge =>
      'Voorlopig geen kosten: de wijziging gaat meteen in en je kunt altijd terug.';

  @override
  String plansChooseFree(String name) {
    return 'Terug naar $name';
  }

  @override
  String get plansChangeError =>
      'We konden je abonnement niet wijzigen. Probeer het opnieuw.';

  @override
  String get plansDowngradeNote =>
      'Een kleiner abonnement verwijdert niets: wat je hebt blijft, maar je kunt niets nieuws aanmaken tot je binnen de limiet zit.';

  @override
  String get recurringCurrency => 'Valuta';

  @override
  String get recurringPayWith => 'Met welke rekening betaal je?';

  @override
  String get recurringPayPickAccount => 'Kies met welke rekening je betaalt';

  @override
  String get errorAccountInsufficient => 'De rekening heeft onvoldoende saldo';

  @override
  String get goalsErrorNameTaken => 'Je hebt al een doel met die naam';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ongelezen meldingen',
      one: '1 ongelezen melding',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Vervalt op $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Je hebt vandaag $count betalingen',
      one: 'Je hebt vandaag een betaling',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Betaal nu en kies de rekening: contant of kaart.';

  @override
  String get mapDuePay => 'Betalen';

  @override
  String get mapForecastVariable =>
      'Het trekt ook je dagelijkse uitgaven af, per maand:';

  @override
  String get voiceNotInPlanTitle =>
      'Spraakinvoer hoort bij de betaalde abonnementen';

  @override
  String get voiceNotInPlanBody =>
      'Met Premium spreek je je uitgaven en inkomsten in en MoneyMap legt ze voor je vast.';

  @override
  String get categoriesErrorEmoji =>
      'De categorienaam heeft geen emoji: het icoon herkent hem al';

  @override
  String recurringOverdue(String date) {
    return 'Vervallen op $date';
  }

  @override
  String get recurringDueToday => 'Vervalt vandaag';

  @override
  String recurringDueOn(String date) {
    return 'Vervalt op $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Wordt betaald na die van $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Je hebt al precies dezelfde: zelfde naam, bedrag en frequentie';

  @override
  String get onboardingCardBalanceRequired =>
      'Vul het saldo van de kaart in, ook als het 0 is';

  @override
  String mapThisMonth(String month) {
    return '$month · deze maand';
  }

  @override
  String get mapPastMonthNote =>
      'Wat er die maand binnenkwam, uitging en je spaarde. Safe to Spend en Te betalen gelden alleen voor de huidige maand.';

  @override
  String get mapPastMonthBalance => 'Saldo aan het einde';

  @override
  String mapPastMonthMovements(String month) {
    return 'Transacties van $month bekijken';
  }

  @override
  String get mapBackToNow => 'Terug naar deze maand';

  @override
  String get receiptTitle => 'Bon';

  @override
  String get receiptAttach => 'Foto van de bon toevoegen';

  @override
  String get receiptCamera => 'Foto maken';

  @override
  String get receiptGallery => 'Kiezen uit galerij';

  @override
  String get receiptReplace => 'Foto wijzigen';

  @override
  String get receiptRemove => 'Verwijderen';

  @override
  String get receiptAttached => 'Bon opgeslagen';

  @override
  String get receiptRemoved => 'Bon verwijderd';

  @override
  String get receiptLoadError =>
      'We konden de foto niet laden. Tik om het opnieuw te proberen.';

  @override
  String get receiptErrorInvalid =>
      'De foto moet JPEG, PNG of WebP zijn, tot 5 MB';

  @override
  String get receiptSemantics =>
      'Foto van de bon. Tik om hem groot te bekijken.';

  @override
  String get quickAddNeedBoth =>
      'Vul het bedrag in en kies een categorie om op te slaan';

  @override
  String get quickAddNeedAmount => 'Vul het bedrag in om op te slaan';

  @override
  String get quickAddNeedCategory => 'Kies een categorie om op te slaan';

  @override
  String get receiptAttachOptional => 'Bon toevoegen';

  @override
  String get receiptOptional => 'Optioneel';

  @override
  String get receiptAttachedLabel => 'Bon toegevoegd';

  @override
  String get receiptReminderTitle => 'Opslaan zonder bon?';

  @override
  String get receiptReminderBody =>
      'We raden aan een foto van de kassabon of factuur toe te voegen: zo heb je van elke uitgave een bewijs. Je kunt hem nu of later toevoegen, vanuit de uitgave.';

  @override
  String get receiptReminderSkip => 'Opslaan zonder bon';

  @override
  String get receiptReminderAttach => 'Bon toevoegen';

  @override
  String get receiptReminderDontShow => 'Niet meer tonen';

  @override
  String get agendaErrorNotFound =>
      'Het evenement is niet gevonden of is verwijderd.';

  @override
  String get agendaErrorValidation => 'De evenementgegevens zijn niet geldig.';

  @override
  String get agendaLoadError => 'De activiteit kon niet worden geladen.';

  @override
  String get agendaFormLoadError => 'Het evenement kon niet worden geladen.';

  @override
  String get agendaEventNotFound => 'Evenement niet gevonden';

  @override
  String get agendaDetailTitle => 'Activiteitsdetails';

  @override
  String get agendaNewTitle => 'Nieuwe activiteit';

  @override
  String get agendaEditTitle => 'Activiteit bewerken';

  @override
  String get agendaSettingsTitle => 'Agenda-instellingen';

  @override
  String get agendaSync => 'Synchronisatie';

  @override
  String get agendaSettingsTooltip => 'Instellingen';

  @override
  String get agendaFilters => 'Filters';

  @override
  String get agendaCreate => 'Activiteit maken';

  @override
  String get agendaSaveChanges => 'Wijzigingen opslaan';

  @override
  String get agendaSaving => 'Opslaan...';

  @override
  String get agendaDelete => 'Verwijderen';

  @override
  String get agendaEdit => 'Bewerken';

  @override
  String get agendaCancel => 'Annuleren';

  @override
  String get agendaSeeAll => 'Alles bekijken';

  @override
  String get agendaApplyFilters => 'Filters toepassen';

  @override
  String get agendaClearFilters => 'Wissen';

  @override
  String get agendaViewList => 'Lijst';

  @override
  String get agendaViewCalendar => 'Kalender';

  @override
  String get agendaViewDay => 'Dag';

  @override
  String get agendaFilterAll => 'Alles';

  @override
  String get agendaFilterActivities => 'Activiteiten';

  @override
  String get agendaFilterPayments => 'Betalingen';

  @override
  String get agendaBackToCalendar => 'Terug naar kalender';

  @override
  String get agendaEmptyTitle => 'Geen geplande evenementen';

  @override
  String get agendaEmptyBody =>
      'Tik op \"+\" om een nieuwe activiteit of herinnering te maken.';

  @override
  String get agendaPaymentsSection => 'Geplande vaste betalingen';

  @override
  String get agendaToday => 'Vandaag';

  @override
  String get agendaTomorrow => 'Morgen';

  @override
  String agendaNextDue(String date) {
    return 'Volgende vervaldatum: $date';
  }

  @override
  String get agendaPayment => 'Betaling';

  @override
  String get agendaUpcomingEvents => 'Aankomende evenementen';

  @override
  String get agendaNoUpcomingEvents => 'Geen aankomende evenementen.';

  @override
  String get agendaFieldDate => 'Datum';

  @override
  String get agendaFieldSchedule => 'Tijd';

  @override
  String get agendaFieldRecurrence => 'Herhaling';

  @override
  String get agendaFieldDescription => 'Beschrijving';

  @override
  String get agendaFieldFrom => 'Vanaf';

  @override
  String get agendaFieldUntil => 'Tot';

  @override
  String get agendaTitleLabel => 'Titel *';

  @override
  String get agendaTitleHint => 'Bijv. training, afspraak met klant';

  @override
  String get agendaTitleRequired => 'De titel is verplicht';

  @override
  String get agendaTitleMaxLength => 'Maximaal 120 tekens';

  @override
  String get agendaDescriptionLabel => 'Beschrijving (optioneel)';

  @override
  String get agendaDescriptionHint => 'Notities of details toevoegen...';

  @override
  String get agendaActivityTypeLabel => 'Activiteitstype';

  @override
  String get agendaRepeatLabel => 'Herhalen (optioneel)';

  @override
  String get agendaSchedulePayment => 'Betaling plannen';

  @override
  String get agendaRecurrenceNone => 'Herhaalt zich niet';

  @override
  String get agendaRecurrenceWeekly => 'Elke week';

  @override
  String get agendaRecurrenceMonthly => 'Elke maand';

  @override
  String get agendaRecurrenceYearly => 'Elk jaar';

  @override
  String get agendaReminderNone => 'Geen herinnering';

  @override
  String get agendaReminderAtEvent => 'Op het moment van het evenement';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minuten van tevoren';
  }

  @override
  String get agendaReminderHour => '1 uur van tevoren';

  @override
  String agendaReminderHours(int hours) {
    return '$hours uur van tevoren';
  }

  @override
  String get agendaReminderDay => '1 dag van tevoren';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Studeren';

  @override
  String get agendaWork => 'Werk';

  @override
  String get agendaMeeting => 'Vergadering';

  @override
  String get agendaAppointment => 'Afspraak';

  @override
  String get agendaPersonal => 'Persoonlijk';

  @override
  String get agendaOther => 'Anders';

  @override
  String get agendaDeleteTitle => 'Deze activiteit verwijderen?';

  @override
  String agendaDeleteBody(String title) {
    return 'Deze actie kan niet ongedaan worden gemaakt. Alle toekomstige voorkomens van \"$title\" worden verwijderd.';
  }

  @override
  String get agendaExternalCalendar => 'Externe kalender';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Binnenkort';

  @override
  String get agendaRemindersSection => 'Herinneringen';

  @override
  String get agendaRemindersTitle => 'Activiteitsherinneringen';

  @override
  String get agendaRemindersLead =>
      'Ontvang een melding voordat je activiteiten beginnen';

  @override
  String get agendaLeadTime => 'Voorafgaande tijd';

  @override
  String get agendaDefaultView => 'Standaardweergave';

  @override
  String get agendaViewListDay => 'Lijst gegroepeerd op dag';

  @override
  String get agendaViewCalendarMonth => 'Maandkalender';

  @override
  String get agendaSyncConnect => 'Koppel je kalender';

  @override
  String get agendaSyncBody =>
      'Synchroniseer je evenementen met externe kalenders om je activiteiten en financiën op één plek te zien.';

  @override
  String get agendaSyncPhase2 => 'Integratie in ontwikkeling (fase 2)';

  @override
  String get agendaActivity => 'Activiteit';

  @override
  String get agendaReminder => 'Herinnering';

  @override
  String get agendaCalendars => 'Kalenders';

  @override
  String get agendaMyCalendar => 'Mijn kalender';

  @override
  String get agendaErrorNetwork =>
      'Controleer je verbinding en probeer het opnieuw';
}
