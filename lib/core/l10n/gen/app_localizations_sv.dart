// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Tillbaka';

  @override
  String get commonComingSoon => 'Kommer snart';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Dolt belopp';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Ingen anslutning';

  @override
  String get errorUnknown => 'Något gick fel. Försök igen.';

  @override
  String get sessionExpired => 'Din session har gått ut. Logga in igen';

  @override
  String get registerTitle => 'Skapa konto';

  @override
  String get registerEmailTitle => 'Din e-post';

  @override
  String get registerEmailSubtitle => 'Vi skickar en länk för att bekräfta den';

  @override
  String get registerEmailInvalid => 'Kontrollera e-postadressen, något saknas';

  @override
  String get registerEmailTaken => 'Den här e-postadressen har redan ett konto';

  @override
  String get registerEmailTakenTitle => 'Du har redan ett konto';

  @override
  String get registerEmailTakenBody => 'Logga in med ditt lösenord';

  @override
  String get registerForgotPassword => 'Glömt lösenordet?';

  @override
  String get registerSendLink => 'Skicka länk';

  @override
  String get verifyEmailTitle => 'Kolla din e-post';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Länken går ut om $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Tryck på länken vi skickade till dig';

  @override
  String get verifyEmailContinue => 'Jag har bekräftat · Fortsätt';

  @override
  String get verifyEmailResend => 'Skicka länken igen';

  @override
  String verifyEmailResendIn(String time) {
    return 'Skicka igen om $time';
  }

  @override
  String get verifyEmailResent => 'Länken skickad igen';

  @override
  String get verifyEmailChange => 'Byt e-post';

  @override
  String get verifyEmailNotSeenTitle => 'Inte bekräftad än';

  @override
  String get verifyEmailNotSeenBody => 'Öppna länken från din e-post';

  @override
  String get verifyEmailExpiredTitle => 'Länken har gått ut';

  @override
  String get verifyEmailExpiredBody => 'Den gäller i 5 minuter. Be om en ny.';

  @override
  String get verifyEmailSendNew => 'Skicka ny länk';

  @override
  String get verifyEmailVerifiedTitle => 'E-post bekräftad';

  @override
  String get verifyEmailVerifiedBody => 'Nu kan du skapa ditt konto';

  @override
  String get verifyEmailVerifiedContinue => 'Fortsätt';

  @override
  String get verifyEmailRestart => 'Bekräfta din e-post igen';

  @override
  String get detailsTitle => 'Dina uppgifter';

  @override
  String get resetEmailTitle => 'Glömt lösenordet?';

  @override
  String get resetEmailSubtitle =>
      'Skriv din e-post så skickar vi en 6-siffrig kod för att skapa ett nytt';

  @override
  String get resetBackToLogin => 'Tillbaka till inloggningen';

  @override
  String resetExpiresIn(int minutes) {
    return 'Om din e-post har ett konto skickar vi en 6-siffrig kod. Den går ut om $minutes min';
  }

  @override
  String get resetSendCode => 'Skicka kod';

  @override
  String get resetCodeLabel => '6-siffrig kod';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Koden stämmer inte eller har gått ut. Be om en ny';

  @override
  String get resetVerifyCode => 'Verifiera kod';

  @override
  String get resetResendCode => 'Skicka koden igen';

  @override
  String get resetCodeResent => 'Koden skickad igen';

  @override
  String get resetDemoCode => 'Demoläge: koden är 123456';

  @override
  String get resetNewTitle => 'Skapa ditt nya lösenord';

  @override
  String get resetNewSubtitle =>
      'När du sparar loggas du ut från dina andra enheter';

  @override
  String get resetNewPasswordLabel => 'Nytt lösenord';

  @override
  String get resetSave => 'Spara lösenord';

  @override
  String get resetDoneTitle => 'Lösenordet är uppdaterat';

  @override
  String get resetDoneBody => 'Nu kan du logga in med ditt nya lösenord';

  @override
  String get resetSignIn => 'Logga in';

  @override
  String detailsEmailVerified(String email) {
    return '$email bekräftad';
  }

  @override
  String get registerFirstNameLabel => 'Förnamn';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Efternamn';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-post';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Lösenord';

  @override
  String get registerPasswordConfirmLabel => 'Bekräfta lösenord';

  @override
  String get registerPasswordsMatch => 'Lösenorden stämmer överens';

  @override
  String get registerPasswordsDontMatch => 'Lösenorden stämmer inte överens';

  @override
  String get passwordShow => 'Visa lösenord';

  @override
  String get passwordHide => 'Dölj lösenord';

  @override
  String get registerPasswordStrengthWeak => 'Svagt lösenord';

  @override
  String get registerPasswordStrengthFair => 'Godtagbart lösenord';

  @override
  String get registerPasswordStrengthGood => 'Starkt lösenord';

  @override
  String get registerPasswordStrengthStrong => 'Mycket starkt lösenord';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level av $total';
  }

  @override
  String get registerTermsPrefix => 'Jag godkänner ';

  @override
  String get registerTermsLink => 'villkoren';

  @override
  String get registerTermsMiddle => ' och ';

  @override
  String get registerPrivacyLink => 'integritetspolicyn';

  @override
  String get registerSubmit => 'Skapa konto';

  @override
  String get registerHaveAccount => 'Har du redan ett konto? ';

  @override
  String get registerSignIn => 'Logga in';

  @override
  String get registerErrorRequired => 'Det här fältet är obligatoriskt';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Använd minst $min tecken';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Villkoren har ändrats. Uppdatera appen för att godkänna dem';

  @override
  String get registerErrorVerificationExpired =>
      'Din bekräftelse har gått ut. Be om en ny länk';

  @override
  String get registerErrorEmailNotVerified =>
      'Vi ser inte din e-post som bekräftad än';

  @override
  String get placeholderQuickAddTitle => 'Registrera';

  @override
  String get placeholderSettingsTitle => 'Inställningar';

  @override
  String get placeholderNoticesTitle => 'Aviseringar';

  @override
  String get placeholderAccountsTitle => 'Konton';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Transaktioner';

  @override
  String get navGoals => 'Mål';

  @override
  String get navScenarios => 'Scenarier';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Registrera transaktion';

  @override
  String get navMain => 'Start';

  @override
  String get mapProfile => 'Profil och inställningar';

  @override
  String get mapNotices => 'Aviseringar';

  @override
  String get mapShowAmounts => 'Visa belopp';

  @override
  String get mapHideAmounts => 'Dölj belopp';

  @override
  String get mapCurrencies => 'Valuta';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'totalt';

  @override
  String get mapIncome => 'Inkomster';

  @override
  String get mapExpenses => 'Utgifter';

  @override
  String get mapPayables => 'Att betala';

  @override
  String get mapOpenBreakdown => 'Se var Safe to Spend kommer ifrån';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Enligt plan · $days dagar kvar',
      one: 'Enligt plan · 1 dag kvar',
      zero: 'Enligt plan · sista dagen',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar kvar',
      one: '1 dag kvar',
      zero: 'Periodens sista dag',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Huvudvaluta';

  @override
  String get mapEstimate => 'Uppskattning baserad på dina uppgifter';

  @override
  String get mapNegative =>
      'Dina åtaganden den här perioden är större än ditt tillgängliga saldo';

  @override
  String get mapError => 'Vi kunde inte beräkna din Safe to Spend';

  @override
  String get mapRetry => 'Försök igen';

  @override
  String get mapEmptyTitle => 'Din karta är tom';

  @override
  String get mapEmptyBody =>
      'Lägg till din inkomst för att se hur mycket du kan spendera';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Tillbaka';

  @override
  String get safeToSpendBalance => 'Aktuellt saldo';

  @override
  String get safeToSpendRecurring => 'Fasta betalningar';

  @override
  String get safeToSpendPlannedSavings => 'Planerat sparande';

  @override
  String get safeToSpendGoals => 'Insättningar till mål';

  @override
  String get safeToSpendFree => 'Fritt';

  @override
  String get safeToSpendEditSavings => 'Ändra planerat sparande';

  @override
  String get safeToSpendDefineSavings => 'Ange';

  @override
  String get safeToSpendChart =>
      'Aktuellt saldo minus obetalda fasta betalningar, planerat sparande och insättningar till mål: det som blir kvar';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Period $start–$end';
  }

  @override
  String get mapCash => 'Kontanter';

  @override
  String get mapCard => 'Kort';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count till',
      one: '+1 till',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Visa alla konton';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Kort •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Gör klart din karta';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done av $total';
  }

  @override
  String get mapSetupIncome => 'Lägg till din inkomst';

  @override
  String get mapSetupFixedExpenses => 'Lägg till fasta utgifter';

  @override
  String get mapSetupFirstExpense => 'Registrera din första utgift';

  @override
  String get mapSetupDone => 'Klart';

  @override
  String get mapBudgetsTitle => 'Budgetar';

  @override
  String get mapBudgetsEmpty =>
      'Sätt en månadsgräns för en kategori och se i vilken takt du spenderar.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % använt';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Behov';

  @override
  String get mapFlowLifestyle => 'Livsstil';

  @override
  String get mapFlowGoals => 'Mål';

  @override
  String get mapFlowAvailable => 'Tillgängligt';

  @override
  String get mapAllCurrencies => 'Alla';

  @override
  String get mapAllNote => 'Varje valuta för sig, utan att lägga ihop dem';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · huvud';
  }

  @override
  String get mapNoAccounts =>
      'Lägg till ett konto för att se hur mycket du kan spendera';

  @override
  String get loginLogoLabel => 'MoneyMaps logotyp';

  @override
  String get loginEmailLabel => 'E-post';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Lösenord';

  @override
  String get loginSubmit => 'Logga in';

  @override
  String get loginOrContinueWith => 'eller fortsätt med';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Fortsätt med Google';

  @override
  String get loginAppleSemantics => 'Fortsätt med Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Det gick inte att öppna Google på den här telefonen';

  @override
  String get loginErrorGoogle =>
      'Google bekräftade inte ditt konto. Försök igen';

  @override
  String get loginErrorAppleUnavailable =>
      'Det gick inte att öppna Apple på den här telefonen';

  @override
  String get loginErrorApple => 'Apple bekräftade inte ditt konto. Försök igen';

  @override
  String get profileTitle => 'Gör klart din profil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Det har gått för lång tid. Logga in med $provider igen';
  }

  @override
  String get profileErrorEmailRequired =>
      'Skriv din e-post för att skapa kontot';

  @override
  String get loginNewHere => 'Ny här? ';

  @override
  String get loginCreateAccount => 'Skapa konto';

  @override
  String get loginErrorInvalidCredentials => 'Fel e-post eller lösenord';

  @override
  String get loginErrorRateLimited =>
      'För många försök. Vänta en stund och försök igen';

  @override
  String onboardingStep(int step, int total) {
    return 'Steg $step av $total';
  }

  @override
  String get onboardingLoadError => 'Vi kunde inte läsa in dina uppgifter';

  @override
  String get onboardingRetry => 'Försök igen';

  @override
  String get onboardingContinue => 'Fortsätt';

  @override
  String get onboardingErrorPlanLimit =>
      'Din plan tillåter inte fler kort. Du kan lägga till det senare under Planer';

  @override
  String get onboardingErrorCurrency =>
      'Den valutan är inte tillgänglig. Välj en annan';

  @override
  String get onboardingErrorCategory =>
      'Vi hittade inte kategorin. Du kan lägga till den senare';

  @override
  String get onboardingCountryTitle => 'Vilket land bor du i?';

  @override
  String get onboardingCountrySubtitle =>
      'Utifrån ditt land föreslår vi valuta och banker';

  @override
  String get onboardingCountrySearch => 'Sök land';

  @override
  String get onboardingCountryEmpty => 'Vi hittade inte det landet';

  @override
  String get onboardingSuggestedCurrency => 'Föreslagen valuta';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banker',
      one: '1 bank',
      zero: 'Inga banker',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Välj din huvudvaluta';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Förslag för $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Ändra';

  @override
  String get onboardingCurrencySuggestedBadge => 'FÖRESLAGEN';

  @override
  String get onboardingCurrencyFreePlan =>
      'Med Gratis-planen använder du 1 valuta.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Visa alla $count valutor';
  }

  @override
  String get onboardingCurrencySeeLess => 'Visa färre';

  @override
  String get onboardingCurrencyNoConversion =>
      'Du kan ha konton i andra valutor. MoneyMap växlar inte mellan dem';

  @override
  String get onboardingAccountsTitle => 'Var finns dina pengar?';

  @override
  String get onboardingAccountsSubtitle =>
      'Dina kontanter och korten du använder';

  @override
  String get onboardingCash => 'Kontanter';

  @override
  String onboardingCashLabel(String currency) {
    return 'Kontantsaldo i $currency';
  }

  @override
  String get onboardingCards => 'Dina kort';

  @override
  String get onboardingCardsFreeChip => 'Gratis · 1 kort';

  @override
  String get onboardingBankSearch => 'Sök bank eller plånbok';

  @override
  String get onboardingBankCustom => 'Eget';

  @override
  String get onboardingErrorAmount =>
      'Kontrollera beloppet: det har fler decimaler än valutan använder';

  @override
  String get onboardingErrorValidation =>
      'Kontrollera uppgifterna och försök igen';

  @override
  String get onboardingErrorIncomplete => 'Ett steg saknas: vi tar dig dit';

  @override
  String get onboardingBankOthers => 'Övriga';

  @override
  String get onboardingBankAllTitle => 'Banker och plånböcker';

  @override
  String get onboardingCardSaved => 'Kortet har lagts till';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Kort från $bank som slutar på $last4 har lagts till';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Gratis-planen: 1 kort från 1 institut. Se planerna för fler';

  @override
  String get onboardingCardBankName => 'Bank eller plånbok';

  @override
  String get onboardingCardLast4 => 'Sista 4 siffrorna';

  @override
  String get onboardingCardLast4Invalid => 'Det är 4 siffror';

  @override
  String get onboardingCardLast4Required => 'Skriv de sista 4 siffrorna';

  @override
  String get onboardingCardBalance => 'Aktuellt saldo';

  @override
  String get onboardingCardTitle => 'Ditt kort';

  @override
  String get onboardingCustomCardTitle => 'Eget kort';

  @override
  String get onboardingCardEntity => 'Institut';

  @override
  String get onboardingCardWriteManual => 'Skriv själv';

  @override
  String get onboardingCardFromCatalog => 'Välj i listan';

  @override
  String get onboardingCardChange => 'Ändra';

  @override
  String get onboardingCardDefaultBank => 'Min bank';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Spara kort';

  @override
  String get onboardingCashOnly => 'Bara kontanter tills vidare';

  @override
  String get onboardingPeriodTitle => 'Hur ofta planerar du?';

  @override
  String get onboardingPeriodSubtitle =>
      'Så räknar vi ut hur mycket du har kvar varje period';

  @override
  String get onboardingPeriodWeekly => 'Varje vecka';

  @override
  String get onboardingPeriodWeeklyDetail => 'Varje måndag';

  @override
  String get onboardingPeriodSemiMonthly => 'Varannan vecka';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Den 1:a och 15:e';

  @override
  String get onboardingPeriodMonthly => 'Varje månad';

  @override
  String get onboardingPeriodMonthlyDetail => 'Den 1:a varje månad';

  @override
  String get onboardingSkipIncomeAndExpenses =>
      'Hoppa över inkomst och utgifter';

  @override
  String onboardingCardName(String bank) {
    return 'Kort $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Totalt tillgängligt';

  @override
  String get onboardingIncomeTitle => 'Hur mycket får du per månad?';

  @override
  String get onboardingOptional => 'Valfritt. Du kan lägga till det senare.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Månadsinkomst i $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Varje månad';

  @override
  String get onboardingIncomeOther => 'Annan inkomst';

  @override
  String get onboardingIncomeFallback => 'Månadsinkomst';

  @override
  String get onboardingExpensesTitle => 'Dina fasta utgifter per månad';

  @override
  String get onboardingExpensesSubtitle =>
      'Valfritt. Du kan lägga till dem senare.';

  @override
  String get onboardingExpenseAdd => 'Lägg till fast utgift';

  @override
  String get onboardingExpenseName => 'Utgiftens namn';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Belopp för $name';
  }

  @override
  String get onboardingExpenseFallback => 'Fast utgift';

  @override
  String get onboardingCommittedMonth => 'Bundet per månad';

  @override
  String get onboardingSeeMoneyMap => 'Visa min MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Inkomster';

  @override
  String get onboardingCommitted => 'Bundet';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Mål senare';

  @override
  String get onboardingBudgetsLater => 'Budgetar senare';

  @override
  String get onboardingFirstExpense => 'Registrera min första utgift';

  @override
  String get onboardingGoToMap => 'Till Map';

  @override
  String get onboardingAmountInvalid => 'Kontrollera beloppet';

  @override
  String get onboardingAmountTooLarge => 'Beloppet är för stort';

  @override
  String get onboardingAmountZero => 'Skriv ett belopp större än 0';

  @override
  String get onboardingCardNameRequired =>
      'Skriv namnet på banken eller plånboken';

  @override
  String get onboardingExpenseNameRequired => 'Ge utgiften ett namn';

  @override
  String get onboardingNameTooLong => 'Det är för långt';

  @override
  String get nameNeedsText =>
      'Använd bokstäver eller siffror i namnet, inte bara symboler eller emojier';

  @override
  String get onboardingClearSearch => 'Rensa sökningen';

  @override
  String get commonRetry => 'Försök igen';

  @override
  String get placeholderPlansTitle => 'Planer';

  @override
  String get accountsTitle => 'Konton';

  @override
  String get accountsNew => 'Nytt konto';

  @override
  String get accountsNewTitle => 'Nytt konto';

  @override
  String get accountsEditTitle => 'Ändra konto';

  @override
  String get accountsEmpty =>
      'Du har inga konton än. Lägg till dina kontanter eller ditt kort för att komma igång.';

  @override
  String get accountsNotFound => 'Vi hittade inte det här kontot.';

  @override
  String get accountsDefault => 'Standard';

  @override
  String get accountsTypeLabel => 'Kontotyp';

  @override
  String get accountsTypeCash => 'Kontanter';

  @override
  String get accountsTypeCard => 'Kort';

  @override
  String get accountsName => 'Namn';

  @override
  String get accountsNameHintCash => 'Kontanter';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Aktuellt saldo';

  @override
  String get accountsCurrency => 'Valuta';

  @override
  String get accountsCurrencyHint =>
      'Valutan kan bara ändras så länge kontot inte har några transaktioner.';

  @override
  String get accountsCurrencySearch => 'Sök på kod eller namn';

  @override
  String get accountsCurrencyNoMatch => 'Ingen valuta med det namnet';

  @override
  String get accountsMyCurrencies => 'Mina valutor';

  @override
  String get accountsOtherCurrencies => 'Andra valutor';

  @override
  String get accountsMainCurrency => 'Huvudvaluta';

  @override
  String get accountsLast4 => 'Sista 4';

  @override
  String get accountsBank => 'Finansinstitut';

  @override
  String get accountsBankHint => 'Välj din bank';

  @override
  String get accountsSave => 'Spara';

  @override
  String get accountsSeePlans => 'Se planer';

  @override
  String get accountsCreateAnother => 'Skapa ett till konto';

  @override
  String get accountsErrorNameEmpty => 'Ge kontot ett namn';

  @override
  String get accountsErrorNameTooLong => 'Det är för långt';

  @override
  String get accountsErrorLast4 => 'Skriv de sista 4 siffrorna';

  @override
  String get accountsErrorBank => 'Välj finansinstitut';

  @override
  String get accountsErrorAmount => 'Kontrollera beloppet';

  @override
  String get accountsErrorPlanLimit => 'Din plan tillåter inte fler kort';

  @override
  String get accountsErrorNameTaken => 'Du har redan ett konto med det namnet';

  @override
  String get accountsErrorCurrencyLocked =>
      'Det här kontot har redan transaktioner: valutan kan inte ändras. Skapa ett annat konto i den valutan.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Den valutan är inte längre tillgänglig';

  @override
  String get accountsErrorValidation => 'Kontrollera kontouppgifterna';

  @override
  String get quickAddTitle => 'Registrera';

  @override
  String get quickAddKind => 'Typ av transaktion';

  @override
  String get quickAddExpense => 'Utgift';

  @override
  String get quickAddIncome => 'Inkomst';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Belopp: $amount';
  }

  @override
  String get quickAddCategory => 'Kategori';

  @override
  String get quickAddMoreCategories => 'Fler';

  @override
  String get quickAddKeypad => 'Siffertangentbord';

  @override
  String get quickAddComma => 'Decimalkomma';

  @override
  String get quickAddDelete => 'Radera';

  @override
  String get quickAddToday => 'I dag';

  @override
  String get quickAddSave => 'Spara';

  @override
  String get quickAddDescription => 'Beskrivning (valfritt)';

  @override
  String get quickAddDescriptionHint => 'T.ex.: Lunch med teamet';

  @override
  String get descriptionTooLong => 'Beskrivningen får vara högst 200 tecken';

  @override
  String get quickAddSavedExpense => 'Utgiften är registrerad';

  @override
  String get quickAddSavedIncome => 'Inkomsten är registrerad';

  @override
  String get quickAddReceiptFailed =>
      'Utgiften är registrerad, men kvittot kunde inte laddas upp. Bifoga det från utgiften.';

  @override
  String get quickAddNoAccounts =>
      'Skapa först ett konto för att registrera en transaktion.';

  @override
  String get quickAddErrorNetwork =>
      'Ingen anslutning. Dina uppgifter finns kvar: tryck på Spara för att försöka igen.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Det beloppet är inte i kontots valuta';

  @override
  String get movementsEmpty =>
      'Du har inte registrerat några transaktioner än. Tryck på + för den första.';

  @override
  String get movementsNoMatch => 'Inga transaktioner med det här filtret.';

  @override
  String get movementsToday => 'I dag';

  @override
  String get movementsYesterday => 'I går';

  @override
  String get movementsMore => 'Visa fler';

  @override
  String get movementsLoading => 'Läser in…';

  @override
  String get movementsAll => 'Allt';

  @override
  String get movementsExpenses => 'Utgifter';

  @override
  String get movementsIncomes => 'Inkomster';

  @override
  String get movementsTransfers => 'Överföringar';

  @override
  String get movementsGoals => 'Mål';

  @override
  String movementsGoalContribution(String goal) {
    return 'Insättning till $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Uttag från $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Inga insättningar eller uttag för mål med de här filtren.';

  @override
  String get movementsAccountFilter => 'Filtrera på konto';

  @override
  String get movementsAllAccounts => 'Alla konton';

  @override
  String get movementsTransfer => 'Överföring';

  @override
  String get movementsNoCategory => 'Utan kategori';

  @override
  String get movementTitle => 'Transaktion';

  @override
  String get movementNotFound => 'Vi hittade inte den här transaktionen.';

  @override
  String get movementAccount => 'Konto';

  @override
  String get movementOtherCurrency =>
      'Vill du använda en annan valuta? Ta bort transaktionen och registrera den på ett konto i den valutan.';

  @override
  String get movementDate => 'Datum';

  @override
  String get movementDescription => 'Beskrivning';

  @override
  String get movementDescriptionText =>
      'Beskrivningen behöver bokstäver eller siffror, inte bara symboler eller emojier';

  @override
  String get movementAmount => 'Belopp';

  @override
  String get movementSave => 'Spara ändringar';

  @override
  String get movementDelete => 'Ta bort transaktion';

  @override
  String get movementDeleteTitle => 'Ta bort den här transaktionen?';

  @override
  String get movementDeleteBody => 'Beloppet går tillbaka till kontots saldo.';

  @override
  String get movementDeleteCancel => 'Avbryt';

  @override
  String get movementDeleteConfirm => 'Ta bort';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Inkomster';

  @override
  String get moneyFlowNeeds => 'Behov';

  @override
  String get moneyFlowLifestyle => 'Livsstil';

  @override
  String get moneyFlowGoals => 'Mål';

  @override
  String get moneyFlowAvailable => 'Tillgängligt';

  @override
  String get moneyFlowNoAccounts =>
      'Skapa ett konto för att se vart dina pengar tar vägen.';

  @override
  String get moneyFlowNoCategories =>
      'Inga utgifter i den här gruppen under perioden.';

  @override
  String get moneyFlowMonth => 'Månad';

  @override
  String get goalsNew => 'Nytt mål';

  @override
  String get goalsNewTitle => 'Nytt mål';

  @override
  String get goalsEditTitle => 'Ändra mål';

  @override
  String get goalsEmpty =>
      'Du har inga mål än. Skapa det första och se hur ditt sparande växer.';

  @override
  String get goalsNotFound => 'Vi hittade inte det här målet.';

  @override
  String get goalsAchieved => 'Uppnått';

  @override
  String get goalsPaused => 'Pausat';

  @override
  String goalsProgress(int percent) {
    return '$percent procent klart';
  }

  @override
  String get goalsPriority => 'Prioritet';

  @override
  String get goalsPriority1 => 'Mycket hög';

  @override
  String get goalsPriority2 => 'Hög';

  @override
  String get goalsPriority3 => 'Medel';

  @override
  String get goalsPriority4 => 'Låg';

  @override
  String get goalsPriority5 => 'Mycket låg';

  @override
  String get goalsName => 'Namn';

  @override
  String get goalsNameHint => 'Buffert';

  @override
  String get goalsTarget => 'Målbelopp';

  @override
  String get goalsDate => 'Måldatum';

  @override
  String get goalsNoDate => 'Inget datum';

  @override
  String get goalsCreate => 'Skapa mål';

  @override
  String get goalsSave => 'Spara ändringar';

  @override
  String get goalsErrorName => 'Ge målet ett namn';

  @override
  String get goalsErrorPlanLimit => 'Din plan tillåter inte fler aktiva mål';

  @override
  String get goalsOf => 'av';

  @override
  String get goalsContribute => 'Sätt in';

  @override
  String goalsContributeTo(String name) {
    return 'Sätt in på $name';
  }

  @override
  String get goalsWithdraw => 'Ta ut';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Ta ut från $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Sparat i målet';

  @override
  String get goalsWithdrawTo => 'Till vilket konto går pengarna tillbaka?';

  @override
  String get goalsContributeFrom => 'Från vilket konto tas pengarna?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Du har inget konto i $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Du kan inte ta ut mer än vad som finns i målet';

  @override
  String get goalsErrorAccountBalance => 'Kontot har inte tillräckligt saldo';

  @override
  String get goalsContributeRemaining => 'Kvar till målet';

  @override
  String get goalsContributeComplete => 'Slutför målet';

  @override
  String get goalsErrorExceedsRemaining =>
      'Målet behöver bara det som återstår: du kan inte sätta in mer';

  @override
  String get goalsErrorClosed =>
      'Det här målet är redan uppnått eller arkiverat: det tar inte emot fler insättningar';

  @override
  String get goalsErrorCurrency => 'Kontot måste vara i målets valuta';

  @override
  String get goalsDelete => 'Ta bort mål';

  @override
  String goalsDeleteTitle(String name) {
    return 'Ta bort $name?';
  }

  @override
  String get goalsDeleteBody => 'Målet och dess insättningar tas bort.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Det här målet har $amount sparat';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Välj vilket konto pengarna ska tillbaka till innan du tar bort det.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Ta ut och ta bort';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Du har inget konto i $currency. Skapa ett för att få tillbaka pengarna.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Det här målet har pengar. Ta ut dem till ett konto innan du tar bort det.';

  @override
  String get loginBiometric => 'Ansikte eller fingeravtryck';

  @override
  String get unlockOfferTitle =>
      'Vill du logga in med ansikte eller fingeravtryck nästa gång?';

  @override
  String get unlockOfferBody =>
      'Din telefon kontrollerar att det är du. MoneyMap ser eller sparar aldrig dina biometriska uppgifter.';

  @override
  String get unlockOfferEnableFace => 'Aktivera ansikte';

  @override
  String get unlockOfferEnableFingerprint => 'Aktivera fingeravtryck';

  @override
  String get unlockOfferLater => 'Inte nu';

  @override
  String unlockHello(String name) {
    return 'Hej, $name';
  }

  @override
  String get unlockHelloAlone => 'Hej';

  @override
  String get unlockPrivacy =>
      'Bekräftat av din telefon · vi sparar ingen biometri';

  @override
  String get unlockReason => 'Öppna din MoneyMap-session';

  @override
  String get unlockUseFace => 'Använd ansikte';

  @override
  String get unlockUseFingerprint => 'Använd fingeravtryck';

  @override
  String get unlockPassword => 'Lösenord';

  @override
  String get settingsLogout => 'Logga ut';

  @override
  String get settingsLogoutTitle => 'Logga ut?';

  @override
  String get settingsLogoutBody =>
      'För att logga in igen på den här telefonen behöver du ditt lösenord. Upplåsning med ansikte eller fingeravtryck stängs av.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Vad kostar det?';

  @override
  String get affordCategory => 'Kategori';

  @override
  String get affordNoCategory => 'Utan kategori';

  @override
  String get affordAnalyze => 'Analysera';

  @override
  String get affordYesTitle => 'Det har du råd med';

  @override
  String affordYesLeft(String amount) {
    return 'Du skulle ha $amount kvar efter allt';
  }

  @override
  String get affordNotYetTitle => 'Inte än';

  @override
  String affordNotYetMissing(String amount) {
    return 'Det fattas $amount';
  }

  @override
  String get affordAvailable => 'Tillgängligt för det här köpet';

  @override
  String get affordBalance => 'Saldo i dag';

  @override
  String get affordPending => 'Att betala';

  @override
  String get affordPlannedSavings => 'Planerat sparande';

  @override
  String get affordGoalContributions => 'Mål';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Inkomster som ännu inte kommit';

  @override
  String get affordVariableLeft => 'Kvarvarande rörliga utgifter';

  @override
  String get affordBreakdownNote =>
      'Vi drar bara av de rörliga utgifterna för periodens återstående dagar.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månader senare',
      one: '1 månad senare',
      zero: 'Ingen försening',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Ingen spartakt';

  @override
  String affordNotYetWhen(String month) {
    return 'Du kan köpa det i $month';
  }

  @override
  String get affordCurveToday => 'I dag';

  @override
  String get affordCurveSavings => 'Ditt sparande';

  @override
  String get affordCurvePrice => 'Pris';

  @override
  String get affordCurveNote =>
      'Kurvan börjar i det tillgängliga, inte i saldot: den räknar redan med lönen som ännu inte kommit.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Ditt sparande växer med $surplus per månad och når $amount i $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Med dina nuvarande inkomster och utgifter går det inte ihop. Justera dina återkommande poster eller ditt sparande för att se ett datum.';

  @override
  String get affordGoalsInfo => 'Om du betalade med dina mål:';

  @override
  String get affordLimitedHistory =>
      'Det finns inga hela månader i historiken än: de rörliga utgifterna uppskattas utifrån innevarande månad.';

  @override
  String get affordMonthly => 'Per månad';

  @override
  String affordPeriod(String start, String end) {
    return '$start–$end';
  }

  @override
  String get affordMonthlyIncome => 'Inkomster';

  @override
  String get affordMonthlyExpenses => 'Utgifter';

  @override
  String get affordMonthlyGoals => 'Mål';

  @override
  String get affordMonthlySavings => 'Sparande';

  @override
  String get affordMonthlySurplus => 'Du har kvar';

  @override
  String get affordEstimate => 'Det är en uppskattning, inte ett råd.';

  @override
  String get affordEmpty =>
      'Skriv priset och tryck på Analysera för att se om du har råd efter inkomster och utgifter. Inget sparas.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Din första Money Story kommer när månaden är avslutad.';

  @override
  String get storyFirstMonth =>
      'Det är din första månad i den här valutan: det finns ingen tidigare månad att jämföra med än.';

  @override
  String get storyRate => 'sparat';

  @override
  String storyRateLabel(String rate) {
    return 'Du sparade $rate av det som kom in';
  }

  @override
  String get storyIncome => 'Du tjänade';

  @override
  String get storyExpense => 'Du spenderade';

  @override
  String get storySavings => 'Du sparade';

  @override
  String get storyDeficit => 'Du spenderade för mycket';

  @override
  String get storyMapEntry => 'Så gick förra månaden';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Sparande';

  @override
  String get storySame => '= samma';

  @override
  String storyTopBefore(String category) {
    return 'Största utgiften förra månaden · $category';
  }

  @override
  String get storyGoalsBefore => 'Insättningar till mål förra månaden';

  @override
  String storySummary(String month, String income, String expense) {
    return 'I $month kom $income in och $expense gick ut.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Du sparade $savings: $rate % av det som kom in.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Det gick ut $deficit mer än det kom in. Här är något du kanske vill titta på.';
  }

  @override
  String get storyBalanced => 'Det gick ut lika mycket som det kom in.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Din största utgift var $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Du satte in $amount på dina mål.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Det kom in $difference mer än i $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Det kom in $difference mindre än i $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Det kom in lika mycket som i $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Du sparade $difference mer än i $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Du sparade $difference mindre än i $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Du sparade lika mycket som i $month.';
  }

  @override
  String get settingsPersonalization => 'Anpassning';

  @override
  String get settingsCategories => 'Kategorier';

  @override
  String get settingsBiometric => 'Ansikte eller fingeravtryck';

  @override
  String get settingsPassword => 'Lösenord';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsSaveFailed => 'Vi kunde inte spara ändringen. Försök igen';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Som telefonen';

  @override
  String get settingsThemeLight => 'Ljust';

  @override
  String get settingsThemeDark => 'Mörkt';

  @override
  String get settingsAccent => 'Accentfärg';

  @override
  String get settingsPrivateMode => 'Öppna med dolda belopp';

  @override
  String get settingsPrivateModeHint =>
      '\"•••\" visas tills du trycker på ögat';

  @override
  String get settingsWeekStart => 'Veckan börjar på';

  @override
  String get settingsWeekMonday => 'Måndag';

  @override
  String get settingsWeekSunday => 'Söndag';

  @override
  String get settingsWeekStartHint =>
      'Välj vilken dag din vecka börjar. Används i kalendrar och veckosammanfattningar.';

  @override
  String get settingsLanguage => 'Språk';

  @override
  String get settingsLanguageHint =>
      'Gäller direkt. Med \"System\" används telefonens språk.';

  @override
  String get settingsLanguageOnly => 'Just nu finns MoneyMap bara på spanska.';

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
  String get profileFirstName => 'Förnamn';

  @override
  String get profileLastName => 'Efternamn';

  @override
  String get profileDisplayName => 'Vad vill du att vi kallar dig?';

  @override
  String get profileEmail => 'E-post';

  @override
  String get profileCountry => 'Land';

  @override
  String get profileCity => 'Stad';

  @override
  String get profileOccupation => 'Sysselsättning';

  @override
  String get profileRequired => 'Den här uppgiften är obligatorisk';

  @override
  String get profileSave => 'Spara';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationEmployee => 'Anställd';

  @override
  String get occupationSelfEmployed => 'Egenföretagare';

  @override
  String get occupationEntrepreneur => 'Företagare';

  @override
  String get occupationUnemployed => 'Arbetssökande';

  @override
  String get occupationRetired => 'Pensionär';

  @override
  String get occupationOther => 'Annat';

  @override
  String get categoriesNew => 'Ny kategori';

  @override
  String get categoriesEdit => 'Ändra kategori';

  @override
  String get categoriesExpenses => 'Utgifter';

  @override
  String get categoriesIncomes => 'Inkomster';

  @override
  String get categoriesExpense => 'Utgift';

  @override
  String get categoriesIncome => 'Inkomst';

  @override
  String get categoriesName => 'Namn';

  @override
  String get categoriesIcon => 'Ikon';

  @override
  String get categoriesColor => 'Färg';

  @override
  String get categoriesDelete => 'Ta bort kategori';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Ta bort $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Transaktionerna försvinner inte: de hamnar under \"Utan kategori\".';

  @override
  String get categoriesErrorNameTaken =>
      'Du har redan en kategori med det namnet';

  @override
  String get categoriesErrorTypeInUse =>
      'Den har redan transaktioner: den kan inte byta från utgift till inkomst eller tvärtom';

  @override
  String get categoriesErrorInUse =>
      'En fast utgift eller inkomst använder den. Byt kategori där och försök igen';

  @override
  String get settingsDeleteAccount => 'Radera konto';

  @override
  String get deleteAccountTitle => 'Radera konto';

  @override
  String get deleteAccountLead =>
      'Ditt konto och alla dina uppgifter (konton, transaktioner, mål och inställningar) raderas om 30 dagar.';

  @override
  String get deleteAccountCancelHint =>
      'Om du loggar in igen före det datumet avbryts raderingen.';

  @override
  String get deleteAccountSessions => 'Du loggas ut från alla dina enheter.';

  @override
  String get deleteAccountPasswordLabel => 'Bekräfta med ditt lösenord';

  @override
  String get deleteAccountConfirm => 'Radera mitt konto';

  @override
  String get deleteAccountOr => 'eller bekräfta med';

  @override
  String get deleteAccountGoogleSemantics => 'Bekräfta med Google';

  @override
  String get deleteAccountAppleSemantics => 'Bekräfta med Apple';

  @override
  String get deleteAccountWrongPassword => 'Lösenordet stämmer inte';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Ditt konto raderas den $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Om du ångrar dig loggar du in före det datumet så avbryts raderingen.';

  @override
  String get deleteAccountDoneOk => 'Jag förstår';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Tidsperiod';

  @override
  String forecastDays(int days) {
    return '$days d';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days dagar';
  }

  @override
  String get forecastToday => 'I dag';

  @override
  String forecastOnDate(String date) {
    return 'Den $date har du';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount jämfört med i dag';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Prognostiserat saldo: i dag $today, $d30 om 30 dagar, $d60 om 60 och $d90 om 90';
  }

  @override
  String get forecastAssumptionsTitle => 'VAR DET KOMMER IFRÅN';

  @override
  String get forecastEvery30 => 'VAR 30:E DAG';

  @override
  String get forecastRowBalance => 'Du har i dag';

  @override
  String get forecastRowBalanceSub => 'Saldo på dina konton';

  @override
  String get forecastRowIncome => 'Fasta inkomster';

  @override
  String get forecastRowIncomeSub => 'De som förfaller inom 30 dagar';

  @override
  String get forecastRowExpenses => 'Fasta betalningar';

  @override
  String get forecastRowExpensesSub => 'De som förfaller inom 30 dagar';

  @override
  String get forecastRowGoals => 'Mål';

  @override
  String get forecastRowGoalsSub => 'Det du lägger undan varje månad';

  @override
  String get forecastRowVariable => 'Vardag';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Snittet för dina senaste $count månader',
      one: 'Snittet för din senaste månad',
      zero: 'Månaden hittills, omräknad till 30 dagar',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Uppskattning utifrån dina snitt · inte en rekommendation';

  @override
  String forecastGoesNegative(String date) {
    return 'I den här takten skulle ditt saldo gå under noll runt den $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Du har lite historik än: uppskattningen blir bättre med fler transaktioner.';

  @override
  String get forecastNoAccounts =>
      'Lägg till ett konto för att se hur ditt saldo utvecklas.';

  @override
  String mapForecastTitle(String date) {
    return 'Om 30 dagar · $date';
  }

  @override
  String get mapForecastToday => 'Du har i dag';

  @override
  String get mapForecastIncome => 'Kommer in';

  @override
  String get mapForecastExpenses => 'Fasta betalningar';

  @override
  String get mapForecastOpen => 'Öppna Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Period';

  @override
  String get whatIfPeriodMonth => 'Månad';

  @override
  String get whatIfPeriodSemiMonthly => 'Halvmånad';

  @override
  String get whatIfPeriodWeekly => 'Vecka';

  @override
  String get whatIfCurrency => 'Valuta';

  @override
  String get whatIfSource => 'Var kommer det ifrån?';

  @override
  String get whatIfAllAccounts => 'Alla konton';

  @override
  String get whatIfTotal => 'Periodens summa';

  @override
  String whatIfRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get whatIfGeneral => 'Hur det går överlag';

  @override
  String whatIfToday(String amount) {
    return 'I dag $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount jämfört med verkligt';
  }

  @override
  String get whatIfReset => 'Återställ';

  @override
  String get whatIfExpensesTitle => 'Utgifter';

  @override
  String get whatIfIncomeTitle => 'Inkomster';

  @override
  String get whatIfOtherExpenses => 'Övriga utgifter';

  @override
  String get whatIfOtherIncome => 'Övriga inkomster';

  @override
  String get whatIfNoCategory => 'Utan kategori';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du når dit om $count månader',
      one: 'Du når dit om 1 månad',
      zero: 'Redan i mål',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Aldrig';

  @override
  String get whatIfNothingSaved =>
      'Inget sparas: det är en uppskattning, inte ett råd.';

  @override
  String whatIfAmountOf(String name) {
    return 'Belopp för $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Vad ändras';

  @override
  String get whatIfKindIncome => 'Inkomst';

  @override
  String get whatIfKindExpense => 'Fast utgift';

  @override
  String get whatIfKindGoal => 'Insättning mål';

  @override
  String get whatIfKindSavings => 'Sparande';

  @override
  String get whatIfIncomeUp => 'Ökar';

  @override
  String get whatIfIncomeDown => 'Minskar';

  @override
  String get whatIfExpenseAdd => 'Lägg till';

  @override
  String get whatIfExpenseRemove => 'Ta bort';

  @override
  String get whatIfAmountMonthly => 'Hur mycket per månad?';

  @override
  String get whatIfAmountGoal => 'Ny insättning per månad';

  @override
  String get whatIfAmountSavings => 'Nytt sparande för perioden';

  @override
  String get whatIfGoalPick => 'Mål';

  @override
  String get whatIfNoGoals => 'Du har inga aktiva mål i den här valutan';

  @override
  String whatIfChangeNumber(int number) {
    return 'Ändring $number';
  }

  @override
  String get whatIfSecond => 'Andra ändringen';

  @override
  String get whatIfRemove => 'Ta bort den här ändringen';

  @override
  String get whatIfSimulate => 'Simulera';

  @override
  String get whatIfEmpty =>
      'Välj vad som ändras och tryck på Simulera för att se din Safe to Spend, ditt saldo och dina mål före och efter. Inget sparas.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend går från $before till $after';
  }

  @override
  String get whatIfBefore => 'Före';

  @override
  String get whatIfAfter => 'Med ändringarna';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo om 30, 60 och 90 dagar. Före: $before. Med ändringarna: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Dina mål';

  @override
  String whatIfGoalSame(String month) {
    return '$month · samma';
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
      other: '$count månader senare',
      one: '1 månad senare',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månader tidigare',
      one: '1 månad tidigare',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Med de här ändringarna skulle ditt saldo gå under noll runt den $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Antaganden: period $start–$end och sparande på $before per månad ($after med ändringarna). Det är en uppskattning, inte ett råd.';
  }

  @override
  String get whatIfErrorGoal =>
      'Det målet är inte längre tillgängligt: välj ett annat';

  @override
  String get menuTitle => 'Alla skärmar';

  @override
  String get menuOpen => 'Alla skärmar';

  @override
  String get menuSectionToday => 'Dina pengar i dag';

  @override
  String get menuSectionMoney => 'Konton och transaktioner';

  @override
  String get menuSectionPlans => 'Mål och scenarier';

  @override
  String get menuSectionAccount => 'Ditt konto';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nytt konto';

  @override
  String get menuIncome => 'Fasta inkomster';

  @override
  String get menuFixedExpenses => 'Fasta utgifter';

  @override
  String get menuSoon => 'Snart';

  @override
  String menuSoonSemantics(String name) {
    return '$name, kommer snart';
  }

  @override
  String get movementsSearch => 'Sök';

  @override
  String get movementsFilters => 'Filter';

  @override
  String get movementsClear => 'Rensa';

  @override
  String get movementsDates => 'Datum';

  @override
  String get movementsDatesAll => 'Allt';

  @override
  String get movementsThisMonth => 'Den här månaden';

  @override
  String get movementsLastMonth => 'Förra månaden';

  @override
  String get movementsRange => 'Intervall';

  @override
  String get movementsCategory => 'Kategori';

  @override
  String get movementsAccount => 'Konto';

  @override
  String get movementsAllCategories => 'Alla';

  @override
  String get movementsShow => 'Visa transaktioner';

  @override
  String get movementsThisWeek => 'Den här veckan';

  @override
  String get movementsLastWeek => 'Förra veckan';

  @override
  String get movementsThisHalf => 'Den här halvmånaden';

  @override
  String get movementsLastHalf => 'Förra halvmånaden';

  @override
  String get movementsThisPeriod => 'Den här perioden';

  @override
  String get movementsLastPeriod => 'Förra perioden';

  @override
  String get budgetsTitle => 'Budgetar';

  @override
  String get budgetsNew => 'Ny budget';

  @override
  String get budgetsNewTitle => 'Ny budget';

  @override
  String get budgetsEditTitle => 'Ändra budget';

  @override
  String get budgetsEmpty =>
      'Du har inga budgetar än. Sätt en månadsgräns för en kategori och se i vilken takt du spenderar.';

  @override
  String get budgetsNotFound => 'Vi hittade inte den här budgeten.';

  @override
  String get budgetsCategory => 'Kategori';

  @override
  String get budgetsNoFreeCategory =>
      'Alla dina utgiftskategorier har redan en budget i den här valutan.';

  @override
  String get budgetsErrorCategory => 'Välj en utgiftskategori';

  @override
  String get budgetsLimit => 'Månadsgräns';

  @override
  String get budgetsRepeats => 'Upprepas varje månad';

  @override
  String get budgetsAlerts => 'Avisering vid 80 % och 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Det påverkar inte din Safe to Spend. Det du inte spenderar förs inte över till nästa månad.';

  @override
  String get budgetsCreate => 'Skapa budget';

  @override
  String get budgetsSave => 'Spara ändringar';

  @override
  String get budgetsDelete => 'Ta bort budget';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Ta bort budgeten för $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Dina utgifter ändras inte; du slutar bara se gränsen och takten.';

  @override
  String get budgetsErrorPlanLimit => 'Din plan tillåter inte fler budgetar';

  @override
  String get budgetsErrorExists =>
      'Den kategorin har redan en budget i den här valutan';

  @override
  String get budgetsPaceOnTrack => 'I fas';

  @override
  String get budgetsPaceABitFast => 'Lite snabbt';

  @override
  String get budgetsPaceTooFast => 'För snabbt';

  @override
  String get budgetsOverspent => 'Över gränsen';

  @override
  String get budgetsPaceTooEarly => 'Takten visas från månadens fjärde dag.';

  @override
  String get budgetsProjection => 'Månadsslut ≈';

  @override
  String get budgetsProjectionLead => 'I den här takten slutar månaden på';

  @override
  String get budgetsLeft => 'Du har kvar';

  @override
  String get budgetsOverBy => 'Över gränsen med';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Månad: dag $day av $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Månaden på $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Varje budget börjar om från noll när månaden börjar.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % använt; månaden är på $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Dina utgifter och prognosen för månadens slut, bredvid den ideala takten upp till gränsen';

  @override
  String get budgetsChartSpent => 'Dina utgifter';

  @override
  String get budgetsChartIdeal => 'Ideal takt';

  @override
  String get placeholderBudgetsTitle => 'Budgetar';

  @override
  String goalsForecast(String name, String month) {
    return 'I nuvarande takt når du $name i $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Efter plan: i nuvarande takt når du det i $month.';
  }

  @override
  String get goalsForecastNone =>
      'Gör en insättning så kan vi uppskatta när du når det.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'per vecka',
      'semi_monthly': 'per halvmånad',
      'other': 'per månad',
    });
    return 'För att nå ditt datum, sätt in $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'I den här takten ligger datumet för långt bort. Sätt in mer för att uppskatta det.';

  @override
  String get goalsReached => 'Du klarade det!';

  @override
  String get goalsEstimated => 'Uppskattat';

  @override
  String get goalsLeft => 'Kvar';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count månader',
      one: '1 månad',
      zero: 'Den här månaden',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Överför';

  @override
  String get transferFrom => 'Från';

  @override
  String get transferTo => 'Till';

  @override
  String transferNoDestination(String currency) {
    return 'Du har inget annat konto i $currency';
  }

  @override
  String get transferNote =>
      'Bara mellan konton i samma valuta. Det påverkar inte din Safe to Spend.';

  @override
  String get transferSave => 'Överför';

  @override
  String get transferSaved => 'Överföringen är registrerad';

  @override
  String get transferErrorCurrency => 'Båda kontona måste ha samma valuta';

  @override
  String get transferErrorAccount =>
      'Ett av kontona finns inte längre. Välj ett annat.';

  @override
  String get recurringIncomeTitle => 'Fasta inkomster';

  @override
  String get recurringExpenseTitle => 'Fasta utgifter';

  @override
  String get recurringNewIncome => 'Ny fast inkomst';

  @override
  String get recurringNewExpense => 'Ny fast utgift';

  @override
  String get recurringEditTitle => 'Ändra';

  @override
  String get recurringIncomeEmpty =>
      'Du har inga fasta inkomster än. Lägg till din lön så vet Safe to Spend när den kommer.';

  @override
  String get recurringExpenseEmpty =>
      'Du har inga fasta utgifter än. Lägg till hyra, räkningar eller prenumerationer.';

  @override
  String get recurringWeekly => 'Varje vecka';

  @override
  String get recurringBiweekly => 'Varannan vecka';

  @override
  String get recurringMonthly => 'Varje månad';

  @override
  String get recurringYearly => 'Varje år';

  @override
  String recurringNextDue(String date) {
    return 'Nästa: $date';
  }

  @override
  String get recurringMarkPaid => 'Markera som betald';

  @override
  String get recurringMarkReceived => 'Markera som mottagen';

  @override
  String get recurringPayBody =>
      'Den registreras i dag, med sitt belopp, på kontot du väljer och går vidare till nästa förfallodag.';

  @override
  String get recurringPayConfirm => 'Registrera';

  @override
  String get recurringPaid => 'Registrerad';

  @override
  String get recurringSkip => 'Redan betald på annat sätt';

  @override
  String get recurringSkipIncome => 'Redan mottagen på annat sätt';

  @override
  String get recurringSkipped => 'Flyttad till nästa förfallodag';

  @override
  String get recurringDescription => 'Vad är det?';

  @override
  String get recurringIncomeHint => 'Lön';

  @override
  String get recurringExpenseHint => 'Hyra';

  @override
  String get recurringAccount => 'Konto';

  @override
  String get recurringAmount => 'Belopp';

  @override
  String get recurringFrequency => 'Upprepas';

  @override
  String get recurringStart => 'Första förfallodag';

  @override
  String get recurringErrorDescription => 'Skriv vad det är';

  @override
  String get recurringErrorCategory => 'Välj en kategori';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend drar av den så länge den är obetald under perioden. Valutan är kontots.';

  @override
  String get recurringCreate => 'Spara';

  @override
  String get recurringDelete => 'Avsluta';

  @override
  String recurringDeleteTitle(String name) {
    return 'Avsluta $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Den förfaller inte längre. Transaktionerna den redan registrerat finns kvar.';

  @override
  String get recurringErrorPlanLimit =>
      'Din plan tillåter inte fler återkommande poster';

  @override
  String get recurringNotFound =>
      'Vi hittade inte den här återkommande posten.';

  @override
  String get moneySettingsTitle => 'Valuta och sparande';

  @override
  String get moneySettingsMain => 'Huvudvaluta';

  @override
  String get moneySettingsMainHint =>
      'Det är den som Map och rapporterna visar först. Den väljs bland Mina valutor.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Använda $code som huvudvaluta?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Dina belopp ändras inte: bara vilken valuta du ser först.';

  @override
  String get moneySettingsChange => 'Ändra';

  @override
  String get moneySettingsMine => 'Mina valutor';

  @override
  String get moneySettingsAdd => 'Lägg till valuta';

  @override
  String moneySettingsRemove(String code) {
    return 'Ta bort $code';
  }

  @override
  String get moneySettingsLockedMain => 'Det är din huvudvaluta';

  @override
  String get moneySettingsLockedAccounts => 'Den har aktiva konton';

  @override
  String get moneySettingsSavings => 'Planerat sparande';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Det du lägger undan varje period, i $code. Safe to Spend drar av det; 0 om du inte lägger undan något.';
  }

  @override
  String get moneySettingsSaved => 'Sparat';

  @override
  String get moneySettingsErrorInUse =>
      'Kan inte tas bort: det är huvudvalutan eller den har aktiva konton';

  @override
  String get noticesSettingsTitle => 'Aviseringar';

  @override
  String get noticeMoneyStory => 'Månatlig Money Story';

  @override
  String get noticeRecurring => 'Kommande betalningar';

  @override
  String get noticeGoalMilestone => 'Delmål för mål';

  @override
  String get noticeGoalAchieved => 'Målet uppnått';

  @override
  String get noticeBudgetThreshold => 'Budget på 80 %';

  @override
  String get noticeBudgetExceeded => 'Budgeten överskriden';

  @override
  String get noticeSecurity => 'Säkerheten för ditt konto';

  @override
  String get noticeAlwaysOn => 'Alltid på';

  @override
  String get noticeSaveError => 'Ändringen kunde inte sparas. Försök igen.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olästa',
      one: '1 oläst',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Allt är läst';

  @override
  String get inboxMarkRead => 'Markera allt som läst';

  @override
  String get inboxMarkError => 'De kunde inte markeras som lästa. Försök igen.';

  @override
  String get inboxSettings => 'Aviseringsinställningar';

  @override
  String get inboxEmpty =>
      'Du har inga aviseringar än. Här ser du dina mål, budgetar och kommande betalningar.';

  @override
  String get inboxMore => 'Visa tidigare aviseringar';

  @override
  String get inboxUnreadLabel => 'Olästa';

  @override
  String get inboxToday => 'I dag';

  @override
  String get inboxYesterday => 'I går';

  @override
  String get voiceTitle => 'Röstregistrering';

  @override
  String get voiceDictate => 'Diktera';

  @override
  String get voiceStop => 'Stoppa';

  @override
  String get voiceHint =>
      'Tryck på mikrofonen och säg din utgift eller inkomst, till exempel: ”Lunch 35 med Visa”.';

  @override
  String get voiceListening =>
      'Lyssnar… tryck för att stoppa (upp till 60 sekunder).';

  @override
  String get voiceProcessing => 'Vi tolkar vad du sa…';

  @override
  String get voiceCancel => 'Avbryt';

  @override
  String get voiceWriteLabel => 'Eller skriv det';

  @override
  String get voiceWriteHint => 'Taxi 20 kontant';

  @override
  String get voiceSend => 'Skicka';

  @override
  String get voicePrivacy =>
      'Ljudet sparas inte · dina saldon skickas aldrig till AI:n';

  @override
  String get voiceConfirmTitle => 'Granska och bekräfta';

  @override
  String get voiceCategory => 'Kategori';

  @override
  String get voiceAccount => 'Konto';

  @override
  String get voiceDate => 'Datum';

  @override
  String get voiceToday => 'I dag';

  @override
  String get voiceMissing => 'Saknas';

  @override
  String get voiceMissingAmount => 'Belopp saknas';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Du har inget konto i $currency. Skapa ett eller registrera på ett annat konto?';
  }

  @override
  String get voiceCreateAccount => 'Skapa ett konto';

  @override
  String get voiceOtherAccount => 'Registrera på ett annat konto';

  @override
  String get voiceCorrect => 'Rätta';

  @override
  String get voiceConfirm => 'Bekräfta';

  @override
  String get voiceErrorMic =>
      'För att diktera, tillåt mikrofonen i telefonens inställningar.';

  @override
  String get voiceErrorFailed =>
      'Vi förstod inte vad du sa. Försök igen eller skriv det.';

  @override
  String get voiceErrorPlanLimit =>
      'Du har redan använt planens dikteringar den här månaden.';

  @override
  String get voiceErrorAudio =>
      'Ljudet kunde inte skickas. Spela in igen, upp till 60 sekunder.';

  @override
  String get voiceErrorQueue =>
      'Röstregistreringen är inte tillgänglig just nu. Försök igen om en stund.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used av $limit dikteringar använda den här månaden';
  }

  @override
  String voiceListHint(int count) {
    return 'Din mening hade $count transaktioner. Tryck på en för att rätta den.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Bekräfta $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transaktioner registrerade',
      one: 'Transaktionen är registrerad',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plan';

  @override
  String get plansTitle => 'Planer';

  @override
  String get plansClose => 'Stäng';

  @override
  String get plansBilling => 'Betalsätt';

  @override
  String get plansMonthly => 'Månadsvis';

  @override
  String get plansYearly => 'Årsvis';

  @override
  String get plansFree => 'Gratis';

  @override
  String get plansPerMonth => 'per månad';

  @override
  String get plansPerYear => 'per år';

  @override
  String plansSaving(String pct) {
    return 'Du sparar $pct %';
  }

  @override
  String get plansUnlimited => 'Obegränsat';

  @override
  String get plansCash => 'Kontanter';

  @override
  String get plansIncluded => 'Ingår';

  @override
  String get plansNotIncluded => 'Ingår inte';

  @override
  String get plansCurrent => 'Din plan';

  @override
  String plansYourPlan(String name) {
    return 'Din plan: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used av $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Du har nått din plans gräns för: $features';
  }

  @override
  String get plansFeature => 'Vad som ingår';

  @override
  String plansChoose(String name) {
    return 'Välj $name';
  }

  @override
  String get plansSoon =>
      'Snart kan du betala för en plan i appen. Just nu använder alla Gratis-planen.';

  @override
  String get plansKeepFree => 'Fortsätt med Gratis';

  @override
  String get plansStatusTrial => 'Provperiod';

  @override
  String get plansStatusGrace => 'Kontrollera din betalning';

  @override
  String get plansStatusOnHold =>
      'Betalning väntar: du har Gratis-planens gränser';

  @override
  String categoriesMore(int count) {
    return 'Fler ($count)';
  }

  @override
  String get categoriesFewer => 'Färre';

  @override
  String get statusNotFoundCode => 'Fel 404';

  @override
  String get statusNotFoundTitle => 'Den här skärmen finns inte';

  @override
  String get statusNotFoundBody =>
      'Länken kan vara fel eller så har skärmen flyttats.';

  @override
  String get statusNotFoundHome => 'Till Map';

  @override
  String get planLimitTitle => 'Du har nått din plans gräns';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used av $limit. Byt plan för att få fler.';
  }

  @override
  String get planLimitSeePlans => 'Se planer';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Du har $left av $limit kvar den här månaden';
  }

  @override
  String plansChanged(String name) {
    return 'Klart: nu har du planen $name';
  }

  @override
  String get plansNoCharge =>
      'Ingen kostnad just nu: bytet gäller direkt och du kan byta tillbaka när du vill.';

  @override
  String plansChooseFree(String name) {
    return 'Tillbaka till $name';
  }

  @override
  String get plansChangeError => 'Vi kunde inte byta din plan. Försök igen.';

  @override
  String get plansDowngradeNote =>
      'En mindre plan raderar inget: det du har finns kvar, men du kan inte skapa mer förrän du är inom gränsen.';

  @override
  String get recurringCurrency => 'Valuta';

  @override
  String get recurringPayWith => 'Vilket konto betalar du med?';

  @override
  String get recurringPayPickAccount => 'Välj vilket konto du betalar med';

  @override
  String get errorAccountInsufficient => 'Kontot har inte tillräckligt saldo';

  @override
  String get goalsErrorNameTaken => 'Du har redan ett mål med det namnet';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count olästa aviseringar',
      one: '1 oläst avisering',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Förfaller den $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har $count betalningar i dag',
      one: 'Du har en betalning i dag',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Betala nu och välj konto: kontanter eller kort.';

  @override
  String get mapDuePay => 'Betala';

  @override
  String get mapForecastVariable =>
      'Den drar också av dina vardagsutgifter, per månad:';

  @override
  String get voiceNotInPlanTitle =>
      'Röstregistrering ingår i de betalda planerna';

  @override
  String get voiceNotInPlanBody =>
      'Med Premium dikterar du dina utgifter och inkomster och MoneyMap registrerar dem åt dig.';

  @override
  String get categoriesErrorEmoji =>
      'Kategorinamnet har inga emojier: ikonen visar den redan';

  @override
  String recurringOverdue(String date) {
    return 'Förföll den $date';
  }

  @override
  String get recurringDueToday => 'Förfaller i dag';

  @override
  String recurringDueOn(String date) {
    return 'Förfaller den $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Betalas efter den från $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Du har redan en likadan: samma namn, belopp och frekvens';

  @override
  String get onboardingCardBalanceRequired =>
      'Skriv kortets saldo, även om det är 0';

  @override
  String mapThisMonth(String month) {
    return '$month · den här månaden';
  }

  @override
  String get mapPastMonthNote =>
      'Det som kom in, gick ut och det du sparade den månaden. Safe to Spend och Att betala gäller bara innevarande månad.';

  @override
  String get mapPastMonthBalance => 'Saldo vid månadsslut';

  @override
  String mapPastMonthMovements(String month) {
    return 'Visa transaktionerna i $month';
  }

  @override
  String get mapBackToNow => 'Tillbaka till den här månaden';

  @override
  String get receiptTitle => 'Kvitto';

  @override
  String get receiptAttach => 'Bifoga foto av kvittot';

  @override
  String get receiptCamera => 'Ta ett foto';

  @override
  String get receiptGallery => 'Välj från galleriet';

  @override
  String get receiptReplace => 'Byt foto';

  @override
  String get receiptRemove => 'Ta bort';

  @override
  String get receiptAttached => 'Kvittot har sparats';

  @override
  String get receiptRemoved => 'Kvittot har tagits bort';

  @override
  String get receiptLoadError =>
      'Vi kunde inte läsa in fotot. Tryck för att försöka igen.';

  @override
  String get receiptErrorInvalid =>
      'Fotot måste vara JPEG, PNG eller WebP, upp till 5 MB';

  @override
  String get receiptSemantics =>
      'Foto av kvittot. Tryck för att visa det i full storlek.';

  @override
  String get quickAddNeedBoth =>
      'Skriv beloppet och välj en kategori för att spara';

  @override
  String get quickAddNeedAmount => 'Skriv beloppet för att spara';

  @override
  String get quickAddNeedCategory => 'Välj en kategori för att spara';

  @override
  String get receiptAttachOptional => 'Bifoga kvitto';

  @override
  String get receiptOptional => 'Valfritt';

  @override
  String get receiptAttachedLabel => 'Kvitto bifogat';

  @override
  String get receiptReminderTitle => 'Spara utan kvitto?';

  @override
  String get receiptReminderBody =>
      'Vi rekommenderar att du laddar upp ett foto av kvittot eller fakturan: då har du underlag för varje utgift. Du kan bifoga det nu eller senare, från utgiften.';

  @override
  String get receiptReminderSkip => 'Spara utan kvitto';

  @override
  String get receiptReminderAttach => 'Bifoga kvitto';

  @override
  String get receiptReminderDontShow => 'Visa inte igen';

  @override
  String get agendaErrorNotFound =>
      'Händelsen hittades inte eller har raderats.';

  @override
  String get agendaErrorValidation => 'Händelsedata är inte giltiga.';

  @override
  String get agendaLoadError => 'Aktiviteten kunde inte laddas.';

  @override
  String get agendaFormLoadError => 'Händelsen kunde inte laddas.';

  @override
  String get agendaEventNotFound => 'Händelse hittades inte';

  @override
  String get agendaDetailTitle => 'Aktivitetsdetaljer';

  @override
  String get agendaNewTitle => 'Ny aktivitet';

  @override
  String get agendaEditTitle => 'Redigera aktivitet';

  @override
  String get agendaSettingsTitle => 'Agenda-inställningar';

  @override
  String get agendaSync => 'Synkronisering';

  @override
  String get agendaSettingsTooltip => 'Inställningar';

  @override
  String get agendaFilters => 'Filter';

  @override
  String get agendaCreate => 'Skapa aktivitet';

  @override
  String get agendaSaveChanges => 'Spara ändringar';

  @override
  String get agendaSaving => 'Sparar...';

  @override
  String get agendaDelete => 'Radera';

  @override
  String get agendaEdit => 'Redigera';

  @override
  String get agendaCancel => 'Avbryt';

  @override
  String get agendaSeeAll => 'Se alla';

  @override
  String get agendaApplyFilters => 'Tillämpa filter';

  @override
  String get agendaClearFilters => 'Rensa';

  @override
  String get agendaViewList => 'Lista';

  @override
  String get agendaViewCalendar => 'Kalender';

  @override
  String get agendaViewDay => 'Dag';

  @override
  String get agendaFilterAll => 'Alla';

  @override
  String get agendaFilterActivities => 'Aktiviteter';

  @override
  String get agendaFilterPayments => 'Betalningar';

  @override
  String get agendaBackToCalendar => 'Tillbaka till kalendern';

  @override
  String get agendaEmptyTitle => 'Inga schemalagda händelser';

  @override
  String get agendaEmptyBody =>
      'Tryck på \"+\" för att skapa en ny aktivitet eller påminnelse.';

  @override
  String get agendaPaymentsSection => 'Schemalagda fasta betalningar';

  @override
  String get agendaToday => 'Idag';

  @override
  String get agendaTomorrow => 'Imorgon';

  @override
  String agendaNextDue(String date) {
    return 'Nästa förfallodatum: $date';
  }

  @override
  String get agendaPayment => 'Betalning';

  @override
  String get agendaUpcomingEvents => 'Kommande händelser';

  @override
  String get agendaNoUpcomingEvents => 'Inga kommande händelser.';

  @override
  String get agendaFieldDate => 'Datum';

  @override
  String get agendaFieldSchedule => 'Tid';

  @override
  String get agendaFieldRecurrence => 'Upprepning';

  @override
  String get agendaFieldDescription => 'Beskrivning';

  @override
  String get agendaFieldFrom => 'Från';

  @override
  String get agendaFieldUntil => 'Till';

  @override
  String get agendaTitleLabel => 'Titel *';

  @override
  String get agendaTitleHint => 'T.ex. träning, möte med kund';

  @override
  String get agendaTitleRequired => 'Titel krävs';

  @override
  String get agendaTitleMaxLength => 'Maximalt 120 tecken';

  @override
  String get agendaDescriptionLabel => 'Beskrivning (valfritt)';

  @override
  String get agendaDescriptionHint =>
      'Lägg till anteckningar eller detaljer...';

  @override
  String get agendaActivityTypeLabel => 'Aktivitetstyp';

  @override
  String get agendaRepeatLabel => 'Upprepta (valfritt)';

  @override
  String get agendaSchedulePayment => 'Schemalägg betalning';

  @override
  String get agendaRecurrenceNone => 'Upprepas inte';

  @override
  String get agendaRecurrenceWeekly => 'Varje vecka';

  @override
  String get agendaRecurrenceMonthly => 'Varje månad';

  @override
  String get agendaRecurrenceYearly => 'Varje år';

  @override
  String get agendaReminderNone => 'Ingen påminnelse';

  @override
  String get agendaReminderAtEvent => 'Vid händelsen';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minuter före';
  }

  @override
  String get agendaReminderHour => '1 timme före';

  @override
  String agendaReminderHours(int hours) {
    return '$hours timmar före';
  }

  @override
  String get agendaReminderDay => '1 dag före';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Studier';

  @override
  String get agendaWork => 'Arbete';

  @override
  String get agendaMeeting => 'Möte';

  @override
  String get agendaAppointment => 'Avtal';

  @override
  String get agendaPersonal => 'Personlig';

  @override
  String get agendaOther => 'Övrigt';

  @override
  String get agendaDeleteTitle => 'Radera denna aktivitet?';

  @override
  String agendaDeleteBody(String title) {
    return 'Åtgärden kan inte ångras. Alla framtida förekomster av \"$title\" raderas.';
  }

  @override
  String get agendaExternalCalendar => 'Extern kalender';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Kommer snart';

  @override
  String get agendaRemindersSection => 'Påminnelser';

  @override
  String get agendaRemindersTitle => 'Aktivitetspåminnelser';

  @override
  String get agendaRemindersLead =>
      'Få en avisering innan dina aktiviteter börjar';

  @override
  String get agendaLeadTime => 'Förvarning';

  @override
  String get agendaDefaultView => 'Standardvy';

  @override
  String get agendaViewListDay => 'Lista grupperad per dag';

  @override
  String get agendaViewCalendarMonth => 'Månadskalender';

  @override
  String get agendaSyncConnect => 'Koppla din kalender';

  @override
  String get agendaSyncBody =>
      'Synkronisera dina händelser med externa kalendrar för att se dina aktiviteter och finanser på ett ställe.';

  @override
  String get agendaSyncPhase2 => 'Integration under utveckling (fas 2)';

  @override
  String get agendaActivity => 'Aktivitet';

  @override
  String get agendaReminder => 'Påminnelse';

  @override
  String get agendaCalendars => 'Kalendrar';

  @override
  String get agendaMyCalendar => 'Min kalender';

  @override
  String get agendaErrorNetwork => 'Kontrollera din anslutning och försök igen';
}
