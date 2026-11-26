// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Înapoi';

  @override
  String get commonComingSoon => 'Disponibil în curând';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Sumă ascunsă';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Fără conexiune';

  @override
  String get errorUnknown => 'Ceva n-a mers bine. Încearcă din nou.';

  @override
  String get sessionExpired => 'Sesiunea ta a expirat. Conectează-te din nou';

  @override
  String get registerTitle => 'Creează cont';

  @override
  String get registerEmailTitle => 'E-mailul tău';

  @override
  String get registerEmailSubtitle => 'Îți trimitem un link ca să-l confirmi';

  @override
  String get registerEmailInvalid => 'Verifică e-mailul, lipsește ceva';

  @override
  String get registerEmailTaken => 'Acest e-mail are deja un cont';

  @override
  String get registerEmailTakenTitle => 'Ai deja un cont';

  @override
  String get registerEmailTakenBody => 'Conectează-te cu parola';

  @override
  String get registerForgotPassword => 'Ai uitat parola?';

  @override
  String get registerSendLink => 'Trimite linkul';

  @override
  String get verifyEmailTitle => 'Verifică-ți e-mailul';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Linkul expiră în $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Atinge linkul pe care ți l-am trimis';

  @override
  String get verifyEmailContinue => 'Am confirmat · Continuă';

  @override
  String get verifyEmailResend => 'Retrimite linkul';

  @override
  String verifyEmailResendIn(String time) {
    return 'Retrimite în $time';
  }

  @override
  String get verifyEmailResent => 'Link retrimis';

  @override
  String get verifyEmailChange => 'Schimbă e-mailul';

  @override
  String get verifyEmailNotSeenTitle => 'Încă neconfirmat';

  @override
  String get verifyEmailNotSeenBody => 'Deschide linkul din e-mail';

  @override
  String get verifyEmailExpiredTitle => 'Linkul a expirat';

  @override
  String get verifyEmailExpiredBody => 'E valabil 5 minute. Cere altul.';

  @override
  String get verifyEmailSendNew => 'Trimite un link nou';

  @override
  String get verifyEmailVerifiedTitle => 'E-mail confirmat';

  @override
  String get verifyEmailVerifiedBody => 'Acum îți poți crea contul';

  @override
  String get verifyEmailVerifiedContinue => 'Continuă';

  @override
  String get verifyEmailRestart => 'Confirmă din nou e-mailul';

  @override
  String get detailsTitle => 'Datele tale';

  @override
  String get resetEmailTitle => 'Ai uitat parola?';

  @override
  String get resetEmailSubtitle =>
      'Scrie e-mailul și îți trimitem un cod de 6 cifre ca să-ți creezi una nouă';

  @override
  String get resetBackToLogin => 'Înapoi la conectare';

  @override
  String resetExpiresIn(int minutes) {
    return 'Dacă e-mailul tău are un cont, îți trimitem un cod de 6 cifre. Expiră în $minutes min';
  }

  @override
  String get resetSendCode => 'Trimite codul';

  @override
  String get resetCodeLabel => 'Cod de 6 cifre';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Codul nu se potrivește sau a expirat. Cere altul';

  @override
  String get resetVerifyCode => 'Verifică codul';

  @override
  String get resetResendCode => 'Retrimite codul';

  @override
  String get resetCodeResent => 'Cod retrimis';

  @override
  String get resetDemoCode => 'Mod demo: codul este 123456';

  @override
  String get resetNewTitle => 'Creează-ți parola nouă';

  @override
  String get resetNewSubtitle =>
      'Când o salvezi, vei fi deconectat de pe celelalte dispozitive';

  @override
  String get resetNewPasswordLabel => 'Parolă nouă';

  @override
  String get resetSave => 'Salvează parola';

  @override
  String get resetDoneTitle => 'Parolă actualizată';

  @override
  String get resetDoneBody => 'Acum te poți conecta cu parola nouă';

  @override
  String get resetSignIn => 'Conectează-te';

  @override
  String detailsEmailVerified(String email) {
    return '$email confirmat';
  }

  @override
  String get registerFirstNameLabel => 'Prenume';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Nume';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-mail';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Parolă';

  @override
  String get registerPasswordConfirmLabel => 'Confirmă parola';

  @override
  String get registerPasswordsMatch => 'Parolele se potrivesc';

  @override
  String get registerPasswordsDontMatch => 'Parolele nu se potrivesc';

  @override
  String get passwordShow => 'Arată parola';

  @override
  String get passwordHide => 'Ascunde parola';

  @override
  String get registerPasswordStrengthWeak => 'Parolă slabă';

  @override
  String get registerPasswordStrengthFair => 'Parolă acceptabilă';

  @override
  String get registerPasswordStrengthGood => 'Parolă sigură';

  @override
  String get registerPasswordStrengthStrong => 'Parolă foarte sigură';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level din $total';
  }

  @override
  String get registerTermsPrefix => 'Accept ';

  @override
  String get registerTermsLink => 'Termenii';

  @override
  String get registerTermsMiddle => ' și ';

  @override
  String get registerPrivacyLink => 'Politica de confidențialitate';

  @override
  String get registerSubmit => 'Creează cont';

  @override
  String get registerHaveAccount => 'Ai deja un cont? ';

  @override
  String get registerSignIn => 'Conectează-te';

  @override
  String get registerErrorRequired => 'Acest câmp este obligatoriu';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Folosește cel puțin $min caractere';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Termenii s-au schimbat. Actualizează aplicația ca să-i accepți';

  @override
  String get registerErrorVerificationExpired =>
      'Confirmarea a expirat. Cere un link nou';

  @override
  String get registerErrorEmailNotVerified =>
      'Încă nu vedem e-mailul tău confirmat';

  @override
  String get placeholderQuickAddTitle => 'Înregistrează';

  @override
  String get placeholderSettingsTitle => 'Setări';

  @override
  String get placeholderNoticesTitle => 'Notificări';

  @override
  String get placeholderAccountsTitle => 'Conturi';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Tranzacții';

  @override
  String get navGoals => 'Obiective';

  @override
  String get navScenarios => 'Scenarii';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Înregistrează o tranzacție';

  @override
  String get navMain => 'Acasă';

  @override
  String get mapProfile => 'Profil și setări';

  @override
  String get mapNotices => 'Notificări';

  @override
  String get mapShowAmounts => 'Arată sumele';

  @override
  String get mapHideAmounts => 'Ascunde sumele';

  @override
  String get mapCurrencies => 'Monedă';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'total';

  @override
  String get mapIncome => 'Venituri';

  @override
  String get mapExpenses => 'Cheltuieli';

  @override
  String get mapPayables => 'De plătit';

  @override
  String get mapOpenBreakdown => 'Vezi de unde vine Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ești pe drumul bun · mai sunt $days de zile',
      few: 'Ești pe drumul bun · mai sunt $days zile',
      one: 'Ești pe drumul bun · mai e 1 zi',
      zero: 'Ești pe drumul bun · ultima zi',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mai sunt $days de zile',
      few: 'Mai sunt $days zile',
      one: 'Mai e 1 zi',
      zero: 'Ultima zi a perioadei',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Moneda principală';

  @override
  String get mapEstimate => 'Estimare pe baza datelor tale';

  @override
  String get mapNegative =>
      'Obligațiile tale din perioadă depășesc soldul disponibil';

  @override
  String get mapError => 'Nu am putut calcula Safe to Spend';

  @override
  String get mapRetry => 'Încearcă din nou';

  @override
  String get mapEmptyTitle => 'Harta ta e goală';

  @override
  String get mapEmptyBody => 'Adaugă venitul ca să vezi cât poți cheltui';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Înapoi';

  @override
  String get safeToSpendBalance => 'Sold curent';

  @override
  String get safeToSpendRecurring => 'Plăți fixe';

  @override
  String get safeToSpendPlannedSavings => 'Economii planificate';

  @override
  String get safeToSpendGoals => 'Depuneri în obiective';

  @override
  String get safeToSpendFree => 'Liber';

  @override
  String get safeToSpendEditSavings => 'Editează economiile planificate';

  @override
  String get safeToSpendDefineSavings => 'Setează';

  @override
  String get safeToSpendChart =>
      'Soldul curent minus plățile fixe restante, economiile planificate și depunerile în obiective: ce rămâne liber';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Perioada $start – $end';
  }

  @override
  String get mapCash => 'Numerar';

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
      other: '+încă $count',
      few: '+încă $count',
      one: '+încă 1',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Vezi toate conturile';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Card •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Completează-ți harta';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done din $total';
  }

  @override
  String get mapSetupIncome => 'Adaugă venitul';

  @override
  String get mapSetupFixedExpenses => 'Adaugă cheltuielile fixe';

  @override
  String get mapSetupFirstExpense => 'Înregistrează prima cheltuială';

  @override
  String get mapSetupDone => 'Gata';

  @override
  String get mapBudgetsTitle => 'Bugete';

  @override
  String get mapBudgetsEmpty =>
      'Pune o limită lunară unei categorii și vezi în ce ritm cheltuiești.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % folosit';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Nevoi';

  @override
  String get mapFlowLifestyle => 'Stil de viață';

  @override
  String get mapFlowGoals => 'Obiective';

  @override
  String get mapFlowAvailable => 'Disponibil';

  @override
  String get mapAllCurrencies => 'Toate';

  @override
  String get mapAllNote => 'Fiecare monedă separat, fără să le adunăm';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · principală';
  }

  @override
  String get mapNoAccounts => 'Adaugă un cont ca să vezi cât poți cheltui';

  @override
  String get loginLogoLabel => 'Logo MoneyMap';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Parolă';

  @override
  String get loginSubmit => 'Conectează-te';

  @override
  String get loginOrContinueWith => 'sau continuă cu';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continuă cu Google';

  @override
  String get loginAppleSemantics => 'Continuă cu Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Nu am putut deschide Google pe acest telefon';

  @override
  String get loginErrorGoogle =>
      'Google nu ți-a confirmat contul. Încearcă din nou';

  @override
  String get loginErrorAppleUnavailable =>
      'Nu am putut deschide Apple pe acest telefon';

  @override
  String get loginErrorApple =>
      'Apple nu ți-a confirmat contul. Încearcă din nou';

  @override
  String get profileTitle => 'Completează-ți profilul';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'A trecut prea mult timp. Conectează-te din nou cu $provider';
  }

  @override
  String get profileErrorEmailRequired => 'Scrie e-mailul ca să creezi contul';

  @override
  String get loginNewHere => 'Ești nou aici? ';

  @override
  String get loginCreateAccount => 'Creează cont';

  @override
  String get loginErrorInvalidCredentials => 'E-mail sau parolă greșite';

  @override
  String get loginErrorRateLimited =>
      'Prea multe încercări. Așteaptă puțin și încearcă din nou';

  @override
  String onboardingStep(int step, int total) {
    return 'Pasul $step din $total';
  }

  @override
  String get onboardingLoadError => 'Nu am putut încărca datele tale';

  @override
  String get onboardingRetry => 'Încearcă din nou';

  @override
  String get onboardingContinue => 'Continuă';

  @override
  String get onboardingErrorPlanLimit =>
      'Planul tău nu permite alt card. Îl poți adăuga mai târziu din Planuri';

  @override
  String get onboardingErrorCurrency =>
      'Moneda aceasta nu e disponibilă. Alege alta';

  @override
  String get onboardingErrorCategory =>
      'Nu am găsit categoria. O poți adăuga mai târziu';

  @override
  String get onboardingCountryTitle => 'În ce țară locuiești?';

  @override
  String get onboardingCountrySubtitle =>
      'În funcție de țară îți sugerăm moneda și băncile';

  @override
  String get onboardingCountrySearch => 'Caută țara';

  @override
  String get onboardingCountryEmpty => 'Nu am găsit țara';

  @override
  String get onboardingSuggestedCurrency => 'Monedă sugerată';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de bănci',
      few: '$count bănci',
      one: '1 bancă',
      zero: 'Nicio bancă',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Alege moneda principală';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Sugerată pentru $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Schimbă';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGERATĂ';

  @override
  String get onboardingCurrencyFreePlan =>
      'Cu planul Gratuit folosești 1 monedă.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Vezi toate cele $count monede';
  }

  @override
  String get onboardingCurrencySeeLess => 'Vezi mai puține';

  @override
  String get onboardingCurrencyNoConversion =>
      'Poți avea conturi în alte monede. MoneyMap nu face conversia între ele';

  @override
  String get onboardingAccountsTitle => 'Unde sunt banii tăi?';

  @override
  String get onboardingAccountsSubtitle =>
      'Numerarul tău și cardurile pe care le folosești';

  @override
  String get onboardingCash => 'Numerar';

  @override
  String onboardingCashLabel(String currency) {
    return 'Sold numerar în $currency';
  }

  @override
  String get onboardingCards => 'Cardurile tale';

  @override
  String get onboardingCardsFreeChip => 'Gratuit · 1 card';

  @override
  String get onboardingBankSearch => 'Caută banca sau portofelul';

  @override
  String get onboardingBankCustom => 'Personalizat';

  @override
  String get onboardingErrorAmount =>
      'Verifică suma: are mai multe zecimale decât folosește moneda';

  @override
  String get onboardingErrorValidation => 'Verifică datele și încearcă din nou';

  @override
  String get onboardingErrorIncomplete => 'Lipsește un pas: te ducem acolo';

  @override
  String get onboardingBankOthers => 'Altele';

  @override
  String get onboardingBankAllTitle => 'Bănci și portofele';

  @override
  String get onboardingCardSaved => 'Card adăugat';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Card $bank terminat în $last4, adăugat';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Plan Gratuit: 1 card de la 1 instituție. Pentru mai multe, vezi planurile';

  @override
  String get onboardingCardBankName => 'Bancă sau portofel';

  @override
  String get onboardingCardLast4 => 'Ultimele 4 cifre';

  @override
  String get onboardingCardLast4Invalid => 'Sunt 4 cifre';

  @override
  String get onboardingCardLast4Required => 'Scrie ultimele 4 cifre';

  @override
  String get onboardingCardBalance => 'Sold curent';

  @override
  String get onboardingCardTitle => 'Cardul tău';

  @override
  String get onboardingCustomCardTitle => 'Card personalizat';

  @override
  String get onboardingCardEntity => 'Instituție';

  @override
  String get onboardingCardWriteManual => 'Scrie manual';

  @override
  String get onboardingCardFromCatalog => 'Alege din listă';

  @override
  String get onboardingCardChange => 'Schimbă';

  @override
  String get onboardingCardDefaultBank => 'Banca mea';

  @override
  String get onboardingCardPreviewBalance => 'Sold';

  @override
  String get onboardingCardSave => 'Salvează cardul';

  @override
  String get onboardingCashOnly => 'Doar numerar deocamdată';

  @override
  String get onboardingPeriodTitle => 'Cât de des îți faci planul?';

  @override
  String get onboardingPeriodSubtitle =>
      'Așa calculăm cât îți rămâne liber în fiecare perioadă';

  @override
  String get onboardingPeriodWeekly => 'Săptămânal';

  @override
  String get onboardingPeriodWeeklyDetail => 'În fiecare luni';

  @override
  String get onboardingPeriodSemiMonthly => 'Bilunar';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Pe 1 și pe 15';

  @override
  String get onboardingPeriodMonthly => 'Lunar';

  @override
  String get onboardingPeriodMonthlyDetail => 'Pe 1 ale fiecărei luni';

  @override
  String get onboardingSkipIncomeAndExpenses =>
      'Sari peste venit și cheltuieli';

  @override
  String onboardingCardName(String bank) {
    return 'Card $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Total disponibil';

  @override
  String get onboardingIncomeTitle => 'Cât primești pe lună?';

  @override
  String get onboardingOptional => 'Opțional. Îl poți adăuga mai târziu.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Venit lunar în $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'În fiecare lună';

  @override
  String get onboardingIncomeOther => 'Alt venit';

  @override
  String get onboardingIncomeFallback => 'Venit lunar';

  @override
  String get onboardingExpensesTitle => 'Cheltuielile tale fixe pe lună';

  @override
  String get onboardingExpensesSubtitle =>
      'Opțional. Le poți adăuga mai târziu.';

  @override
  String get onboardingExpenseAdd => 'Adaugă o cheltuială fixă';

  @override
  String get onboardingExpenseName => 'Numele cheltuielii';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Suma pentru $name';
  }

  @override
  String get onboardingExpenseFallback => 'Cheltuială fixă';

  @override
  String get onboardingCommittedMonth => 'Angajat pe lună';

  @override
  String get onboardingSeeMoneyMap => 'Vezi MoneyMap-ul meu';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Venituri';

  @override
  String get onboardingCommitted => 'Angajat';

  @override
  String get onboardingBalance => 'Sold';

  @override
  String get onboardingGoalsLater => 'Obiective mai târziu';

  @override
  String get onboardingBudgetsLater => 'Bugete mai târziu';

  @override
  String get onboardingFirstExpense => 'Înregistrează prima mea cheltuială';

  @override
  String get onboardingGoToMap => 'Mergi la Map';

  @override
  String get onboardingAmountInvalid => 'Verifică suma';

  @override
  String get onboardingAmountTooLarge => 'Suma e prea mare';

  @override
  String get onboardingAmountZero => 'Scrie o sumă mai mare decât 0';

  @override
  String get onboardingCardNameRequired =>
      'Scrie numele băncii sau al portofelului';

  @override
  String get onboardingExpenseNameRequired => 'Dă un nume cheltuielii';

  @override
  String get onboardingNameTooLong => 'E prea lung';

  @override
  String get nameNeedsText =>
      'Folosește litere sau cifre în nume, nu doar simboluri sau emoji';

  @override
  String get onboardingClearSearch => 'Șterge căutarea';

  @override
  String get commonRetry => 'Încearcă din nou';

  @override
  String get placeholderPlansTitle => 'Planuri';

  @override
  String get accountsTitle => 'Conturi';

  @override
  String get accountsNew => 'Cont nou';

  @override
  String get accountsNewTitle => 'Cont nou';

  @override
  String get accountsEditTitle => 'Editează contul';

  @override
  String get accountsEmpty =>
      'Încă nu ai conturi. Adaugă numerarul sau cardul ca să începi.';

  @override
  String get accountsNotFound => 'Nu am găsit acest cont.';

  @override
  String get accountsDefault => 'Implicit';

  @override
  String get accountsTypeLabel => 'Tipul contului';

  @override
  String get accountsTypeCash => 'Numerar';

  @override
  String get accountsTypeCard => 'Card';

  @override
  String get accountsName => 'Nume';

  @override
  String get accountsNameHintCash => 'Numerar';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Sold curent';

  @override
  String get accountsCurrency => 'Monedă';

  @override
  String get accountsCurrencyHint =>
      'Moneda se poate corecta doar cât timp contul nu are tranzacții.';

  @override
  String get accountsCurrencySearch => 'Caută după cod sau nume';

  @override
  String get accountsCurrencyNoMatch => 'Nicio monedă cu acest nume';

  @override
  String get accountsMyCurrencies => 'Monedele mele';

  @override
  String get accountsOtherCurrencies => 'Alte monede';

  @override
  String get accountsMainCurrency => 'Moneda principală';

  @override
  String get accountsLast4 => 'Ultimele 4';

  @override
  String get accountsBank => 'Instituție financiară';

  @override
  String get accountsBankHint => 'Alege banca';

  @override
  String get accountsSave => 'Salvează';

  @override
  String get accountsSeePlans => 'Vezi planurile';

  @override
  String get accountsCreateAnother => 'Creează alt cont';

  @override
  String get accountsErrorNameEmpty => 'Dă un nume contului';

  @override
  String get accountsErrorNameTooLong => 'E prea lung';

  @override
  String get accountsErrorLast4 => 'Scrie ultimele 4 cifre';

  @override
  String get accountsErrorBank => 'Alege instituția financiară';

  @override
  String get accountsErrorAmount => 'Verifică suma';

  @override
  String get accountsErrorPlanLimit =>
      'Planul tău nu permite mai multe carduri';

  @override
  String get accountsErrorNameTaken => 'Ai deja un cont cu acest nume';

  @override
  String get accountsErrorCurrencyLocked =>
      'Contul are deja tranzacții: moneda lui nu se mai schimbă. Creează alt cont în moneda aceea.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Moneda aceasta nu mai e disponibilă';

  @override
  String get accountsErrorValidation => 'Verifică datele contului';

  @override
  String get quickAddTitle => 'Înregistrează';

  @override
  String get quickAddKind => 'Tipul tranzacției';

  @override
  String get quickAddExpense => 'Cheltuială';

  @override
  String get quickAddIncome => 'Venit';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Sumă: $amount';
  }

  @override
  String get quickAddCategory => 'Categorie';

  @override
  String get quickAddMoreCategories => 'Mai mult';

  @override
  String get quickAddKeypad => 'Tastatură numerică';

  @override
  String get quickAddComma => 'Virgulă zecimală';

  @override
  String get quickAddDelete => 'Șterge';

  @override
  String get quickAddToday => 'Azi';

  @override
  String get quickAddSave => 'Salvează';

  @override
  String get quickAddDescription => 'Descriere (opțional)';

  @override
  String get quickAddDescriptionHint => 'Ex.: Prânz cu echipa';

  @override
  String get descriptionTooLong =>
      'Descrierea poate avea până la 200 de caractere';

  @override
  String get quickAddSavedExpense => 'Cheltuială înregistrată';

  @override
  String get quickAddSavedIncome => 'Venit înregistrat';

  @override
  String get quickAddReceiptFailed =>
      'Cheltuială înregistrată, dar nu am putut încărca bonul. Atașează-l din cheltuială.';

  @override
  String get quickAddNoAccounts =>
      'Ca să înregistrezi o tranzacție, creează mai întâi un cont.';

  @override
  String get quickAddErrorNetwork =>
      'Fără conexiune. Datele tale sunt încă aici: atinge Salvează ca să încerci din nou.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Suma nu e în moneda acestui cont';

  @override
  String get movementsEmpty =>
      'Încă n-ai înregistrat tranzacții. Atinge + pentru prima.';

  @override
  String get movementsNoMatch => 'Nicio tranzacție cu acest filtru.';

  @override
  String get movementsToday => 'Azi';

  @override
  String get movementsYesterday => 'Ieri';

  @override
  String get movementsMore => 'Vezi mai multe';

  @override
  String get movementsLoading => 'Se încarcă…';

  @override
  String get movementsAll => 'Toate';

  @override
  String get movementsExpenses => 'Cheltuieli';

  @override
  String get movementsIncomes => 'Venituri';

  @override
  String get movementsTransfers => 'Transferuri';

  @override
  String get movementsGoals => 'Obiective';

  @override
  String movementsGoalContribution(String goal) {
    return 'Depunere în $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Retragere din $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Nicio depunere sau retragere din obiective cu aceste filtre.';

  @override
  String get movementsAccountFilter => 'Filtrează după cont';

  @override
  String get movementsAllAccounts => 'Toate conturile';

  @override
  String get movementsTransfer => 'Transfer';

  @override
  String get movementsNoCategory => 'Fără categorie';

  @override
  String get movementTitle => 'Tranzacție';

  @override
  String get movementNotFound => 'Nu am găsit această tranzacție.';

  @override
  String get movementAccount => 'Cont';

  @override
  String get movementOtherCurrency =>
      'Ca să folosești altă monedă, șterge tranzacția și înregistreaz-o într-un cont în moneda aceea.';

  @override
  String get movementDate => 'Data';

  @override
  String get movementDescription => 'Descriere';

  @override
  String get movementDescriptionText =>
      'Descrierea are nevoie de litere sau cifre, nu doar de simboluri sau emoji';

  @override
  String get movementAmount => 'Sumă';

  @override
  String get movementSave => 'Salvează modificările';

  @override
  String get movementDelete => 'Șterge tranzacția';

  @override
  String get movementDeleteTitle => 'Ștergi această tranzacție?';

  @override
  String get movementDeleteBody => 'Suma revine în soldul contului.';

  @override
  String get movementDeleteCancel => 'Anulează';

  @override
  String get movementDeleteConfirm => 'Șterge';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Venituri';

  @override
  String get moneyFlowNeeds => 'Nevoi';

  @override
  String get moneyFlowLifestyle => 'Stil de viață';

  @override
  String get moneyFlowGoals => 'Obiective';

  @override
  String get moneyFlowAvailable => 'Disponibil';

  @override
  String get moneyFlowNoAccounts =>
      'Creează un cont ca să vezi unde se duc banii.';

  @override
  String get moneyFlowNoCategories =>
      'Nicio cheltuială în acest grup în perioada aceasta.';

  @override
  String get moneyFlowMonth => 'Lună';

  @override
  String get goalsNew => 'Obiectiv nou';

  @override
  String get goalsNewTitle => 'Obiectiv nou';

  @override
  String get goalsEditTitle => 'Editează obiectivul';

  @override
  String get goalsEmpty =>
      'Încă nu ai obiective. Creează-l pe primul și vezi cum cresc economiile.';

  @override
  String get goalsNotFound => 'Nu am găsit acest obiectiv.';

  @override
  String get goalsAchieved => 'Atins';

  @override
  String get goalsPaused => 'Pe pauză';

  @override
  String goalsProgress(int percent) {
    return 'Progres $percent la sută';
  }

  @override
  String get goalsPriority => 'Prioritate';

  @override
  String get goalsPriority1 => 'Foarte mare';

  @override
  String get goalsPriority2 => 'Mare';

  @override
  String get goalsPriority3 => 'Medie';

  @override
  String get goalsPriority4 => 'Mică';

  @override
  String get goalsPriority5 => 'Foarte mică';

  @override
  String get goalsName => 'Nume';

  @override
  String get goalsNameHint => 'Fond de urgență';

  @override
  String get goalsTarget => 'Suma țintă';

  @override
  String get goalsDate => 'Data țintă';

  @override
  String get goalsNoDate => 'Fără dată';

  @override
  String get goalsCreate => 'Creează obiectivul';

  @override
  String get goalsSave => 'Salvează modificările';

  @override
  String get goalsErrorName => 'Dă un nume obiectivului';

  @override
  String get goalsErrorPlanLimit =>
      'Planul tău nu permite mai multe obiective active';

  @override
  String get goalsOf => 'din';

  @override
  String get goalsContribute => 'Depune';

  @override
  String goalsContributeTo(String name) {
    return 'Depune în $name';
  }

  @override
  String get goalsWithdraw => 'Retrage';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Retrage din $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Economisit în obiectiv';

  @override
  String get goalsWithdrawTo => 'În ce cont se întorc banii?';

  @override
  String get goalsContributeFrom => 'Din ce cont ies banii?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Nu ai un cont în $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Nu poți retrage mai mult decât are obiectivul';

  @override
  String get goalsErrorAccountBalance => 'Contul nu are sold suficient';

  @override
  String get goalsContributeRemaining => 'Mai lipsesc';

  @override
  String get goalsContributeComplete => 'Finalizează obiectivul';

  @override
  String get goalsErrorExceedsRemaining =>
      'Obiectivul mai are nevoie doar de ce lipsește: nu poți depune mai mult';

  @override
  String get goalsErrorClosed =>
      'Acest obiectiv e deja atins sau arhivat: nu mai primește depuneri';

  @override
  String get goalsErrorCurrency =>
      'Contul trebuie să fie în moneda obiectivului';

  @override
  String get goalsDelete => 'Șterge obiectivul';

  @override
  String goalsDeleteTitle(String name) {
    return 'Ștergi $name?';
  }

  @override
  String get goalsDeleteBody => 'Obiectivul și depunerile lui vor fi șterse.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Acest obiectiv are $amount economisiți';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Alege în ce cont se întorc banii înainte să-l ștergi.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Retrage și șterge';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Nu ai un cont în $currency. Creează unul ca să-ți recuperezi banii.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Acest obiectiv are bani. Retrage-i într-un cont înainte să-l ștergi.';

  @override
  String get loginBiometric => 'Față sau amprentă';

  @override
  String get unlockOfferTitle =>
      'Data viitoare te conectezi cu fața sau amprenta?';

  @override
  String get unlockOfferBody =>
      'Telefonul tău verifică dacă ești tu. MoneyMap nu vede și nu păstrează niciodată datele tale biometrice.';

  @override
  String get unlockOfferEnableFace => 'Activează fața';

  @override
  String get unlockOfferEnableFingerprint => 'Activează amprenta';

  @override
  String get unlockOfferLater => 'Nu acum';

  @override
  String unlockHello(String name) {
    return 'Salut, $name';
  }

  @override
  String get unlockHelloAlone => 'Salut';

  @override
  String get unlockPrivacy =>
      'Validat de telefonul tău · nu păstrăm date biometrice';

  @override
  String get unlockReason => 'Deschide sesiunea MoneyMap';

  @override
  String get unlockUseFace => 'Folosește fața';

  @override
  String get unlockUseFingerprint => 'Folosește amprenta';

  @override
  String get unlockPassword => 'Parolă';

  @override
  String get settingsLogout => 'Deconectează-te';

  @override
  String get settingsLogoutTitle => 'Te deconectezi?';

  @override
  String get settingsLogoutBody =>
      'Ca să te conectezi din nou pe acest telefon vei avea nevoie de parolă. Deblocarea cu fața sau amprenta se dezactivează.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Cât costă?';

  @override
  String get affordCategory => 'Categorie';

  @override
  String get affordNoCategory => 'Fără categorie';

  @override
  String get affordAnalyze => 'Analizează';

  @override
  String get affordYesTitle => 'Îți permiți';

  @override
  String affordYesLeft(String amount) {
    return 'Ți-ar rămâne $amount după toate';
  }

  @override
  String get affordNotYetTitle => 'Încă nu';

  @override
  String affordNotYetMissing(String amount) {
    return 'Îți lipsesc $amount';
  }

  @override
  String get affordAvailable => 'Disponibil pentru această cumpărătură';

  @override
  String get affordBalance => 'Sold azi';

  @override
  String get affordPending => 'De plătit';

  @override
  String get affordPlannedSavings => 'Economii planificate';

  @override
  String get affordGoalContributions => 'Obiective';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Venituri care mai vin';

  @override
  String get affordVariableLeft => 'Cheltuieli variabile rămase';

  @override
  String get affordBreakdownNote =>
      'Scădem doar cheltuielile variabile pentru zilele rămase din perioadă.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se amână cu $count de luni',
      few: 'Se amână cu $count luni',
      one: 'Se amână cu 1 lună',
      zero: 'Fără întârziere',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Fără ritm de economisire';

  @override
  String affordNotYetWhen(String month) {
    return 'L-ai putea cumpăra în $month';
  }

  @override
  String get affordCurveToday => 'Azi';

  @override
  String get affordCurveSavings => 'Economiile tale';

  @override
  String get affordCurvePrice => 'Preț';

  @override
  String get affordCurveNote =>
      'Curba pornește de la disponibil, nu de la sold: include deja salariul care mai vine.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Economiile tale cresc cu $surplus pe lună și ajung la $amount în $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Cu veniturile și cheltuielile actuale socoteala nu iese. Ajustează plățile recurente sau economiile ca să vezi o dată.';

  @override
  String get affordGoalsInfo => 'Dacă l-ai plăti din obiective:';

  @override
  String get affordLimitedHistory =>
      'Încă nu există luni complete de istoric: cheltuielile variabile se estimează din luna curentă.';

  @override
  String get affordMonthly => 'Pe lună';

  @override
  String affordPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String get affordMonthlyIncome => 'Venituri';

  @override
  String get affordMonthlyExpenses => 'Cheltuieli';

  @override
  String get affordMonthlyGoals => 'Obiective';

  @override
  String get affordMonthlySavings => 'Economii';

  @override
  String get affordMonthlySurplus => 'Îți rămân';

  @override
  String get affordEstimate => 'E o estimare, nu un sfat.';

  @override
  String get affordEmpty =>
      'Scrie prețul și atinge Analizează ca să vezi dacă îți permiți după venituri și cheltuieli. Nu se salvează nimic.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty => 'Prima ta Money Story vine când se încheie luna.';

  @override
  String get storyFirstMonth =>
      'E prima ta lună în această monedă: încă nu există o lună anterioară cu care să comparăm.';

  @override
  String get storyRate => 'economii';

  @override
  String storyRateLabel(String rate) {
    return 'Ai economisit $rate din ce a intrat';
  }

  @override
  String get storyIncome => 'Ai câștigat';

  @override
  String get storyExpense => 'Ai cheltuit';

  @override
  String get storySavings => 'Ai economisit';

  @override
  String get storyDeficit => 'Ai cheltuit prea mult';

  @override
  String get storyMapEntry => 'Cum ți-a mers luna trecută';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Economii';

  @override
  String get storySame => '= la fel';

  @override
  String storyTopBefore(String category) {
    return 'Cea mai mare cheltuială luna trecută · $category';
  }

  @override
  String get storyGoalsBefore => 'Depuneri în obiective luna trecută';

  @override
  String storySummary(String month, String income, String expense) {
    return 'În $month au intrat $income și au ieșit $expense.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Ai economisit $savings: $rate % din ce a intrat.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Au ieșit cu $deficit mai mult decât a intrat. Iată ceva la care poate vrei să te uiți.';
  }

  @override
  String get storyBalanced => 'A ieșit cât a intrat.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Cea mai mare cheltuială a fost $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Ai depus $amount în obiectivele tale.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Au intrat cu $difference mai mult decât în $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Au intrat cu $difference mai puțin decât în $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'A intrat cât în $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Ai economisit cu $difference mai mult decât în $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Ai economisit cu $difference mai puțin decât în $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Ai economisit cât în $month.';
  }

  @override
  String get settingsPersonalization => 'Personalizare';

  @override
  String get settingsCategories => 'Categorii';

  @override
  String get settingsBiometric => 'Față sau amprentă';

  @override
  String get settingsPassword => 'Parolă';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsSaveFailed =>
      'Nu am putut salva modificarea. Încearcă din nou';

  @override
  String get settingsTheme => 'Temă';

  @override
  String get settingsThemeSystem => 'Ca telefonul';

  @override
  String get settingsThemeLight => 'Luminoasă';

  @override
  String get settingsThemeDark => 'Întunecată';

  @override
  String get settingsAccent => 'Culoare de accent';

  @override
  String get settingsPrivateMode => 'Deschide cu sumele ascunse';

  @override
  String get settingsPrivateModeHint => 'Se vede „•••” până atingi ochiul';

  @override
  String get settingsWeekStart => 'Săptămâna începe';

  @override
  String get settingsWeekMonday => 'Luni';

  @override
  String get settingsWeekSunday => 'Duminică';

  @override
  String get settingsWeekStartHint =>
      'Alege ziua în care începe săptămâna ta. Se folosește în calendare și în rezumatele săptămânale.';

  @override
  String get settingsLanguage => 'Limbă';

  @override
  String get settingsLanguageHint =>
      'Se aplică imediat. Cu „Sistem” se folosește limba telefonului.';

  @override
  String get settingsLanguageOnly => 'Deocamdată MoneyMap e doar în spaniolă.';

  @override
  String get settingsLanguageSystem => 'Sistem';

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
  String get profileFirstName => 'Prenume';

  @override
  String get profileLastName => 'Nume';

  @override
  String get profileDisplayName => 'Cum vrei să-ți spunem?';

  @override
  String get profileEmail => 'E-mail';

  @override
  String get profileCountry => 'Țară';

  @override
  String get profileCity => 'Oraș';

  @override
  String get profileOccupation => 'Ocupație';

  @override
  String get profileRequired => 'Această informație este obligatorie';

  @override
  String get profileSave => 'Salvează';

  @override
  String get occupationStudent => 'Student';

  @override
  String get occupationEmployee => 'Angajat';

  @override
  String get occupationSelfEmployed => 'Independent';

  @override
  String get occupationEntrepreneur => 'Antreprenor';

  @override
  String get occupationUnemployed => 'Fără loc de muncă';

  @override
  String get occupationRetired => 'Pensionar';

  @override
  String get occupationOther => 'Altceva';

  @override
  String get categoriesNew => 'Categorie nouă';

  @override
  String get categoriesEdit => 'Editează categoria';

  @override
  String get categoriesExpenses => 'Cheltuieli';

  @override
  String get categoriesIncomes => 'Venituri';

  @override
  String get categoriesExpense => 'Cheltuială';

  @override
  String get categoriesIncome => 'Venit';

  @override
  String get categoriesName => 'Nume';

  @override
  String get categoriesIcon => 'Pictogramă';

  @override
  String get categoriesColor => 'Culoare';

  @override
  String get categoriesDelete => 'Șterge categoria';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Ștergi $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Tranzacțiile ei nu se pierd: rămân la „Fără categorie”.';

  @override
  String get categoriesErrorNameTaken => 'Ai deja o categorie cu acest nume';

  @override
  String get categoriesErrorTypeInUse =>
      'Are deja tranzacții: nu poate trece de la cheltuială la venit sau invers';

  @override
  String get categoriesErrorInUse =>
      'O cheltuială sau un venit fix o folosește. Schimbă-i categoria și încearcă din nou';

  @override
  String get settingsDeleteAccount => 'Șterge contul';

  @override
  String get deleteAccountTitle => 'Șterge contul';

  @override
  String get deleteAccountLead =>
      'Contul tău și toate datele (conturi, tranzacții, obiective și setări) se șterg în 30 de zile.';

  @override
  String get deleteAccountCancelHint =>
      'Dacă te conectezi din nou înainte de această dată, ștergerea se anulează.';

  @override
  String get deleteAccountSessions =>
      'Vei fi deconectat de pe toate dispozitivele.';

  @override
  String get deleteAccountPasswordLabel => 'Confirmă cu parola';

  @override
  String get deleteAccountConfirm => 'Șterge-mi contul';

  @override
  String get deleteAccountOr => 'sau confirmă cu';

  @override
  String get deleteAccountGoogleSemantics => 'Confirmă cu Google';

  @override
  String get deleteAccountAppleSemantics => 'Confirmă cu Apple';

  @override
  String get deleteAccountWrongPassword => 'Parola nu se potrivește';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Contul tău va fi șters pe $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Dacă te răzgândești, conectează-te înainte de această dată și ștergerea se anulează.';

  @override
  String get deleteAccountDoneOk => 'Am înțeles';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Orizont';

  @override
  String forecastDays(int days) {
    return '$days z';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days zile';
  }

  @override
  String get forecastToday => 'Azi';

  @override
  String forecastOnDate(String date) {
    return 'Pe $date vei avea';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount față de azi';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Sold estimat: azi $today, $d30 în 30 de zile, $d60 în 60 și $d90 în 90';
  }

  @override
  String get forecastAssumptionsTitle => 'DE UNDE VINE';

  @override
  String get forecastEvery30 => 'LA FIECARE 30 DE ZILE';

  @override
  String get forecastRowBalance => 'Ai azi';

  @override
  String get forecastRowBalanceSub => 'Soldul conturilor tale';

  @override
  String get forecastRowIncome => 'Venituri fixe';

  @override
  String get forecastRowIncomeSub => 'Cele scadente în următoarele 30 de zile';

  @override
  String get forecastRowExpenses => 'Plăți fixe';

  @override
  String get forecastRowExpensesSub =>
      'Cele scadente în următoarele 30 de zile';

  @override
  String get forecastRowGoals => 'Obiective';

  @override
  String get forecastRowGoalsSub => 'Ce pui deoparte în fiecare lună';

  @override
  String get forecastRowVariable => 'Zi de zi';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Media ultimelor $count de luni',
      few: 'Media ultimelor $count luni',
      one: 'Media ultimei luni',
      zero: 'Luna de până acum, raportată la 30 de zile',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Estimare după mediile tale · nu e o recomandare';

  @override
  String forecastGoesNegative(String date) {
    return 'În acest ritm, soldul tău ar scădea sub zero în jurul datei de $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Ai încă puțin istoric: estimarea se îmbunătățește cu mai multe tranzacții.';

  @override
  String get forecastNoAccounts =>
      'Adaugă un cont ca să vezi cum va arăta soldul.';

  @override
  String mapForecastTitle(String date) {
    return 'În 30 de zile · $date';
  }

  @override
  String get mapForecastToday => 'Ai azi';

  @override
  String get mapForecastIncome => 'Intră';

  @override
  String get mapForecastExpenses => 'Plăți fixe';

  @override
  String get mapForecastOpen => 'Deschide Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Perioadă';

  @override
  String get whatIfPeriodMonth => 'Lună';

  @override
  String get whatIfPeriodSemiMonthly => 'Jumătate de lună';

  @override
  String get whatIfPeriodWeekly => 'Săptămână';

  @override
  String get whatIfCurrency => 'Monedă';

  @override
  String get whatIfSource => 'De unde vin banii?';

  @override
  String get whatIfAllAccounts => 'Toate conturile';

  @override
  String get whatIfTotal => 'Totalul perioadei';

  @override
  String whatIfRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String get whatIfGeneral => 'Cum stai în general';

  @override
  String whatIfToday(String amount) {
    return 'Azi $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount față de real';
  }

  @override
  String get whatIfReset => 'Resetează';

  @override
  String get whatIfExpensesTitle => 'Cheltuieli';

  @override
  String get whatIfIncomeTitle => 'Venituri';

  @override
  String get whatIfOtherExpenses => 'Alte cheltuieli';

  @override
  String get whatIfOtherIncome => 'Alte venituri';

  @override
  String get whatIfNoCategory => 'Fără categorie';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajungi în $count de luni',
      few: 'Ajungi în $count luni',
      one: 'Ajungi în 1 lună',
      zero: 'Ai ajuns deja',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Niciodată';

  @override
  String get whatIfNothingSaved =>
      'Nu se salvează nimic: e o estimare, nu un sfat.';

  @override
  String whatIfAmountOf(String name) {
    return 'Suma pentru $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Ce se schimbă';

  @override
  String get whatIfKindIncome => 'Venit';

  @override
  String get whatIfKindExpense => 'Cheltuială fixă';

  @override
  String get whatIfKindGoal => 'Depunere obiectiv';

  @override
  String get whatIfKindSavings => 'Economii';

  @override
  String get whatIfIncomeUp => 'Crește';

  @override
  String get whatIfIncomeDown => 'Scade';

  @override
  String get whatIfExpenseAdd => 'O adaug';

  @override
  String get whatIfExpenseRemove => 'O scot';

  @override
  String get whatIfAmountMonthly => 'Cât pe lună?';

  @override
  String get whatIfAmountGoal => 'Depunere nouă pe lună';

  @override
  String get whatIfAmountSavings => 'Economii noi în perioadă';

  @override
  String get whatIfGoalPick => 'Obiectiv';

  @override
  String get whatIfNoGoals => 'Nu ai obiective active în această monedă';

  @override
  String whatIfChangeNumber(int number) {
    return 'Schimbarea $number';
  }

  @override
  String get whatIfSecond => 'A doua schimbare';

  @override
  String get whatIfRemove => 'Elimină această schimbare';

  @override
  String get whatIfSimulate => 'Simulează';

  @override
  String get whatIfEmpty =>
      'Alege ce se schimbă și atinge Simulează ca să vezi Safe to Spend, soldul și obiectivele înainte și după. Nu se salvează nimic.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend trece de la $before la $after';
  }

  @override
  String get whatIfBefore => 'Înainte';

  @override
  String get whatIfAfter => 'Cu schimbările';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Soldul la 30, 60 și 90 de zile. Înainte: $before. Cu schimbările: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Obiectivele tale';

  @override
  String whatIfGoalSame(String month) {
    return '$month · la fel';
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
      other: 'Se amână cu $count de luni',
      few: 'Se amână cu $count luni',
      one: 'Se amână cu 1 lună',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mai devreme cu $count de luni',
      few: 'Mai devreme cu $count luni',
      one: 'Mai devreme cu 1 lună',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Cu aceste schimbări, soldul tău ar scădea sub zero în jurul datei de $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Ipoteze: perioada $start – $end și economii de $before pe lună ($after cu schimbările). E o estimare, nu un sfat.';
  }

  @override
  String get whatIfErrorGoal => 'Obiectivul nu mai e disponibil: alege altul';

  @override
  String get menuTitle => 'Toate ecranele';

  @override
  String get menuOpen => 'Toate ecranele';

  @override
  String get menuSectionToday => 'Banii tăi azi';

  @override
  String get menuSectionMoney => 'Conturi și tranzacții';

  @override
  String get menuSectionPlans => 'Obiective și scenarii';

  @override
  String get menuSectionAccount => 'Contul tău';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Cont nou';

  @override
  String get menuIncome => 'Venituri fixe';

  @override
  String get menuFixedExpenses => 'Cheltuieli fixe';

  @override
  String get menuSoon => 'În curând';

  @override
  String menuSoonSemantics(String name) {
    return '$name, disponibil în curând';
  }

  @override
  String get movementsSearch => 'Caută';

  @override
  String get movementsFilters => 'Filtre';

  @override
  String get movementsClear => 'Șterge';

  @override
  String get movementsDates => 'Data';

  @override
  String get movementsDatesAll => 'Toate';

  @override
  String get movementsThisMonth => 'Luna aceasta';

  @override
  String get movementsLastMonth => 'Luna trecută';

  @override
  String get movementsRange => 'Interval';

  @override
  String get movementsCategory => 'Categorie';

  @override
  String get movementsAccount => 'Cont';

  @override
  String get movementsAllCategories => 'Toate';

  @override
  String get movementsShow => 'Vezi tranzacțiile';

  @override
  String get movementsThisWeek => 'Săptămâna aceasta';

  @override
  String get movementsLastWeek => 'Săptămâna trecută';

  @override
  String get movementsThisHalf => 'Jumătatea aceasta de lună';

  @override
  String get movementsLastHalf => 'Jumătatea anterioară de lună';

  @override
  String get movementsThisPeriod => 'Perioada aceasta';

  @override
  String get movementsLastPeriod => 'Perioada anterioară';

  @override
  String get budgetsTitle => 'Bugete';

  @override
  String get budgetsNew => 'Buget nou';

  @override
  String get budgetsNewTitle => 'Buget nou';

  @override
  String get budgetsEditTitle => 'Editează bugetul';

  @override
  String get budgetsEmpty =>
      'Încă nu ai bugete. Pune o limită lunară unei categorii și vezi în ce ritm cheltuiești.';

  @override
  String get budgetsNotFound => 'Nu am găsit acest buget.';

  @override
  String get budgetsCategory => 'Categorie';

  @override
  String get budgetsNoFreeCategory =>
      'Toate categoriile tale de cheltuieli au deja buget în această monedă.';

  @override
  String get budgetsErrorCategory => 'Alege o categorie de cheltuieli';

  @override
  String get budgetsLimit => 'Limită lunară';

  @override
  String get budgetsRepeats => 'Se repetă în fiecare lună';

  @override
  String get budgetsAlerts => 'Alertă la 80 % și la 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Nu schimbă Safe to Spend. Ce nu cheltuiești nu se reportează luna următoare.';

  @override
  String get budgetsCreate => 'Creează bugetul';

  @override
  String get budgetsSave => 'Salvează modificările';

  @override
  String get budgetsDelete => 'Șterge bugetul';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Ștergi bugetul pentru $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Cheltuielile tale nu se schimbă; doar nu mai vezi limita și ritmul.';

  @override
  String get budgetsErrorPlanLimit => 'Planul tău nu permite mai multe bugete';

  @override
  String get budgetsErrorExists => 'Categoria are deja buget în această monedă';

  @override
  String get budgetsPaceOnTrack => 'În ritm';

  @override
  String get budgetsPaceABitFast => 'Puțin cam repede';

  @override
  String get budgetsPaceTooFast => 'Prea repede';

  @override
  String get budgetsOverspent => 'Ai depășit';

  @override
  String get budgetsPaceTooEarly => 'Ritmul apare din a patra zi a lunii.';

  @override
  String get budgetsProjection => 'Final de lună ≈';

  @override
  String get budgetsProjectionLead => 'În acest ritm ai încheia luna la';

  @override
  String get budgetsLeft => 'Îți rămân';

  @override
  String get budgetsOverBy => 'Ai depășit cu';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Luna: ziua $day din $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Luna la $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Fiecare buget pornește de la zero la începutul lunii.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % folosit; luna e la $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Cheltuielile tale și estimarea pentru final de lună, lângă ritmul ideal până la limită';

  @override
  String get budgetsChartSpent => 'Cheltuielile tale';

  @override
  String get budgetsChartIdeal => 'Ritm ideal';

  @override
  String get placeholderBudgetsTitle => 'Bugete';

  @override
  String goalsForecast(String name, String month) {
    return 'În ritmul actual vei atinge $name în $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Întârziat: în ritmul actual îl atingi în $month.';
  }

  @override
  String get goalsForecastNone => 'Fă o depunere ca să estimăm când îl atingi.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'pe săptămână',
      'semi_monthly': 'la jumătate de lună',
      'other': 'pe lună',
    });
    return 'Ca să ajungi la data ta, depune $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'În acest ritm data e prea departe. Depune mai mult ca s-o estimăm.';

  @override
  String get goalsReached => 'Ai reușit!';

  @override
  String get goalsEstimated => 'Estimată';

  @override
  String get goalsLeft => 'Mai lipsesc';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de luni',
      few: '$count luni',
      one: '1 lună',
      zero: 'Luna aceasta',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Transferă';

  @override
  String get transferFrom => 'Din';

  @override
  String get transferTo => 'În';

  @override
  String transferNoDestination(String currency) {
    return 'Nu ai alt cont în $currency';
  }

  @override
  String get transferNote =>
      'Doar între conturi în aceeași monedă. Nu schimbă Safe to Spend.';

  @override
  String get transferSave => 'Transferă';

  @override
  String get transferSaved => 'Transfer înregistrat';

  @override
  String get transferErrorCurrency =>
      'Ambele conturi trebuie să fie în aceeași monedă';

  @override
  String get transferErrorAccount =>
      'Unul dintre conturi nu mai există. Alege altul.';

  @override
  String get recurringIncomeTitle => 'Venituri fixe';

  @override
  String get recurringExpenseTitle => 'Cheltuieli fixe';

  @override
  String get recurringNewIncome => 'Venit fix nou';

  @override
  String get recurringNewExpense => 'Cheltuială fixă nouă';

  @override
  String get recurringEditTitle => 'Editează';

  @override
  String get recurringIncomeEmpty =>
      'Încă nu ai venituri fixe. Adaugă salariul ca Safe to Spend să știe când intră.';

  @override
  String get recurringExpenseEmpty =>
      'Încă nu ai cheltuieli fixe. Adaugă chiria, facturile sau abonamentele.';

  @override
  String get recurringWeekly => 'În fiecare săptămână';

  @override
  String get recurringBiweekly => 'La fiecare două săptămâni';

  @override
  String get recurringMonthly => 'În fiecare lună';

  @override
  String get recurringYearly => 'În fiecare an';

  @override
  String recurringNextDue(String date) {
    return 'Următoarea: $date';
  }

  @override
  String get recurringMarkPaid => 'Marchează ca plătit';

  @override
  String get recurringMarkReceived => 'Marchează ca primit';

  @override
  String get recurringPayBody =>
      'Se înregistrează azi, cu suma lui, în contul pe care îl alegi și trece la următoarea scadență.';

  @override
  String get recurringPayConfirm => 'Înregistrează';

  @override
  String get recurringPaid => 'Înregistrat';

  @override
  String get recurringSkip => 'L-am plătit deja în altă parte';

  @override
  String get recurringSkipIncome => 'L-am primit deja în altă parte';

  @override
  String get recurringSkipped => 'A trecut la următoarea scadență';

  @override
  String get recurringDescription => 'Ce este?';

  @override
  String get recurringIncomeHint => 'Salariu';

  @override
  String get recurringExpenseHint => 'Chirie';

  @override
  String get recurringAccount => 'Cont';

  @override
  String get recurringAmount => 'Sumă';

  @override
  String get recurringFrequency => 'Se repetă';

  @override
  String get recurringStart => 'Prima scadență';

  @override
  String get recurringErrorDescription => 'Scrie ce este';

  @override
  String get recurringErrorCategory => 'Alege o categorie';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend îl scade cât timp e restant în perioadă. Moneda e cea a contului.';

  @override
  String get recurringCreate => 'Salvează';

  @override
  String get recurringDelete => 'Oprește';

  @override
  String recurringDeleteTitle(String name) {
    return 'Oprești $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Nu mai ajunge la scadență. Tranzacțiile deja înregistrate rămân.';

  @override
  String get recurringErrorPlanLimit =>
      'Planul tău nu permite mai multe plăți recurente';

  @override
  String get recurringNotFound => 'Nu am găsit această plată recurentă.';

  @override
  String get moneySettingsTitle => 'Monedă și economii';

  @override
  String get moneySettingsMain => 'Moneda principală';

  @override
  String get moneySettingsMainHint =>
      'E cea pe care Map și rapoartele o arată prima. O alegi din Monedele mele.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Folosești $code ca monedă principală?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Sumele tale nu se schimbă: se schimbă doar moneda pe care o vezi prima.';

  @override
  String get moneySettingsChange => 'Schimbă';

  @override
  String get moneySettingsMine => 'Monedele mele';

  @override
  String get moneySettingsAdd => 'Adaugă monedă';

  @override
  String moneySettingsRemove(String code) {
    return 'Elimină $code';
  }

  @override
  String get moneySettingsLockedMain => 'E moneda ta principală';

  @override
  String get moneySettingsLockedAccounts => 'Are conturi active';

  @override
  String get moneySettingsSavings => 'Economii planificate';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Ce pui deoparte în fiecare perioadă, în $code. Safe to Spend îl scade; 0 dacă nu pui nimic deoparte.';
  }

  @override
  String get moneySettingsSaved => 'Salvat';

  @override
  String get moneySettingsErrorInUse =>
      'Nu se poate elimina: e cea principală sau are conturi active';

  @override
  String get noticesSettingsTitle => 'Notificări';

  @override
  String get noticeMoneyStory => 'Money Story lunar';

  @override
  String get noticeRecurring => 'Plăți care urmează';

  @override
  String get noticeGoalMilestone => 'Etapele obiectivelor';

  @override
  String get noticeGoalAchieved => 'Obiectiv atins';

  @override
  String get noticeBudgetThreshold => 'Buget la 80 %';

  @override
  String get noticeBudgetExceeded => 'Buget depășit';

  @override
  String get noticeSecurity => 'Securitatea contului tău';

  @override
  String get noticeAlwaysOn => 'Mereu activ';

  @override
  String get noticeSaveError =>
      'Nu am putut salva modificarea. Încearcă din nou.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de necitite',
      few: '$count necitite',
      one: '1 necitită',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Totul citit';

  @override
  String get inboxMarkRead => 'Marchează tot ca citit';

  @override
  String get inboxMarkError =>
      'Nu le-am putut marca drept citite. Încearcă din nou.';

  @override
  String get inboxSettings => 'Setări notificări';

  @override
  String get inboxEmpty =>
      'Încă nu ai notificări. Aici vei vedea obiectivele, bugetele și plățile care urmează.';

  @override
  String get inboxMore => 'Vezi notificările anterioare';

  @override
  String get inboxUnreadLabel => 'Necitite';

  @override
  String get inboxToday => 'Azi';

  @override
  String get inboxYesterday => 'Ieri';

  @override
  String get voiceTitle => 'Înregistrare vocală';

  @override
  String get voiceDictate => 'Dictează';

  @override
  String get voiceStop => 'Oprește';

  @override
  String get voiceHint =>
      'Atinge microfonul și spune cheltuiala sau venitul, de exemplu: „Prânz 35 cu Visa”.';

  @override
  String get voiceListening =>
      'Ascult… atinge ca să oprești (până la 60 de secunde).';

  @override
  String get voiceProcessing => 'Înțelegem ce ai spus…';

  @override
  String get voiceCancel => 'Anulează';

  @override
  String get voiceWriteLabel => 'Sau scrie';

  @override
  String get voiceWriteHint => 'Taxi 20 numerar';

  @override
  String get voiceSend => 'Trimite';

  @override
  String get voicePrivacy =>
      'Audio nu se păstrează · soldurile tale nu ajung la AI';

  @override
  String get voiceConfirmTitle => 'Verifică și confirmă';

  @override
  String get voiceCategory => 'Categorie';

  @override
  String get voiceAccount => 'Cont';

  @override
  String get voiceDate => 'Data';

  @override
  String get voiceToday => 'Azi';

  @override
  String get voiceMissing => 'Lipsește';

  @override
  String get voiceMissingAmount => 'Lipsește suma';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Nu ai un cont în $currency. Creezi unul sau îl înregistrezi în alt cont?';
  }

  @override
  String get voiceCreateAccount => 'Creează un cont';

  @override
  String get voiceOtherAccount => 'Înregistrează în alt cont';

  @override
  String get voiceCorrect => 'Corectează';

  @override
  String get voiceConfirm => 'Confirmă';

  @override
  String get voiceErrorMic =>
      'Ca să dictezi, permite microfonul din setările telefonului.';

  @override
  String get voiceErrorFailed =>
      'Nu am înțeles ce ai spus. Încearcă din nou sau scrie.';

  @override
  String get voiceErrorPlanLimit =>
      'Ai folosit deja dictările planului tău luna aceasta.';

  @override
  String get voiceErrorAudio =>
      'Nu am putut trimite înregistrarea. Înregistrează din nou, până la 60 de secunde.';

  @override
  String get voiceErrorQueue =>
      'Înregistrarea vocală nu e disponibilă acum. Încearcă din nou puțin mai târziu.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used din $limit dictări folosite luna aceasta';
  }

  @override
  String voiceListHint(int count) {
    return 'Fraza ta avea $count tranzacții. Atinge una ca s-o corectezi.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Confirmă $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de tranzacții înregistrate',
      few: '$count tranzacții înregistrate',
      one: 'Tranzacție înregistrată',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plan';

  @override
  String get plansTitle => 'Planuri';

  @override
  String get plansClose => 'Închide';

  @override
  String get plansBilling => 'Cum plătești';

  @override
  String get plansMonthly => 'Lunar';

  @override
  String get plansYearly => 'Anual';

  @override
  String get plansFree => 'Gratuit';

  @override
  String get plansPerMonth => 'pe lună';

  @override
  String get plansPerYear => 'pe an';

  @override
  String plansSaving(String pct) {
    return 'Economisești $pct %';
  }

  @override
  String get plansUnlimited => 'Nelimitat';

  @override
  String get plansCash => 'Numerar';

  @override
  String get plansIncluded => 'Inclus';

  @override
  String get plansNotIncluded => 'Neinclus';

  @override
  String get plansCurrent => 'Planul tău';

  @override
  String plansYourPlan(String name) {
    return 'Planul tău: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used din $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Ai atins limita planului la: $features';
  }

  @override
  String get plansFeature => 'Ce include';

  @override
  String plansChoose(String name) {
    return 'Alege $name';
  }

  @override
  String get plansSoon =>
      'În curând vei putea plăti un plan din aplicație. Deocamdată toată lumea folosește planul Gratuit.';

  @override
  String get plansKeepFree => 'Rămân pe Gratuit';

  @override
  String get plansStatusTrial => 'În perioada de probă';

  @override
  String get plansStatusGrace => 'Verifică plata';

  @override
  String get plansStatusOnHold =>
      'Plată în așteptare: ai limitele planului Gratuit';

  @override
  String categoriesMore(int count) {
    return 'Mai multe ($count)';
  }

  @override
  String get categoriesFewer => 'Mai puține';

  @override
  String get statusNotFoundCode => 'Eroare 404';

  @override
  String get statusNotFoundTitle => 'Acest ecran nu există';

  @override
  String get statusNotFoundBody =>
      'Poate linkul e greșit sau ecranul a fost mutat.';

  @override
  String get statusNotFoundHome => 'Mergi la Map';

  @override
  String get planLimitTitle => 'Ai atins limita planului tău';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used din $limit. Schimbă planul ca să ai mai multe.';
  }

  @override
  String get planLimitSeePlans => 'Vezi planurile';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Îți mai rămân $left din $limit luna aceasta';
  }

  @override
  String plansChanged(String name) {
    return 'Gata: acum ai planul $name';
  }

  @override
  String get plansNoCharge =>
      'Fără costuri deocamdată: schimbarea e imediată și poți reveni oricând.';

  @override
  String plansChooseFree(String name) {
    return 'Revino la $name';
  }

  @override
  String get plansChangeError =>
      'Nu am putut schimba planul. Încearcă din nou.';

  @override
  String get plansDowngradeNote =>
      'Dacă treci la un plan mai mic nu se șterge nimic: ce ai rămâne, dar nu vei putea crea altceva până nu te încadrezi în limită.';

  @override
  String get recurringCurrency => 'Monedă';

  @override
  String get recurringPayWith => 'Cu ce cont plătești?';

  @override
  String get recurringPayPickAccount => 'Alege contul cu care plătești';

  @override
  String get errorAccountInsufficient => 'Contul nu are sold suficient';

  @override
  String get goalsErrorNameTaken => 'Ai deja un obiectiv cu acest nume';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count de notificări necitite',
      few: '$count notificări necitite',
      one: '1 notificare necitită',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Scadent pe $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ai $count de plăți pentru azi',
      few: 'Ai $count plăți pentru azi',
      one: 'Ai o plată pentru azi',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Plătește acum și alege contul: numerar sau card.';

  @override
  String get mapDuePay => 'Plătește';

  @override
  String get mapForecastVariable =>
      'Scade și cheltuielile de zi cu zi, pe lună:';

  @override
  String get voiceNotInPlanTitle =>
      'Înregistrarea vocală face parte din planurile plătite';

  @override
  String get voiceNotInPlanBody =>
      'Cu Premium dictezi cheltuielile și veniturile, iar MoneyMap le înregistrează pentru tine.';

  @override
  String get categoriesErrorEmoji =>
      'Numele categoriei nu are emoji: pictograma o identifică deja';

  @override
  String recurringOverdue(String date) {
    return 'Scadent pe $date';
  }

  @override
  String get recurringDueToday => 'Scadent azi';

  @override
  String recurringDueOn(String date) {
    return 'Scadent pe $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Se plătește după cea din $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Ai deja unul la fel: același nume, aceeași sumă și frecvență';

  @override
  String get onboardingCardBalanceRequired =>
      'Scrie soldul cardului, chiar dacă e 0';

  @override
  String mapThisMonth(String month) {
    return '$month · luna aceasta';
  }

  @override
  String get mapPastMonthNote =>
      'Ce a intrat, a ieșit și ce ai economisit în luna aceea. Safe to Spend și De plătit sunt doar pentru luna curentă.';

  @override
  String get mapPastMonthBalance => 'Sold la final de lună';

  @override
  String mapPastMonthMovements(String month) {
    return 'Vezi tranzacțiile din $month';
  }

  @override
  String get mapBackToNow => 'Înapoi la luna aceasta';

  @override
  String get receiptTitle => 'Bon';

  @override
  String get receiptAttach => 'Atașează poza bonului';

  @override
  String get receiptCamera => 'Fă o poză';

  @override
  String get receiptGallery => 'Alege din galerie';

  @override
  String get receiptReplace => 'Schimbă poza';

  @override
  String get receiptRemove => 'Elimină';

  @override
  String get receiptAttached => 'Bon salvat';

  @override
  String get receiptRemoved => 'Bon eliminat';

  @override
  String get receiptLoadError =>
      'Nu am putut încărca poza. Atinge ca să încerci din nou.';

  @override
  String get receiptErrorInvalid =>
      'Poza trebuie să fie JPEG, PNG sau WebP, de până la 5 MB';

  @override
  String get receiptSemantics => 'Poza bonului. Atinge ca s-o vezi mare.';

  @override
  String get quickAddNeedBoth =>
      'Scrie suma și alege o categorie ca să salvezi';

  @override
  String get quickAddNeedAmount => 'Scrie suma ca să salvezi';

  @override
  String get quickAddNeedCategory => 'Alege o categorie ca să salvezi';

  @override
  String get receiptAttachOptional => 'Atașează bonul';

  @override
  String get receiptOptional => 'Opțional';

  @override
  String get receiptAttachedLabel => 'Bon atașat';

  @override
  String get receiptReminderTitle => 'Salvezi fără bon?';

  @override
  String get receiptReminderBody =>
      'Îți recomandăm să încarci poza bonului sau a facturii: așa ai dovada fiecărei cheltuieli. O poți atașa acum sau mai târziu, din cheltuială.';

  @override
  String get receiptReminderSkip => 'Salvează fără bon';

  @override
  String get receiptReminderAttach => 'Atașează bonul';

  @override
  String get receiptReminderDontShow => 'Nu mai afișa';

  @override
  String get agendaErrorNotFound =>
      'Evenimentul nu a fost găsit sau a fost şters.';

  @override
  String get agendaErrorValidation => 'Datele evenimentului nu sunt valide.';

  @override
  String get agendaLoadError => 'Nu s-a putut încărca activitatea.';

  @override
  String get agendaFormLoadError => 'Nu s-a putut încărca evenimentul.';

  @override
  String get agendaEventNotFound => 'Eveniment negăsit';

  @override
  String get agendaDetailTitle => 'Detalii activitate';

  @override
  String get agendaNewTitle => 'Activitate nouă';

  @override
  String get agendaEditTitle => 'Editare activitate';

  @override
  String get agendaSettingsTitle => 'Setări agendă';

  @override
  String get agendaSync => 'Sincronizare';

  @override
  String get agendaSettingsTooltip => 'Setări';

  @override
  String get agendaFilters => 'Filtre';

  @override
  String get agendaCreate => 'Creare activitate';

  @override
  String get agendaSaveChanges => 'Salvează modificările';

  @override
  String get agendaSaving => 'Se salvează...';

  @override
  String get agendaDelete => 'Şterge';

  @override
  String get agendaEdit => 'Editare';

  @override
  String get agendaCancel => 'Anulează';

  @override
  String get agendaSeeAll => 'Vezi toate';

  @override
  String get agendaApplyFilters => 'Aplică filtre';

  @override
  String get agendaClearFilters => 'Goleşte';

  @override
  String get agendaViewList => 'Listă';

  @override
  String get agendaViewCalendar => 'Calendar';

  @override
  String get agendaViewDay => 'Zi';

  @override
  String get agendaFilterAll => 'Toate';

  @override
  String get agendaFilterActivities => 'Activități';

  @override
  String get agendaFilterPayments => 'Plăți';

  @override
  String get agendaBackToCalendar => 'Ínapoi la calendar';

  @override
  String get agendaEmptyTitle => 'Niciun eveniment programat';

  @override
  String get agendaEmptyBody =>
      'Atinge \"+\" pentru a crea o nouă activitate sau o amintire.';

  @override
  String get agendaPaymentsSection => 'Plăți fixe programate';

  @override
  String get agendaToday => 'Astăzi';

  @override
  String get agendaTomorrow => 'Mâine';

  @override
  String agendaNextDue(String date) {
    return 'Următoarea scadență: $date';
  }

  @override
  String get agendaPayment => 'Plată';

  @override
  String get agendaUpcomingEvents => 'Evenimente viitoare';

  @override
  String get agendaNoUpcomingEvents => 'Niciun eveniment viitor.';

  @override
  String get agendaFieldDate => 'Data';

  @override
  String get agendaFieldSchedule => 'Program';

  @override
  String get agendaFieldRecurrence => 'Recurența';

  @override
  String get agendaFieldDescription => 'Descriere';

  @override
  String get agendaFieldFrom => 'De la';

  @override
  String get agendaFieldUntil => 'Până la';

  @override
  String get agendaTitleLabel => 'Titlu *';

  @override
  String get agendaTitleHint => 'Ex.: antrenament, întâlnire cu clientul';

  @override
  String get agendaTitleRequired => 'Titlul este obligatoriu';

  @override
  String get agendaTitleMaxLength => 'Maximum 120 caractere';

  @override
  String get agendaDescriptionLabel => 'Descriere (opțională)';

  @override
  String get agendaDescriptionHint => 'Adaugă note sau detalii...';

  @override
  String get agendaActivityTypeLabel => 'Tip de activitate';

  @override
  String get agendaRepeatLabel => 'Repetă (opțional)';

  @override
  String get agendaSchedulePayment => 'Programează o plată';

  @override
  String get agendaRecurrenceNone => 'Nu se repetă';

  @override
  String get agendaRecurrenceWeekly => 'Săptămânal';

  @override
  String get agendaRecurrenceMonthly => 'Lunar';

  @override
  String get agendaRecurrenceYearly => 'Anual';

  @override
  String get agendaReminderNone => 'Nicio amintire';

  @override
  String get agendaReminderAtEvent => 'La momentul evenimentului';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minute înainte';
  }

  @override
  String get agendaReminderHour => '1 oră înainte';

  @override
  String agendaReminderHours(int hours) {
    return '$hours ore înainte';
  }

  @override
  String get agendaReminderDay => '1 zi înainte';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Studiu';

  @override
  String get agendaWork => 'Muncă';

  @override
  String get agendaMeeting => 'Întâlnire';

  @override
  String get agendaAppointment => 'Programare';

  @override
  String get agendaPersonal => 'Personal';

  @override
  String get agendaOther => 'Altele';

  @override
  String get agendaDeleteTitle => 'Ştergi această activitate?';

  @override
  String agendaDeleteBody(String title) {
    return 'Această acțiune nu poate fi anulată. Toate aparițiile viitoare ale \"$title\" vor fi şterse.';
  }

  @override
  String get agendaExternalCalendar => 'Calendar extern';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Îne curând';

  @override
  String get agendaRemindersSection => 'Amintiri';

  @override
  String get agendaRemindersTitle => 'Amintiri pentru activități';

  @override
  String get agendaRemindersLead =>
      'Primește notificări înainte ca activitățile tale să înceapă';

  @override
  String get agendaLeadTime => 'Timp de avans';

  @override
  String get agendaDefaultView => 'Vizualizare implicită';

  @override
  String get agendaViewListDay => 'Listă grupată pe zile';

  @override
  String get agendaViewCalendarMonth => 'Calendar lunar';

  @override
  String get agendaSyncConnect => 'Conectează-ți calendarul';

  @override
  String get agendaSyncBody =>
      'Sincronizează-ți evenimentele cu calendare externe pentru a-ți vedea activitățile și finanțele într-un singur loc.';

  @override
  String get agendaSyncPhase2 => 'Integrare în dezvoltare (Faza 2)';

  @override
  String get agendaActivity => 'Activitate';

  @override
  String get agendaReminder => 'Amintire';

  @override
  String get agendaCalendars => 'Calendare';

  @override
  String get agendaMyCalendar => 'Calendarul meu';

  @override
  String get agendaErrorNetwork => 'Verifică conexiunea şi încearcă din nou';
}
