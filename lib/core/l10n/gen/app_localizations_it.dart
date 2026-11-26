// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Indietro';

  @override
  String get commonComingSoon => 'Presto disponibile';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Importo nascosto';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Nessuna connessione';

  @override
  String get errorUnknown => 'Qualcosa è andato storto. Riprova.';

  @override
  String get sessionExpired => 'La tua sessione è scaduta. Accedi di nuovo';

  @override
  String get registerTitle => 'Crea account';

  @override
  String get registerEmailTitle => 'La tua email';

  @override
  String get registerEmailSubtitle => 'Ti invieremo un link per confermarla';

  @override
  String get registerEmailInvalid => 'Controlla l\'email, manca qualcosa';

  @override
  String get registerEmailTaken => 'Questa email ha già un account';

  @override
  String get registerEmailTakenTitle => 'Hai già un account';

  @override
  String get registerEmailTakenBody => 'Accedi con la tua password';

  @override
  String get registerForgotPassword => 'Hai dimenticato la password?';

  @override
  String get registerSendLink => 'Invia link';

  @override
  String get verifyEmailTitle => 'Controlla la tua email';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Il link scade tra $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Tocca il link che ti abbiamo inviato';

  @override
  String get verifyEmailContinue => 'Ho confermato · Continua';

  @override
  String get verifyEmailResend => 'Invia di nuovo il link';

  @override
  String verifyEmailResendIn(String time) {
    return 'Invia di nuovo tra $time';
  }

  @override
  String get verifyEmailResent => 'Link inviato di nuovo';

  @override
  String get verifyEmailChange => 'Cambia email';

  @override
  String get verifyEmailNotSeenTitle => 'Non ancora confermata';

  @override
  String get verifyEmailNotSeenBody => 'Apri il link dalla tua email';

  @override
  String get verifyEmailExpiredTitle => 'Il link è scaduto';

  @override
  String get verifyEmailExpiredBody => 'Vale 5 minuti. Chiedine un altro.';

  @override
  String get verifyEmailSendNew => 'Invia un nuovo link';

  @override
  String get verifyEmailVerifiedTitle => 'Email confermata';

  @override
  String get verifyEmailVerifiedBody => 'Ora puoi creare il tuo account';

  @override
  String get verifyEmailVerifiedContinue => 'Continua';

  @override
  String get verifyEmailRestart => 'Conferma di nuovo la tua email';

  @override
  String get detailsTitle => 'I tuoi dati';

  @override
  String get resetEmailTitle => 'Hai dimenticato la password?';

  @override
  String get resetEmailSubtitle =>
      'Scrivi la tua email e ti invieremo un codice di 6 cifre per crearne una nuova';

  @override
  String get resetBackToLogin => 'Torna all\'accesso';

  @override
  String resetExpiresIn(int minutes) {
    return 'Se la tua email ha un account, ti invieremo un codice di 6 cifre. Scade tra $minutes min';
  }

  @override
  String get resetSendCode => 'Invia codice';

  @override
  String get resetCodeLabel => 'Codice di 6 cifre';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Il codice non corrisponde o è scaduto. Chiedine un altro';

  @override
  String get resetVerifyCode => 'Verifica codice';

  @override
  String get resetResendCode => 'Invia di nuovo il codice';

  @override
  String get resetCodeResent => 'Codice inviato di nuovo';

  @override
  String get resetDemoCode => 'Modalità demo: il codice è 123456';

  @override
  String get resetNewTitle => 'Crea la tua nuova password';

  @override
  String get resetNewSubtitle =>
      'Salvandola, verrai disconnesso dagli altri dispositivi';

  @override
  String get resetNewPasswordLabel => 'Nuova password';

  @override
  String get resetSave => 'Salva password';

  @override
  String get resetDoneTitle => 'Password aggiornata';

  @override
  String get resetDoneBody => 'Ora puoi accedere con la nuova password';

  @override
  String get resetSignIn => 'Accedi';

  @override
  String detailsEmailVerified(String email) {
    return '$email confermata';
  }

  @override
  String get registerFirstNameLabel => 'Nome';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Cognome';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'Email';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Password';

  @override
  String get registerPasswordConfirmLabel => 'Conferma password';

  @override
  String get registerPasswordsMatch => 'Le password coincidono';

  @override
  String get registerPasswordsDontMatch => 'Le password non coincidono';

  @override
  String get passwordShow => 'Mostra password';

  @override
  String get passwordHide => 'Nascondi password';

  @override
  String get registerPasswordStrengthWeak => 'Password debole';

  @override
  String get registerPasswordStrengthFair => 'Password accettabile';

  @override
  String get registerPasswordStrengthGood => 'Password sicura';

  @override
  String get registerPasswordStrengthStrong => 'Password molto sicura';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level di $total';
  }

  @override
  String get registerTermsPrefix => 'Accetto i ';

  @override
  String get registerTermsLink => 'Termini';

  @override
  String get registerTermsMiddle => ' e la ';

  @override
  String get registerPrivacyLink => 'Privacy policy';

  @override
  String get registerSubmit => 'Crea account';

  @override
  String get registerHaveAccount => 'Hai già un account? ';

  @override
  String get registerSignIn => 'Accedi';

  @override
  String get registerErrorRequired => 'Questo campo è obbligatorio';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Usa almeno $min caratteri';
  }

  @override
  String get registerErrorTermsOutdated =>
      'I termini sono cambiati. Aggiorna l\'app per accettarli';

  @override
  String get registerErrorVerificationExpired =>
      'La tua verifica è scaduta. Chiedi un nuovo link';

  @override
  String get registerErrorEmailNotVerified =>
      'La tua email non risulta ancora confermata';

  @override
  String get placeholderQuickAddTitle => 'Registra';

  @override
  String get placeholderSettingsTitle => 'Impostazioni';

  @override
  String get placeholderNoticesTitle => 'Notifiche';

  @override
  String get placeholderAccountsTitle => 'Conti';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Movimenti';

  @override
  String get navGoals => 'Obiettivi';

  @override
  String get navScenarios => 'Scenari';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Registra movimento';

  @override
  String get navMain => 'Home';

  @override
  String get mapProfile => 'Profilo e impostazioni';

  @override
  String get mapNotices => 'Notifiche';

  @override
  String get mapShowAmounts => 'Mostra importi';

  @override
  String get mapHideAmounts => 'Nascondi importi';

  @override
  String get mapCurrencies => 'Valuta';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'totale';

  @override
  String get mapIncome => 'Entrate';

  @override
  String get mapExpenses => 'Spese';

  @override
  String get mapPayables => 'Da pagare';

  @override
  String get mapOpenBreakdown => 'Vedi da dove viene il Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In linea · mancano $days giorni',
      one: 'In linea · manca 1 giorno',
      zero: 'In linea · ultimo giorno',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Mancano $days giorni',
      one: 'Manca 1 giorno',
      zero: 'Ultimo giorno del periodo',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Valuta principale';

  @override
  String get mapEstimate => 'Stima basata sui tuoi dati';

  @override
  String get mapNegative =>
      'I tuoi impegni del periodo superano il saldo disponibile';

  @override
  String get mapError => 'Non siamo riusciti a calcolare il tuo Safe to Spend';

  @override
  String get mapRetry => 'Riprova';

  @override
  String get mapEmptyTitle => 'La tua mappa è vuota';

  @override
  String get mapEmptyBody =>
      'Aggiungi le tue entrate per vedere quanto puoi spendere';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Indietro';

  @override
  String get safeToSpendBalance => 'Saldo attuale';

  @override
  String get safeToSpendRecurring => 'Pagamenti fissi';

  @override
  String get safeToSpendPlannedSavings => 'Risparmio previsto';

  @override
  String get safeToSpendGoals => 'Versamenti agli obiettivi';

  @override
  String get safeToSpendFree => 'Libero';

  @override
  String get safeToSpendEditSavings => 'Modifica il risparmio previsto';

  @override
  String get safeToSpendDefineSavings => 'Imposta';

  @override
  String get safeToSpendChart =>
      'Saldo attuale meno pagamenti fissi in sospeso, risparmio previsto e versamenti agli obiettivi: quello che resta libero';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Periodo dal $start al $end';
  }

  @override
  String get mapCash => 'Contanti';

  @override
  String get mapCard => 'Carta';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count altri',
      one: '+1 altro',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Vedi tutti i conti';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Carta •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Completa la tua mappa';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done di $total';
  }

  @override
  String get mapSetupIncome => 'Aggiungi le tue entrate';

  @override
  String get mapSetupFixedExpenses => 'Aggiungi le spese fisse';

  @override
  String get mapSetupFirstExpense => 'Registra la tua prima spesa';

  @override
  String get mapSetupDone => 'Fatto';

  @override
  String get mapBudgetsTitle => 'Budget';

  @override
  String get mapBudgetsEmpty =>
      'Imposta un limite mensile per una categoria e guarda a che ritmo spendi.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % usato';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Necessità';

  @override
  String get mapFlowLifestyle => 'Stile di vita';

  @override
  String get mapFlowGoals => 'Obiettivi';

  @override
  String get mapFlowAvailable => 'Disponibile';

  @override
  String get mapAllCurrencies => 'Tutte';

  @override
  String get mapAllNote => 'Ogni valuta separata, senza sommarle';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · principale';
  }

  @override
  String get mapNoAccounts =>
      'Aggiungi un conto per vedere quanto puoi spendere';

  @override
  String get loginLogoLabel => 'Logo di MoneyMap';

  @override
  String get loginEmailLabel => 'Email';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Password';

  @override
  String get loginSubmit => 'Accedi';

  @override
  String get loginOrContinueWith => 'oppure continua con';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continua con Google';

  @override
  String get loginAppleSemantics => 'Continua con Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Impossibile aprire Google su questo telefono';

  @override
  String get loginErrorGoogle =>
      'Google non ha confermato il tuo account. Riprova';

  @override
  String get loginErrorAppleUnavailable =>
      'Impossibile aprire Apple su questo telefono';

  @override
  String get loginErrorApple =>
      'Apple non ha confermato il tuo account. Riprova';

  @override
  String get profileTitle => 'Completa il tuo profilo';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'È passato troppo tempo. Accedi di nuovo con $provider';
  }

  @override
  String get profileErrorEmailRequired =>
      'Scrivi la tua email per creare l\'account';

  @override
  String get loginNewHere => 'Sei nuovo? ';

  @override
  String get loginCreateAccount => 'Crea account';

  @override
  String get loginErrorInvalidCredentials => 'Email o password errate';

  @override
  String get loginErrorRateLimited =>
      'Troppi tentativi. Attendi un momento e riprova';

  @override
  String onboardingStep(int step, int total) {
    return 'Passo $step di $total';
  }

  @override
  String get onboardingLoadError => 'Non siamo riusciti a caricare i tuoi dati';

  @override
  String get onboardingRetry => 'Riprova';

  @override
  String get onboardingContinue => 'Continua';

  @override
  String get onboardingErrorPlanLimit =>
      'Il tuo piano non consente un\'altra carta. Puoi aggiungerla più tardi da Piani';

  @override
  String get onboardingErrorCurrency =>
      'Questa valuta non è disponibile. Scegline un\'altra';

  @override
  String get onboardingErrorCategory =>
      'Non abbiamo trovato la categoria. Puoi aggiungerla più tardi';

  @override
  String get onboardingCountryTitle => 'In che paese vivi?';

  @override
  String get onboardingCountrySubtitle =>
      'In base al tuo paese ti suggeriamo la valuta e le banche';

  @override
  String get onboardingCountrySearch => 'Cerca paese';

  @override
  String get onboardingCountryEmpty => 'Non abbiamo trovato questo paese';

  @override
  String get onboardingSuggestedCurrency => 'Valuta suggerita';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banche',
      one: '1 banca',
      zero: 'Nessuna banca',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Scegli la tua valuta principale';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Suggerita per $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Cambia';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGGERITA';

  @override
  String get onboardingCurrencyFreePlan =>
      'Con il piano Gratuito usi 1 valuta.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Vedi le $count valute';
  }

  @override
  String get onboardingCurrencySeeLess => 'Vedi meno';

  @override
  String get onboardingCurrencyNoConversion =>
      'Puoi avere conti in altre valute. MoneyMap non le converte tra loro';

  @override
  String get onboardingAccountsTitle => 'Dove sono i tuoi soldi?';

  @override
  String get onboardingAccountsSubtitle => 'I tuoi contanti e le carte che usi';

  @override
  String get onboardingCash => 'Contanti';

  @override
  String onboardingCashLabel(String currency) {
    return 'Saldo in contanti in $currency';
  }

  @override
  String get onboardingCards => 'Le tue carte';

  @override
  String get onboardingCardsFreeChip => 'Gratuito · 1 carta';

  @override
  String get onboardingBankSearch => 'Cerca banca o portafoglio digitale';

  @override
  String get onboardingBankCustom => 'Personalizzata';

  @override
  String get onboardingErrorAmount =>
      'Controlla l\'importo: ha più decimali di quelli usati dalla valuta';

  @override
  String get onboardingErrorValidation => 'Controlla i dati e riprova';

  @override
  String get onboardingErrorIncomplete =>
      'Manca un passaggio: ti ci portiamo noi';

  @override
  String get onboardingBankOthers => 'Altre';

  @override
  String get onboardingBankAllTitle => 'Banche e portafogli digitali';

  @override
  String get onboardingCardSaved => 'Carta aggiunta';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Carta $bank che termina con $last4, aggiunta';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Piano Gratuito: 1 carta di 1 istituto. Per averne di più, guarda i piani';

  @override
  String get onboardingCardBankName => 'Banca o portafoglio digitale';

  @override
  String get onboardingCardLast4 => 'Ultime 4 cifre';

  @override
  String get onboardingCardLast4Invalid => 'Sono 4 numeri';

  @override
  String get onboardingCardLast4Required => 'Scrivi le ultime 4 cifre';

  @override
  String get onboardingCardBalance => 'Saldo attuale';

  @override
  String get onboardingCardTitle => 'La tua carta';

  @override
  String get onboardingCustomCardTitle => 'Carta personalizzata';

  @override
  String get onboardingCardEntity => 'Istituto';

  @override
  String get onboardingCardWriteManual => 'Scrivi a mano';

  @override
  String get onboardingCardFromCatalog => 'Scegli dall\'elenco';

  @override
  String get onboardingCardChange => 'Cambia';

  @override
  String get onboardingCardDefaultBank => 'La mia banca';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Salva carta';

  @override
  String get onboardingCashOnly => 'Solo contanti per ora';

  @override
  String get onboardingPeriodTitle => 'Ogni quanto pianifichi?';

  @override
  String get onboardingPeriodSubtitle =>
      'Così calcoliamo quanto ti resta libero in ogni periodo';

  @override
  String get onboardingPeriodWeekly => 'Settimanale';

  @override
  String get onboardingPeriodWeeklyDetail => 'Ogni lunedì';

  @override
  String get onboardingPeriodSemiMonthly => 'Quindicinale';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Giorni 1 e 15';

  @override
  String get onboardingPeriodMonthly => 'Mensile';

  @override
  String get onboardingPeriodMonthlyDetail => 'Il giorno 1 di ogni mese';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Salta entrate e spese';

  @override
  String onboardingCardName(String bank) {
    return 'Carta $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Totale disponibile';

  @override
  String get onboardingIncomeTitle => 'Quanto ricevi al mese?';

  @override
  String get onboardingOptional => 'Facoltativo. Puoi aggiungerlo più tardi.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Entrata mensile in $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Ogni mese';

  @override
  String get onboardingIncomeOther => 'Altra entrata';

  @override
  String get onboardingIncomeFallback => 'Entrata mensile';

  @override
  String get onboardingExpensesTitle => 'Le tue spese fisse del mese';

  @override
  String get onboardingExpensesSubtitle =>
      'Facoltativo. Puoi aggiungerle più tardi.';

  @override
  String get onboardingExpenseAdd => 'Aggiungi spesa fissa';

  @override
  String get onboardingExpenseName => 'Nome della spesa';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Importo di $name';
  }

  @override
  String get onboardingExpenseFallback => 'Spesa fissa';

  @override
  String get onboardingCommittedMonth => 'Impegnato al mese';

  @override
  String get onboardingSeeMoneyMap => 'Vedi il mio MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Entrate';

  @override
  String get onboardingCommitted => 'Impegnato';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Obiettivi più tardi';

  @override
  String get onboardingBudgetsLater => 'Budget più tardi';

  @override
  String get onboardingFirstExpense => 'Registra la mia prima spesa';

  @override
  String get onboardingGoToMap => 'Vai alla Map';

  @override
  String get onboardingAmountInvalid => 'Controlla l\'importo';

  @override
  String get onboardingAmountTooLarge => 'L\'importo è troppo alto';

  @override
  String get onboardingAmountZero => 'Scrivi un importo maggiore di 0';

  @override
  String get onboardingCardNameRequired =>
      'Scrivi il nome della banca o del portafoglio';

  @override
  String get onboardingExpenseNameRequired => 'Dai un nome alla spesa';

  @override
  String get onboardingNameTooLong => 'È troppo lungo';

  @override
  String get nameNeedsText =>
      'Usa lettere o numeri nel nome, non solo simboli o emoji';

  @override
  String get onboardingClearSearch => 'Cancella ricerca';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get placeholderPlansTitle => 'Piani';

  @override
  String get accountsTitle => 'Conti';

  @override
  String get accountsNew => 'Nuovo conto';

  @override
  String get accountsNewTitle => 'Nuovo conto';

  @override
  String get accountsEditTitle => 'Modifica conto';

  @override
  String get accountsEmpty =>
      'Non hai ancora conti. Aggiungi i tuoi contanti o la tua carta per iniziare.';

  @override
  String get accountsNotFound => 'Non abbiamo trovato questo conto.';

  @override
  String get accountsDefault => 'Predefinito';

  @override
  String get accountsTypeLabel => 'Tipo di conto';

  @override
  String get accountsTypeCash => 'Contanti';

  @override
  String get accountsTypeCard => 'Carta';

  @override
  String get accountsName => 'Nome';

  @override
  String get accountsNameHintCash => 'Contanti';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Saldo attuale';

  @override
  String get accountsCurrency => 'Valuta';

  @override
  String get accountsCurrencyHint =>
      'La valuta si può correggere solo finché il conto non ha movimenti.';

  @override
  String get accountsCurrencySearch => 'Cerca per codice o nome';

  @override
  String get accountsCurrencyNoMatch => 'Nessuna valuta con questo nome';

  @override
  String get accountsMyCurrencies => 'Le mie valute';

  @override
  String get accountsOtherCurrencies => 'Altre valute';

  @override
  String get accountsMainCurrency => 'Valuta principale';

  @override
  String get accountsLast4 => 'Ultime 4';

  @override
  String get accountsBank => 'Istituto finanziario';

  @override
  String get accountsBankHint => 'Scegli la tua banca';

  @override
  String get accountsSave => 'Salva';

  @override
  String get accountsSeePlans => 'Vedi i piani';

  @override
  String get accountsCreateAnother => 'Crea un altro conto';

  @override
  String get accountsErrorNameEmpty => 'Dai un nome al conto';

  @override
  String get accountsErrorNameTooLong => 'È troppo lungo';

  @override
  String get accountsErrorLast4 => 'Scrivi le ultime 4 cifre';

  @override
  String get accountsErrorBank => 'Scegli l\'istituto finanziario';

  @override
  String get accountsErrorAmount => 'Controlla l\'importo';

  @override
  String get accountsErrorPlanLimit => 'Il tuo piano non consente altre carte';

  @override
  String get accountsErrorNameTaken => 'Hai già un conto con questo nome';

  @override
  String get accountsErrorCurrencyLocked =>
      'Questo conto ha già movimenti: la sua valuta non si cambia. Crea un altro conto in quella valuta.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Questa valuta non è più disponibile';

  @override
  String get accountsErrorValidation => 'Controlla i dati del conto';

  @override
  String get quickAddTitle => 'Registra';

  @override
  String get quickAddKind => 'Tipo di movimento';

  @override
  String get quickAddExpense => 'Spesa';

  @override
  String get quickAddIncome => 'Entrata';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Importo: $amount';
  }

  @override
  String get quickAddCategory => 'Categoria';

  @override
  String get quickAddMoreCategories => 'Altro';

  @override
  String get quickAddKeypad => 'Tastierino numerico';

  @override
  String get quickAddComma => 'Virgola decimale';

  @override
  String get quickAddDelete => 'Cancella';

  @override
  String get quickAddToday => 'Oggi';

  @override
  String get quickAddSave => 'Salva';

  @override
  String get quickAddDescription => 'Descrizione (facoltativa)';

  @override
  String get quickAddDescriptionHint => 'Es.: Pranzo con il team';

  @override
  String get descriptionTooLong =>
      'La descrizione può avere fino a 200 caratteri';

  @override
  String get quickAddSavedExpense => 'Spesa registrata';

  @override
  String get quickAddSavedIncome => 'Entrata registrata';

  @override
  String get quickAddReceiptFailed =>
      'Spesa registrata, ma non siamo riusciti a caricare la ricevuta. Allegala dalla spesa.';

  @override
  String get quickAddNoAccounts =>
      'Per registrare un movimento, crea prima un conto.';

  @override
  String get quickAddErrorNetwork =>
      'Nessuna connessione. I tuoi dati sono ancora qui: tocca Salva per riprovare.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Questo importo non è nella valuta di questo conto';

  @override
  String get movementsEmpty =>
      'Non hai ancora registrato movimenti. Tocca + per il primo.';

  @override
  String get movementsNoMatch => 'Nessun movimento con questo filtro.';

  @override
  String get movementsToday => 'Oggi';

  @override
  String get movementsYesterday => 'Ieri';

  @override
  String get movementsMore => 'Vedi altro';

  @override
  String get movementsLoading => 'Caricamento…';

  @override
  String get movementsAll => 'Tutto';

  @override
  String get movementsExpenses => 'Spese';

  @override
  String get movementsIncomes => 'Entrate';

  @override
  String get movementsTransfers => 'Trasferimenti';

  @override
  String get movementsGoals => 'Obiettivi';

  @override
  String movementsGoalContribution(String goal) {
    return 'Versamento su $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Prelievo da $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Nessun versamento o prelievo dagli obiettivi con questi filtri.';

  @override
  String get movementsAccountFilter => 'Filtra per conto';

  @override
  String get movementsAllAccounts => 'Tutti i conti';

  @override
  String get movementsTransfer => 'Trasferimento';

  @override
  String get movementsNoCategory => 'Senza categoria';

  @override
  String get movementTitle => 'Movimento';

  @override
  String get movementNotFound => 'Non abbiamo trovato questo movimento.';

  @override
  String get movementAccount => 'Conto';

  @override
  String get movementOtherCurrency =>
      'Per usare un\'altra valuta, elimina questo movimento e registralo in un conto di quella valuta.';

  @override
  String get movementDate => 'Data';

  @override
  String get movementDescription => 'Descrizione';

  @override
  String get movementDescriptionText =>
      'La descrizione deve avere lettere o numeri, non solo simboli o emoji';

  @override
  String get movementAmount => 'Importo';

  @override
  String get movementSave => 'Salva modifiche';

  @override
  String get movementDelete => 'Elimina movimento';

  @override
  String get movementDeleteTitle => 'Eliminare questo movimento?';

  @override
  String get movementDeleteBody => 'L\'importo torna nel saldo del suo conto.';

  @override
  String get movementDeleteCancel => 'Annulla';

  @override
  String get movementDeleteConfirm => 'Elimina';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Entrate';

  @override
  String get moneyFlowNeeds => 'Necessità';

  @override
  String get moneyFlowLifestyle => 'Stile di vita';

  @override
  String get moneyFlowGoals => 'Obiettivi';

  @override
  String get moneyFlowAvailable => 'Disponibile';

  @override
  String get moneyFlowNoAccounts =>
      'Crea un conto per vedere dove vanno i tuoi soldi.';

  @override
  String get moneyFlowNoCategories =>
      'Nessuna spesa in questo gruppo nel periodo.';

  @override
  String get moneyFlowMonth => 'Mese';

  @override
  String get goalsNew => 'Nuovo obiettivo';

  @override
  String get goalsNewTitle => 'Nuovo obiettivo';

  @override
  String get goalsEditTitle => 'Modifica obiettivo';

  @override
  String get goalsEmpty =>
      'Non hai ancora obiettivi. Crea il primo per vedere come cresce il tuo risparmio.';

  @override
  String get goalsNotFound => 'Non abbiamo trovato questo obiettivo.';

  @override
  String get goalsAchieved => 'Raggiunto';

  @override
  String get goalsPaused => 'In pausa';

  @override
  String goalsProgress(int percent) {
    return 'Avanzamento $percent per cento';
  }

  @override
  String get goalsPriority => 'Priorità';

  @override
  String get goalsPriority1 => 'Molto alta';

  @override
  String get goalsPriority2 => 'Alta';

  @override
  String get goalsPriority3 => 'Media';

  @override
  String get goalsPriority4 => 'Bassa';

  @override
  String get goalsPriority5 => 'Molto bassa';

  @override
  String get goalsName => 'Nome';

  @override
  String get goalsNameHint => 'Fondo di emergenza';

  @override
  String get goalsTarget => 'Importo obiettivo';

  @override
  String get goalsDate => 'Data obiettivo';

  @override
  String get goalsNoDate => 'Senza data';

  @override
  String get goalsCreate => 'Crea obiettivo';

  @override
  String get goalsSave => 'Salva modifiche';

  @override
  String get goalsErrorName => 'Dai un nome all\'obiettivo';

  @override
  String get goalsErrorPlanLimit =>
      'Il tuo piano non consente altri obiettivi attivi';

  @override
  String get goalsOf => 'di';

  @override
  String get goalsContribute => 'Versa';

  @override
  String goalsContributeTo(String name) {
    return 'Versa su $name';
  }

  @override
  String get goalsWithdraw => 'Preleva';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Preleva da $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Risparmiato nell\'obiettivo';

  @override
  String get goalsWithdrawTo => 'Su quale conto torna?';

  @override
  String get goalsContributeFrom => 'Da quale conto esce?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Non hai un conto in $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Non puoi prelevare più di quanto ha l\'obiettivo';

  @override
  String get goalsErrorAccountBalance => 'Il saldo del conto non è sufficiente';

  @override
  String get goalsContributeRemaining => 'Mancano';

  @override
  String get goalsContributeComplete => 'Completa obiettivo';

  @override
  String get goalsErrorExceedsRemaining =>
      'L\'obiettivo ha bisogno solo di quanto manca: non puoi versare di più';

  @override
  String get goalsErrorClosed =>
      'Questo obiettivo è già raggiunto o archiviato: non riceve altri versamenti';

  @override
  String get goalsErrorCurrency =>
      'Il conto deve essere nella valuta dell\'obiettivo';

  @override
  String get goalsDelete => 'Elimina obiettivo';

  @override
  String goalsDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get goalsDeleteBody =>
      'L\'obiettivo e i suoi versamenti verranno eliminati.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Questo obiettivo ha $amount risparmiati';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Scegli su quale conto tornano i soldi prima di eliminarlo.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Preleva ed elimina';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Non hai un conto in $currency. Creane uno per riavere i soldi.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Questo obiettivo ha dei risparmi. Prelevali su un conto prima di eliminarlo.';

  @override
  String get loginBiometric => 'Volto o impronta';

  @override
  String get unlockOfferTitle =>
      'La prossima volta accedi con il volto o l\'impronta?';

  @override
  String get unlockOfferBody =>
      'Il tuo telefono verifica che sei tu. MoneyMap non vede né salva mai i tuoi dati biometrici.';

  @override
  String get unlockOfferEnableFace => 'Attiva volto';

  @override
  String get unlockOfferEnableFingerprint => 'Attiva impronta';

  @override
  String get unlockOfferLater => 'Non ora';

  @override
  String unlockHello(String name) {
    return 'Ciao, $name';
  }

  @override
  String get unlockHelloAlone => 'Ciao';

  @override
  String get unlockPrivacy =>
      'Verificato dal tuo telefono · non salviamo dati biometrici';

  @override
  String get unlockReason => 'Apri la tua sessione di MoneyMap';

  @override
  String get unlockUseFace => 'Usa il volto';

  @override
  String get unlockUseFingerprint => 'Usa l\'impronta';

  @override
  String get unlockPassword => 'Password';

  @override
  String get settingsLogout => 'Esci';

  @override
  String get settingsLogoutTitle => 'Uscire?';

  @override
  String get settingsLogoutBody =>
      'Per accedere di nuovo su questo telefono ti servirà la password. Lo sblocco con volto o impronta verrà disattivato.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Quanto costa?';

  @override
  String get affordCategory => 'Categoria';

  @override
  String get affordNoCategory => 'Senza categoria';

  @override
  String get affordAnalyze => 'Analizza';

  @override
  String get affordYesTitle => 'Te lo puoi permettere';

  @override
  String affordYesLeft(String amount) {
    return 'Ti resterebbero $amount dopo tutto il resto';
  }

  @override
  String get affordNotYetTitle => 'Non ancora';

  @override
  String affordNotYetMissing(String amount) {
    return 'Ti mancano $amount';
  }

  @override
  String get affordAvailable => 'Disponibile per questo acquisto';

  @override
  String get affordBalance => 'Saldo oggi';

  @override
  String get affordPending => 'Da pagare';

  @override
  String get affordPlannedSavings => 'Risparmio previsto';

  @override
  String get affordGoalContributions => 'Obiettivi';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Entrate ancora in arrivo';

  @override
  String get affordVariableLeft => 'Spesa variabile restante';

  @override
  String get affordBreakdownNote =>
      'Sottraiamo solo la spesa variabile dei giorni che restano nel periodo.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Slitta di $count mesi',
      one: 'Slitta di 1 mese',
      zero: 'Nessun ritardo',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Nessun ritmo di risparmio';

  @override
  String affordNotYetWhen(String month) {
    return 'Potresti comprarlo a $month';
  }

  @override
  String get affordCurveToday => 'Oggi';

  @override
  String get affordCurveSavings => 'Il tuo risparmio';

  @override
  String get affordCurvePrice => 'Prezzo';

  @override
  String get affordCurveNote =>
      'La curva parte dal disponibile, non dal saldo: conta già lo stipendio ancora in arrivo.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Il tuo risparmio cresce di $surplus al mese e arriva a $amount a $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Con le tue entrate e spese attuali i conti non tornano. Modifica i tuoi ricorrenti o il risparmio per vedere una data.';

  @override
  String get affordGoalsInfo => 'Se lo pagassi con i tuoi obiettivi:';

  @override
  String get affordLimitedHistory =>
      'Non ci sono ancora mesi completi di storico: la spesa variabile è stimata sul mese in corso.';

  @override
  String get affordMonthly => 'Al mese';

  @override
  String affordPeriod(String start, String end) {
    return 'Dal $start al $end';
  }

  @override
  String get affordMonthlyIncome => 'Entrate';

  @override
  String get affordMonthlyExpenses => 'Spese';

  @override
  String get affordMonthlyGoals => 'Obiettivi';

  @override
  String get affordMonthlySavings => 'Risparmio';

  @override
  String get affordMonthlySurplus => 'Ti avanzano';

  @override
  String get affordEstimate => 'È una stima, non un consiglio.';

  @override
  String get affordEmpty =>
      'Scrivi il prezzo e tocca Analizza per vedere se te lo puoi permettere dopo entrate e spese. Non viene salvato nulla.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'La tua prima Money Story arriva alla chiusura del mese.';

  @override
  String get storyFirstMonth =>
      'È il tuo primo mese in questa valuta: non c\'è ancora un mese precedente da confrontare.';

  @override
  String get storyRate => 'risparmio';

  @override
  String storyRateLabel(String rate) {
    return 'Hai risparmiato il $rate di quello che è entrato';
  }

  @override
  String get storyIncome => 'Hai guadagnato';

  @override
  String get storyExpense => 'Hai speso';

  @override
  String get storySavings => 'Hai risparmiato';

  @override
  String get storyDeficit => 'Hai speso troppo';

  @override
  String get storyMapEntry => 'Com\'è andato il mese scorso';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Risparmio';

  @override
  String get storySame => '= uguale';

  @override
  String storyTopBefore(String category) {
    return 'Spesa maggiore il mese precedente · $category';
  }

  @override
  String get storyGoalsBefore => 'Versamenti agli obiettivi il mese precedente';

  @override
  String storySummary(String month, String income, String expense) {
    return 'A $month sono entrati $income e usciti $expense.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Hai risparmiato $savings: il $rate % di quello che è entrato.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Sono usciti $deficit in più di quanto è entrato. Ecco qualcosa che forse vuoi guardare.';
  }

  @override
  String get storyBalanced => 'È uscito quanto è entrato.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'La tua spesa maggiore è stata $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Hai versato $amount nei tuoi obiettivi.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Sono entrati $difference in più che a $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Sono entrati $difference in meno che a $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'È entrato lo stesso che a $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Hai risparmiato $difference in più che a $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Hai risparmiato $difference in meno che a $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Hai risparmiato lo stesso che a $month.';
  }

  @override
  String get settingsPersonalization => 'Personalizzazione';

  @override
  String get settingsCategories => 'Categorie';

  @override
  String get settingsBiometric => 'Volto o impronta';

  @override
  String get settingsPassword => 'Password';

  @override
  String get settingsProfile => 'Profilo';

  @override
  String get settingsSaveFailed =>
      'Non siamo riusciti a salvare la modifica. Riprova';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Del telefono';

  @override
  String get settingsThemeLight => 'Chiaro';

  @override
  String get settingsThemeDark => 'Scuro';

  @override
  String get settingsAccent => 'Colore d\'accento';

  @override
  String get settingsPrivateMode => 'Apri con gli importi nascosti';

  @override
  String get settingsPrivateModeHint =>
      'Si vede \"•••\" finché non tocchi l\'occhio';

  @override
  String get settingsWeekStart => 'La settimana inizia di';

  @override
  String get settingsWeekMonday => 'Lunedì';

  @override
  String get settingsWeekSunday => 'Domenica';

  @override
  String get settingsWeekStartHint =>
      'Scegli il giorno in cui inizia la tua settimana. Si usa nei calendari e nei riepiloghi settimanali.';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get settingsLanguageHint =>
      'Si applica subito. Con \"Sistema\" si usa la lingua del telefono.';

  @override
  String get settingsLanguageOnly => 'Per ora MoneyMap è solo in spagnolo.';

  @override
  String get settingsLanguageSystem => 'Sistema';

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
  String get profileFirstName => 'Nome';

  @override
  String get profileLastName => 'Cognome';

  @override
  String get profileDisplayName => 'Come vuoi che ti chiamiamo?';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileCountry => 'Paese';

  @override
  String get profileCity => 'Città';

  @override
  String get profileOccupation => 'Occupazione';

  @override
  String get profileRequired => 'Questo dato è obbligatorio';

  @override
  String get profileSave => 'Salva';

  @override
  String get occupationStudent => 'Studente';

  @override
  String get occupationEmployee => 'Dipendente';

  @override
  String get occupationSelfEmployed => 'Libero professionista';

  @override
  String get occupationEntrepreneur => 'Imprenditore';

  @override
  String get occupationUnemployed => 'Senza lavoro';

  @override
  String get occupationRetired => 'Pensionato';

  @override
  String get occupationOther => 'Altro';

  @override
  String get categoriesNew => 'Nuova categoria';

  @override
  String get categoriesEdit => 'Modifica categoria';

  @override
  String get categoriesExpenses => 'Spese';

  @override
  String get categoriesIncomes => 'Entrate';

  @override
  String get categoriesExpense => 'Spesa';

  @override
  String get categoriesIncome => 'Entrata';

  @override
  String get categoriesName => 'Nome';

  @override
  String get categoriesIcon => 'Icona';

  @override
  String get categoriesColor => 'Colore';

  @override
  String get categoriesDelete => 'Elimina categoria';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'I suoi movimenti non si perdono: restano come \"Senza categoria\".';

  @override
  String get categoriesErrorNameTaken =>
      'Hai già una categoria con questo nome';

  @override
  String get categoriesErrorTypeInUse =>
      'Ha già dei movimenti: non può passare da spesa a entrata o viceversa';

  @override
  String get categoriesErrorInUse =>
      'Una spesa o entrata fissa la usa. Cambiale categoria e riprova';

  @override
  String get settingsDeleteAccount => 'Elimina account';

  @override
  String get deleteAccountTitle => 'Elimina account';

  @override
  String get deleteAccountLead =>
      'Il tuo account e tutti i tuoi dati (conti, movimenti, obiettivi e impostazioni) verranno eliminati tra 30 giorni.';

  @override
  String get deleteAccountCancelHint =>
      'Se accedi di nuovo prima di quella data, l\'eliminazione viene annullata.';

  @override
  String get deleteAccountSessions =>
      'Verrai disconnesso da tutti i tuoi dispositivi.';

  @override
  String get deleteAccountPasswordLabel => 'Conferma con la tua password';

  @override
  String get deleteAccountConfirm => 'Elimina il mio account';

  @override
  String get deleteAccountOr => 'oppure conferma con';

  @override
  String get deleteAccountGoogleSemantics => 'Conferma con Google';

  @override
  String get deleteAccountAppleSemantics => 'Conferma con Apple';

  @override
  String get deleteAccountWrongPassword => 'La password non corrisponde';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Il tuo account verrà eliminato il $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Se cambi idea, accedi prima di quella data e l\'eliminazione verrà annullata.';

  @override
  String get deleteAccountDoneOk => 'Ho capito';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Orizzonte';

  @override
  String forecastDays(int days) {
    return '$days g';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days giorni';
  }

  @override
  String get forecastToday => 'Oggi';

  @override
  String forecastOnDate(String date) {
    return 'Il $date avrai';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs oggi';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Saldo previsto: oggi $today, $d30 tra 30 giorni, $d60 tra 60 e $d90 tra 90';
  }

  @override
  String get forecastAssumptionsTitle => 'DA DOVE VIENE';

  @override
  String get forecastEvery30 => 'OGNI 30 GIORNI';

  @override
  String get forecastRowBalance => 'Hai oggi';

  @override
  String get forecastRowBalanceSub => 'Saldo dei tuoi conti';

  @override
  String get forecastRowIncome => 'Entrate fisse';

  @override
  String get forecastRowIncomeSub =>
      'Quelle in scadenza nei prossimi 30 giorni';

  @override
  String get forecastRowExpenses => 'Pagamenti fissi';

  @override
  String get forecastRowExpensesSub =>
      'Quelli in scadenza nei prossimi 30 giorni';

  @override
  String get forecastRowGoals => 'Obiettivi';

  @override
  String get forecastRowGoalsSub => 'Quello che metti da parte ogni mese';

  @override
  String get forecastRowVariable => 'Giorno per giorno';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Media dei tuoi ultimi $count mesi',
      one: 'Media del tuo ultimo mese',
      zero: 'Il mese finora, riportato a 30 giorni',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Stima con le tue medie · non è una raccomandazione';

  @override
  String forecastGoesNegative(String date) {
    return 'A questo ritmo, il tuo saldo andrebbe sotto zero intorno al $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Hai ancora poco storico: la stima migliora con più movimenti.';

  @override
  String get forecastNoAccounts =>
      'Aggiungi un conto per vedere come andrà il tuo saldo.';

  @override
  String mapForecastTitle(String date) {
    return 'Tra 30 giorni · $date';
  }

  @override
  String get mapForecastToday => 'Hai oggi';

  @override
  String get mapForecastIncome => 'In entrata';

  @override
  String get mapForecastExpenses => 'Pagamenti fissi';

  @override
  String get mapForecastOpen => 'Apri Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Periodo';

  @override
  String get whatIfPeriodMonth => 'Mese';

  @override
  String get whatIfPeriodSemiMonthly => 'Quindicina';

  @override
  String get whatIfPeriodWeekly => 'Settimana';

  @override
  String get whatIfCurrency => 'Valuta';

  @override
  String get whatIfSource => 'Da dove viene?';

  @override
  String get whatIfAllAccounts => 'Tutti i conti';

  @override
  String get whatIfTotal => 'Totale del periodo';

  @override
  String whatIfRange(String start, String end) {
    return 'Dal $start al $end';
  }

  @override
  String get whatIfGeneral => 'Come vai in generale';

  @override
  String whatIfToday(String amount) {
    return 'Oggi $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs reale';
  }

  @override
  String get whatIfReset => 'Ripristina';

  @override
  String get whatIfExpensesTitle => 'Spese';

  @override
  String get whatIfIncomeTitle => 'Entrate';

  @override
  String get whatIfOtherExpenses => 'Altre spese';

  @override
  String get whatIfOtherIncome => 'Altre entrate';

  @override
  String get whatIfNoCategory => 'Senza categoria';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ci arrivi in $count mesi',
      one: 'Ci arrivi in 1 mese',
      zero: 'Ci sei già',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Mai';

  @override
  String get whatIfNothingSaved =>
      'Non viene salvato nulla: è una stima, non un consiglio.';

  @override
  String whatIfAmountOf(String name) {
    return 'Importo di $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Cosa cambia';

  @override
  String get whatIfKindIncome => 'Entrata';

  @override
  String get whatIfKindExpense => 'Spesa fissa';

  @override
  String get whatIfKindGoal => 'Versamento obiettivo';

  @override
  String get whatIfKindSavings => 'Risparmio';

  @override
  String get whatIfIncomeUp => 'Sale';

  @override
  String get whatIfIncomeDown => 'Scende';

  @override
  String get whatIfExpenseAdd => 'La aggiungo';

  @override
  String get whatIfExpenseRemove => 'La tolgo';

  @override
  String get whatIfAmountMonthly => 'Quanto al mese?';

  @override
  String get whatIfAmountGoal => 'Nuovo versamento al mese';

  @override
  String get whatIfAmountSavings => 'Nuovo risparmio del periodo';

  @override
  String get whatIfGoalPick => 'Obiettivo';

  @override
  String get whatIfNoGoals => 'Non hai obiettivi attivi in questa valuta';

  @override
  String whatIfChangeNumber(int number) {
    return 'Modifica $number';
  }

  @override
  String get whatIfSecond => 'Seconda modifica';

  @override
  String get whatIfRemove => 'Rimuovi questa modifica';

  @override
  String get whatIfSimulate => 'Simula';

  @override
  String get whatIfEmpty =>
      'Scegli cosa cambia e tocca Simula per vedere il tuo Safe to Spend, il saldo e gli obiettivi prima e dopo. Non viene salvato nulla.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Il Safe to Spend passa da $before a $after';
  }

  @override
  String get whatIfBefore => 'Prima';

  @override
  String get whatIfAfter => 'Con le modifiche';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo a 30, 60 e 90 giorni. Prima: $before. Con le modifiche: $after';
  }

  @override
  String get whatIfGoalsTitle => 'I tuoi obiettivi';

  @override
  String whatIfGoalSame(String month) {
    return '$month · uguale';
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
      other: 'Slitta di $count mesi',
      one: 'Slitta di 1 mese',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In anticipo di $count mesi',
      one: 'In anticipo di 1 mese',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Con queste modifiche, il tuo saldo andrebbe sotto zero intorno al $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Ipotesi: periodo dal $start al $end e un risparmio di $before al mese ($after con le modifiche). È una stima, non un consiglio.';
  }

  @override
  String get whatIfErrorGoal =>
      'Questo obiettivo non è più disponibile: scegline un altro';

  @override
  String get menuTitle => 'Tutte le schermate';

  @override
  String get menuOpen => 'Tutte le schermate';

  @override
  String get menuSectionToday => 'I tuoi soldi oggi';

  @override
  String get menuSectionMoney => 'Conti e movimenti';

  @override
  String get menuSectionPlans => 'Obiettivi e scenari';

  @override
  String get menuSectionAccount => 'Il tuo account';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nuovo conto';

  @override
  String get menuIncome => 'Entrate fisse';

  @override
  String get menuFixedExpenses => 'Spese fisse';

  @override
  String get menuSoon => 'Presto';

  @override
  String menuSoonSemantics(String name) {
    return '$name, presto disponibile';
  }

  @override
  String get movementsSearch => 'Cerca';

  @override
  String get movementsFilters => 'Filtri';

  @override
  String get movementsClear => 'Azzera';

  @override
  String get movementsDates => 'Data';

  @override
  String get movementsDatesAll => 'Tutto';

  @override
  String get movementsThisMonth => 'Questo mese';

  @override
  String get movementsLastMonth => 'Mese scorso';

  @override
  String get movementsRange => 'Intervallo';

  @override
  String get movementsCategory => 'Categoria';

  @override
  String get movementsAccount => 'Conto';

  @override
  String get movementsAllCategories => 'Tutte';

  @override
  String get movementsShow => 'Vedi movimenti';

  @override
  String get movementsThisWeek => 'Questa settimana';

  @override
  String get movementsLastWeek => 'Settimana scorsa';

  @override
  String get movementsThisHalf => 'Questa quindicina';

  @override
  String get movementsLastHalf => 'Quindicina precedente';

  @override
  String get movementsThisPeriod => 'Questo periodo';

  @override
  String get movementsLastPeriod => 'Periodo precedente';

  @override
  String get budgetsTitle => 'Budget';

  @override
  String get budgetsNew => 'Nuovo budget';

  @override
  String get budgetsNewTitle => 'Nuovo budget';

  @override
  String get budgetsEditTitle => 'Modifica budget';

  @override
  String get budgetsEmpty =>
      'Non hai ancora budget. Imposta un limite mensile per una categoria e guarda a che ritmo spendi.';

  @override
  String get budgetsNotFound => 'Non abbiamo trovato questo budget.';

  @override
  String get budgetsCategory => 'Categoria';

  @override
  String get budgetsNoFreeCategory =>
      'Tutte le tue categorie di spesa hanno già un budget in questa valuta.';

  @override
  String get budgetsErrorCategory => 'Scegli una categoria di spesa';

  @override
  String get budgetsLimit => 'Limite mensile';

  @override
  String get budgetsRepeats => 'Si ripete ogni mese';

  @override
  String get budgetsAlerts => 'Avviso all\'80 % e al 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Non cambia il tuo Safe to Spend. Quello che non spendi non passa al mese successivo.';

  @override
  String get budgetsCreate => 'Crea budget';

  @override
  String get budgetsSave => 'Salva modifiche';

  @override
  String get budgetsDelete => 'Elimina budget';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Eliminare il budget di $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Le tue spese non cambiano; smetti solo di vedere il limite e il suo ritmo.';

  @override
  String get budgetsErrorPlanLimit => 'Il tuo piano non consente altri budget';

  @override
  String get budgetsErrorExists =>
      'Questa categoria ha già un budget in questa valuta';

  @override
  String get budgetsPaceOnTrack => 'In linea';

  @override
  String get budgetsPaceABitFast => 'Un po\' veloce';

  @override
  String get budgetsPaceTooFast => 'Troppo veloce';

  @override
  String get budgetsOverspent => 'Hai sforato';

  @override
  String get budgetsPaceTooEarly =>
      'Il ritmo compare dal quarto giorno del mese.';

  @override
  String get budgetsProjection => 'Fine mese ≈';

  @override
  String get budgetsProjectionLead => 'A questo ritmo chiuderesti il mese a';

  @override
  String get budgetsLeft => 'Ti restano';

  @override
  String get budgetsOverBy => 'Hai sforato di';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Mese: giorno $day di $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Mese al $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Ogni budget torna a zero all\'inizio del mese.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % usato; il mese è al $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'La tua spesa e la sua proiezione a fine mese, accanto al ritmo ideale fino al limite';

  @override
  String get budgetsChartSpent => 'La tua spesa';

  @override
  String get budgetsChartIdeal => 'Ritmo ideale';

  @override
  String get placeholderBudgetsTitle => 'Budget';

  @override
  String goalsForecast(String name, String month) {
    return 'Al ritmo attuale raggiungerai $name a $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'In ritardo: al ritmo attuale lo raggiungi a $month.';
  }

  @override
  String get goalsForecastNone =>
      'Fai un versamento per stimare quando lo raggiungerai.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'a settimana',
      'semi_monthly': 'a quindicina',
      'other': 'al mese',
    });
    return 'Per arrivare alla tua data, versa $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'A questo ritmo la data è troppo lontana. Versa di più per stimarla.';

  @override
  String get goalsReached => 'Ce l\'hai fatta!';

  @override
  String get goalsEstimated => 'Stimata';

  @override
  String get goalsLeft => 'Mancano';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '1 mese',
      zero: 'Questo mese',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Trasferisci';

  @override
  String get transferFrom => 'Da';

  @override
  String get transferTo => 'A';

  @override
  String transferNoDestination(String currency) {
    return 'Non hai un altro conto in $currency';
  }

  @override
  String get transferNote =>
      'Solo tra conti della stessa valuta. Non cambia il tuo Safe to Spend.';

  @override
  String get transferSave => 'Trasferisci';

  @override
  String get transferSaved => 'Trasferimento registrato';

  @override
  String get transferErrorCurrency =>
      'I due conti devono essere nella stessa valuta';

  @override
  String get transferErrorAccount =>
      'Uno dei conti non esiste più. Scegline un altro.';

  @override
  String get recurringIncomeTitle => 'Entrate fisse';

  @override
  String get recurringExpenseTitle => 'Spese fisse';

  @override
  String get recurringNewIncome => 'Nuova entrata fissa';

  @override
  String get recurringNewExpense => 'Nuova spesa fissa';

  @override
  String get recurringEditTitle => 'Modifica';

  @override
  String get recurringIncomeEmpty =>
      'Non hai ancora entrate fisse. Aggiungi il tuo stipendio così Safe to Spend sa quando arriva.';

  @override
  String get recurringExpenseEmpty =>
      'Non hai ancora spese fisse. Aggiungi l\'affitto, le bollette o gli abbonamenti.';

  @override
  String get recurringWeekly => 'Ogni settimana';

  @override
  String get recurringBiweekly => 'Ogni due settimane';

  @override
  String get recurringMonthly => 'Ogni mese';

  @override
  String get recurringYearly => 'Ogni anno';

  @override
  String recurringNextDue(String date) {
    return 'Prossima: $date';
  }

  @override
  String get recurringMarkPaid => 'Segna come pagato';

  @override
  String get recurringMarkReceived => 'Segna come ricevuto';

  @override
  String get recurringPayBody =>
      'Viene registrato oggi, con il suo importo, sul conto che scegli e passa alla scadenza successiva.';

  @override
  String get recurringPayConfirm => 'Registra';

  @override
  String get recurringPaid => 'Registrato';

  @override
  String get recurringSkip => 'L\'ho già pagato altrove';

  @override
  String get recurringSkipIncome => 'L\'ho già ricevuto altrove';

  @override
  String get recurringSkipped => 'Passato alla scadenza successiva';

  @override
  String get recurringDescription => 'Che cos\'è?';

  @override
  String get recurringIncomeHint => 'Stipendio';

  @override
  String get recurringExpenseHint => 'Affitto';

  @override
  String get recurringAccount => 'Conto';

  @override
  String get recurringAmount => 'Importo';

  @override
  String get recurringFrequency => 'Si ripete';

  @override
  String get recurringStart => 'Prima scadenza';

  @override
  String get recurringErrorDescription => 'Scrivi che cos\'è';

  @override
  String get recurringErrorCategory => 'Scegli una categoria';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend lo sottrae finché è in sospeso nel periodo. La valuta è quella del conto.';

  @override
  String get recurringCreate => 'Salva';

  @override
  String get recurringDelete => 'Disattiva';

  @override
  String recurringDeleteTitle(String name) {
    return 'Disattivare $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Non scadrà più. I movimenti già registrati restano.';

  @override
  String get recurringErrorPlanLimit =>
      'Il tuo piano non consente altri ricorrenti';

  @override
  String get recurringNotFound => 'Non abbiamo trovato questo ricorrente.';

  @override
  String get moneySettingsTitle => 'Valuta e risparmio';

  @override
  String get moneySettingsMain => 'Valuta principale';

  @override
  String get moneySettingsMainHint =>
      'È quella che la Map e i report mostrano per prima. Si sceglie tra Le mie valute.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Usare $code come valuta principale?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'I tuoi importi non cambiano: cambia solo la valuta che vedi per prima.';

  @override
  String get moneySettingsChange => 'Cambia';

  @override
  String get moneySettingsMine => 'Le mie valute';

  @override
  String get moneySettingsAdd => 'Aggiungi valuta';

  @override
  String moneySettingsRemove(String code) {
    return 'Rimuovi $code';
  }

  @override
  String get moneySettingsLockedMain => 'È la tua valuta principale';

  @override
  String get moneySettingsLockedAccounts => 'Ha conti attivi';

  @override
  String get moneySettingsSavings => 'Risparmio previsto';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Quello che metti da parte ogni periodo, in $code. Safe to Spend lo sottrae; 0 se non metti nulla da parte.';
  }

  @override
  String get moneySettingsSaved => 'Salvato';

  @override
  String get moneySettingsErrorInUse =>
      'Non si può rimuovere: è la principale o ha conti attivi';

  @override
  String get noticesSettingsTitle => 'Notifiche';

  @override
  String get noticeMoneyStory => 'Money Story mensile';

  @override
  String get noticeRecurring => 'Pagamenti in arrivo';

  @override
  String get noticeGoalMilestone => 'Traguardi degli obiettivi';

  @override
  String get noticeGoalAchieved => 'Obiettivo raggiunto';

  @override
  String get noticeBudgetThreshold => 'Budget all\'80 %';

  @override
  String get noticeBudgetExceeded => 'Budget superato';

  @override
  String get noticeSecurity => 'Sicurezza del tuo account';

  @override
  String get noticeAlwaysOn => 'Sempre attivo';

  @override
  String get noticeSaveError =>
      'Non è stato possibile salvare la modifica. Riprova.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count da leggere',
      one: '1 da leggere',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Tutto letto';

  @override
  String get inboxMarkRead => 'Segna tutto come letto';

  @override
  String get inboxMarkError =>
      'Non è stato possibile segnarle come lette. Riprova.';

  @override
  String get inboxSettings => 'Impostazioni notifiche';

  @override
  String get inboxEmpty =>
      'Non hai ancora notifiche. Qui vedrai i tuoi obiettivi, i budget e i pagamenti in arrivo.';

  @override
  String get inboxMore => 'Vedi notifiche precedenti';

  @override
  String get inboxUnreadLabel => 'Da leggere';

  @override
  String get inboxToday => 'Oggi';

  @override
  String get inboxYesterday => 'Ieri';

  @override
  String get voiceTitle => 'Registrazione vocale';

  @override
  String get voiceDictate => 'Detta';

  @override
  String get voiceStop => 'Ferma';

  @override
  String get voiceHint =>
      'Tocca il microfono e di\' la tua spesa o entrata, per esempio: «Pranzo 35 con la Visa».';

  @override
  String get voiceListening =>
      'In ascolto… tocca per fermare (fino a 60 secondi).';

  @override
  String get voiceProcessing => 'Sto capendo cosa hai detto…';

  @override
  String get voiceCancel => 'Annulla';

  @override
  String get voiceWriteLabel => 'Oppure scrivilo';

  @override
  String get voiceWriteHint => 'Taxi 20 in contanti';

  @override
  String get voiceSend => 'Invia';

  @override
  String get voicePrivacy =>
      'L\'audio non viene salvato · i tuoi saldi non vanno all\'IA';

  @override
  String get voiceConfirmTitle => 'Controlla e conferma';

  @override
  String get voiceCategory => 'Categoria';

  @override
  String get voiceAccount => 'Conto';

  @override
  String get voiceDate => 'Data';

  @override
  String get voiceToday => 'Oggi';

  @override
  String get voiceMissing => 'Manca';

  @override
  String get voiceMissingAmount => 'Manca l\'importo';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Non hai un conto in $currency. Crearne uno o registrarlo su un altro conto?';
  }

  @override
  String get voiceCreateAccount => 'Crea un conto';

  @override
  String get voiceOtherAccount => 'Registralo su un altro conto';

  @override
  String get voiceCorrect => 'Correggi';

  @override
  String get voiceConfirm => 'Conferma';

  @override
  String get voiceErrorMic =>
      'Per dettare, consenti il microfono nelle impostazioni del telefono.';

  @override
  String get voiceErrorFailed =>
      'Non siamo riusciti a capire. Riprova o scrivilo.';

  @override
  String get voiceErrorPlanLimit =>
      'Hai già usato le dettature del tuo piano questo mese.';

  @override
  String get voiceErrorAudio =>
      'Impossibile inviare l\'audio. Registra di nuovo, fino a 60 secondi.';

  @override
  String get voiceErrorQueue =>
      'La registrazione vocale non è disponibile al momento. Riprova tra poco.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used di $limit dettature usate questo mese';
  }

  @override
  String voiceListHint(int count) {
    return 'La tua frase aveva $count movimenti. Toccane uno per correggerlo.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Conferma $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movimenti registrati',
      one: 'Movimento registrato',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Piano';

  @override
  String get plansTitle => 'Piani';

  @override
  String get plansClose => 'Chiudi';

  @override
  String get plansBilling => 'Come pagare';

  @override
  String get plansMonthly => 'Mensile';

  @override
  String get plansYearly => 'Annuale';

  @override
  String get plansFree => 'Gratuito';

  @override
  String get plansPerMonth => 'al mese';

  @override
  String get plansPerYear => 'all\'anno';

  @override
  String plansSaving(String pct) {
    return 'Risparmi il $pct %';
  }

  @override
  String get plansUnlimited => 'Illimitato';

  @override
  String get plansCash => 'Contanti';

  @override
  String get plansIncluded => 'Incluso';

  @override
  String get plansNotIncluded => 'Non incluso';

  @override
  String get plansCurrent => 'Il tuo piano';

  @override
  String plansYourPlan(String name) {
    return 'Il tuo piano: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used di $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Hai raggiunto il limite del tuo piano per: $features';
  }

  @override
  String get plansFeature => 'Cosa include';

  @override
  String plansChoose(String name) {
    return 'Scegli $name';
  }

  @override
  String get plansSoon =>
      'Presto potrai pagare un piano dall\'app. Per ora tutti usano il piano Gratuito.';

  @override
  String get plansKeepFree => 'Resta su Gratuito';

  @override
  String get plansStatusTrial => 'In prova';

  @override
  String get plansStatusGrace => 'Controlla il pagamento';

  @override
  String get plansStatusOnHold =>
      'Pagamento in sospeso: hai i limiti del piano Gratuito';

  @override
  String categoriesMore(int count) {
    return 'Altro ($count)';
  }

  @override
  String get categoriesFewer => 'Meno';

  @override
  String get statusNotFoundCode => 'Errore 404';

  @override
  String get statusNotFoundTitle => 'Questa schermata non esiste';

  @override
  String get statusNotFoundBody =>
      'Il link potrebbe essere sbagliato o la schermata potrebbe essere stata spostata.';

  @override
  String get statusNotFoundHome => 'Vai alla Map';

  @override
  String get planLimitTitle => 'Hai raggiunto il limite del tuo piano';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used di $limit. Cambia piano per averne di più.';
  }

  @override
  String get planLimitSeePlans => 'Vedi i piani';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Ti restano $left di $limit questo mese';
  }

  @override
  String plansChanged(String name) {
    return 'Fatto: ora hai il piano $name';
  }

  @override
  String get plansNoCharge =>
      'Nessun addebito per ora: il cambio è immediato e puoi tornare indietro quando vuoi.';

  @override
  String plansChooseFree(String name) {
    return 'Torna a $name';
  }

  @override
  String get plansChangeError =>
      'Non siamo riusciti a cambiare il tuo piano. Riprova.';

  @override
  String get plansDowngradeNote =>
      'Se passi a un piano inferiore non si elimina nulla: quello che hai resta, ma non potrai crearne altro finché non rientri nel limite.';

  @override
  String get recurringCurrency => 'Valuta';

  @override
  String get recurringPayWith => 'Con quale conto paghi?';

  @override
  String get recurringPayPickAccount => 'Scegli con quale conto paghi';

  @override
  String get errorAccountInsufficient => 'Il saldo del conto non è sufficiente';

  @override
  String get goalsErrorNameTaken => 'Hai già un obiettivo con questo nome';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifiche da leggere',
      one: '1 notifica da leggere',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Scade il $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hai $count pagamenti per oggi',
      one: 'Hai un pagamento per oggi',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint => 'Pagalo ora e scegli il conto: contanti o carta.';

  @override
  String get mapDuePay => 'Paga';

  @override
  String get mapForecastVariable =>
      'Sottrae anche le tue spese quotidiane, al mese:';

  @override
  String get voiceNotInPlanTitle =>
      'La registrazione vocale fa parte dei piani a pagamento';

  @override
  String get voiceNotInPlanBody =>
      'Con Premium detti le tue spese ed entrate e MoneyMap le registra per te.';

  @override
  String get categoriesErrorEmoji =>
      'Il nome della categoria non ha emoji: l\'icona la identifica già';

  @override
  String recurringOverdue(String date) {
    return 'Scaduto il $date';
  }

  @override
  String get recurringDueToday => 'Scade oggi';

  @override
  String recurringDueOn(String date) {
    return 'Scade il $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Si paga dopo quella del $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Ne hai già uno uguale: stesso nome, importo e frequenza';

  @override
  String get onboardingCardBalanceRequired =>
      'Scrivi il saldo della carta, anche se è 0';

  @override
  String mapThisMonth(String month) {
    return '$month · questo mese';
  }

  @override
  String get mapPastMonthNote =>
      'Quello che è entrato, uscito e che hai risparmiato quel mese. Safe to Spend e Da pagare riguardano solo il mese in corso.';

  @override
  String get mapPastMonthBalance => 'Saldo alla chiusura';

  @override
  String mapPastMonthMovements(String month) {
    return 'Vedi i movimenti di $month';
  }

  @override
  String get mapBackToNow => 'Torna a questo mese';

  @override
  String get receiptTitle => 'Ricevuta';

  @override
  String get receiptAttach => 'Allega la foto della ricevuta';

  @override
  String get receiptCamera => 'Scatta una foto';

  @override
  String get receiptGallery => 'Scegli dalla galleria';

  @override
  String get receiptReplace => 'Cambia foto';

  @override
  String get receiptRemove => 'Rimuovi';

  @override
  String get receiptAttached => 'Ricevuta salvata';

  @override
  String get receiptRemoved => 'Ricevuta rimossa';

  @override
  String get receiptLoadError =>
      'Non siamo riusciti a caricare la foto. Tocca per riprovare.';

  @override
  String get receiptErrorInvalid =>
      'La foto deve essere JPEG, PNG o WebP, fino a 5 MB';

  @override
  String get receiptSemantics =>
      'Foto della ricevuta. Tocca per vederla in grande.';

  @override
  String get quickAddNeedBoth =>
      'Scrivi l\'importo e scegli una categoria per salvare';

  @override
  String get quickAddNeedAmount => 'Scrivi l\'importo per salvare';

  @override
  String get quickAddNeedCategory => 'Scegli una categoria per salvare';

  @override
  String get receiptAttachOptional => 'Allega ricevuta';

  @override
  String get receiptOptional => 'Facoltativo';

  @override
  String get receiptAttachedLabel => 'Ricevuta allegata';

  @override
  String get receiptReminderTitle => 'Salvare senza ricevuta?';

  @override
  String get receiptReminderBody =>
      'Ti consigliamo di caricare la foto dello scontrino o della fattura: così hai la prova di ogni spesa. Puoi allegarla ora o più tardi, dalla spesa.';

  @override
  String get receiptReminderSkip => 'Salva senza ricevuta';

  @override
  String get receiptReminderAttach => 'Allega ricevuta';

  @override
  String get receiptReminderDontShow => 'Non mostrare più';

  @override
  String get agendaErrorNotFound =>
      'L\'evento non è stato trovato o è stato eliminato.';

  @override
  String get agendaErrorValidation => 'I dati dell\'evento non sono validi.';

  @override
  String get agendaLoadError => 'Non è stato possibile caricare l\'attività.';

  @override
  String get agendaFormLoadError => 'Non è stato possibile caricare l\'evento.';

  @override
  String get agendaEventNotFound => 'Evento non trovato';

  @override
  String get agendaDetailTitle => 'Dettagli attività';

  @override
  String get agendaNewTitle => 'Nuova attività';

  @override
  String get agendaEditTitle => 'Modifica attività';

  @override
  String get agendaSettingsTitle => 'Impostazioni dell\'agenda';

  @override
  String get agendaSync => 'Sincronizzazione';

  @override
  String get agendaSettingsTooltip => 'Impostazioni';

  @override
  String get agendaFilters => 'Filtri';

  @override
  String get agendaCreate => 'Crea attività';

  @override
  String get agendaSaveChanges => 'Salva modifiche';

  @override
  String get agendaSaving => 'Salvataggio...';

  @override
  String get agendaDelete => 'Elimina';

  @override
  String get agendaEdit => 'Modifica';

  @override
  String get agendaCancel => 'Annulla';

  @override
  String get agendaSeeAll => 'Vedi tutti';

  @override
  String get agendaApplyFilters => 'Applica filtri';

  @override
  String get agendaClearFilters => 'Cancella';

  @override
  String get agendaViewList => 'Elenco';

  @override
  String get agendaViewCalendar => 'Calendario';

  @override
  String get agendaViewDay => 'Giorno';

  @override
  String get agendaFilterAll => 'Tutti';

  @override
  String get agendaFilterActivities => 'Attività';

  @override
  String get agendaFilterPayments => 'Pagamenti';

  @override
  String get agendaBackToCalendar => 'Torna al calendario';

  @override
  String get agendaEmptyTitle => 'Nessun evento programmato';

  @override
  String get agendaEmptyBody =>
      'Tocca \"+\" per creare una nuova attività o promemoria.';

  @override
  String get agendaPaymentsSection => 'Pagamenti fissi programmati';

  @override
  String get agendaToday => 'Oggi';

  @override
  String get agendaTomorrow => 'Domani';

  @override
  String agendaNextDue(String date) {
    return 'Prossima scadenza: $date';
  }

  @override
  String get agendaPayment => 'Pagamento';

  @override
  String get agendaUpcomingEvents => 'Prossimi eventi';

  @override
  String get agendaNoUpcomingEvents => 'Nessun evento in arrivo.';

  @override
  String get agendaFieldDate => 'Data';

  @override
  String get agendaFieldSchedule => 'Orario';

  @override
  String get agendaFieldRecurrence => 'Ripetizione';

  @override
  String get agendaFieldDescription => 'Descrizione';

  @override
  String get agendaFieldFrom => 'Da';

  @override
  String get agendaFieldUntil => 'Fino a';

  @override
  String get agendaTitleLabel => 'Titolo *';

  @override
  String get agendaTitleHint => 'Es. Allenamento, Riunione con cliente';

  @override
  String get agendaTitleRequired => 'Il titolo è obbligatorio';

  @override
  String get agendaTitleMaxLength => 'Massimo 120 caratteri';

  @override
  String get agendaDescriptionLabel => 'Descrizione (facoltativa)';

  @override
  String get agendaDescriptionHint => 'Aggiungi note o dettagli...';

  @override
  String get agendaActivityTypeLabel => 'Tipo di attività';

  @override
  String get agendaRepeatLabel => 'Ripeti (facoltativo)';

  @override
  String get agendaSchedulePayment => 'Programma un pagamento';

  @override
  String get agendaRecurrenceNone => 'Non si ripete';

  @override
  String get agendaRecurrenceWeekly => 'Ogni settimana';

  @override
  String get agendaRecurrenceMonthly => 'Ogni mese';

  @override
  String get agendaRecurrenceYearly => 'Ogni anno';

  @override
  String get agendaReminderNone => 'Nessun promemoria';

  @override
  String get agendaReminderAtEvent => 'Al momento dell\'evento';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minuti prima';
  }

  @override
  String get agendaReminderHour => '1 ora prima';

  @override
  String agendaReminderHours(int hours) {
    return '$hours ore prima';
  }

  @override
  String get agendaReminderDay => '1 giorno prima';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Studio';

  @override
  String get agendaWork => 'Lavoro';

  @override
  String get agendaMeeting => 'Riunione';

  @override
  String get agendaAppointment => 'Appuntamento';

  @override
  String get agendaPersonal => 'Personale';

  @override
  String get agendaOther => 'Altro';

  @override
  String get agendaDeleteTitle => 'Eliminare questa attività?';

  @override
  String agendaDeleteBody(String title) {
    return 'Questa azione non può essere annullata. Tutte le occorrenze future di \"$title\" verranno eliminate.';
  }

  @override
  String get agendaExternalCalendar => 'Calendario esterno';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'In arrivo';

  @override
  String get agendaRemindersSection => 'Promemoria';

  @override
  String get agendaRemindersTitle => 'Promemoria attività';

  @override
  String get agendaRemindersLead =>
      'Ricevi una notifica prima che le tue attività inizino';

  @override
  String get agendaLeadTime => 'Tempo di preavviso';

  @override
  String get agendaDefaultView => 'Vista predefinita';

  @override
  String get agendaViewListDay => 'Elenco raggruppato per giorno';

  @override
  String get agendaViewCalendarMonth => 'Calendario mensile';

  @override
  String get agendaSyncConnect => 'Collega il tuo calendario';

  @override
  String get agendaSyncBody =>
      'Sincronizza i tuoi eventi con calendari esterni per vedere attività e finanze in un unico posto.';

  @override
  String get agendaSyncPhase2 => 'Integrazione in sviluppo (fase 2)';

  @override
  String get agendaActivity => 'Attività';

  @override
  String get agendaReminder => 'Promemoria';

  @override
  String get agendaCalendars => 'Calendari';

  @override
  String get agendaMyCalendar => 'Il mio calendario';

  @override
  String get agendaErrorNetwork => 'Controlla la connessione e riprova';
}
