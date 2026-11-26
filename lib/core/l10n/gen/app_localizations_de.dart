// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Zurück';

  @override
  String get commonComingSoon => 'Bald verfügbar';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Betrag ausgeblendet';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Keine Verbindung';

  @override
  String get errorUnknown =>
      'Etwas ist schiefgelaufen. Versuch es noch einmal.';

  @override
  String get sessionExpired =>
      'Deine Sitzung ist abgelaufen. Melde dich erneut an';

  @override
  String get registerTitle => 'Konto erstellen';

  @override
  String get registerEmailTitle => 'Deine E-Mail';

  @override
  String get registerEmailSubtitle =>
      'Wir schicken dir einen Link zur Bestätigung';

  @override
  String get registerEmailInvalid =>
      'Prüf deine E-Mail-Adresse, da fehlt etwas';

  @override
  String get registerEmailTaken => 'Für diese E-Mail gibt es schon ein Konto';

  @override
  String get registerEmailTakenTitle => 'Du hast schon ein Konto';

  @override
  String get registerEmailTakenBody => 'Melde dich mit deinem Passwort an';

  @override
  String get registerForgotPassword => 'Passwort vergessen?';

  @override
  String get registerSendLink => 'Link senden';

  @override
  String get verifyEmailTitle => 'Schau in dein Postfach';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Der Link läuft in $minutes Min. ab';
  }

  @override
  String get verifyEmailTapLink =>
      'Tippe auf den Link, den wir dir geschickt haben';

  @override
  String get verifyEmailContinue => 'Bestätigt · Weiter';

  @override
  String get verifyEmailResend => 'Link erneut senden';

  @override
  String verifyEmailResendIn(String time) {
    return 'Erneut senden in $time';
  }

  @override
  String get verifyEmailResent => 'Link erneut gesendet';

  @override
  String get verifyEmailChange => 'E-Mail ändern';

  @override
  String get verifyEmailNotSeenTitle => 'Noch nicht bestätigt';

  @override
  String get verifyEmailNotSeenBody => 'Öffne den Link aus deiner E-Mail';

  @override
  String get verifyEmailExpiredTitle => 'Der Link ist abgelaufen';

  @override
  String get verifyEmailExpiredBody =>
      'Er gilt 5 Minuten. Fordere einen neuen an.';

  @override
  String get verifyEmailSendNew => 'Neuen Link senden';

  @override
  String get verifyEmailVerifiedTitle => 'E-Mail bestätigt';

  @override
  String get verifyEmailVerifiedBody => 'Jetzt kannst du dein Konto erstellen';

  @override
  String get verifyEmailVerifiedContinue => 'Weiter';

  @override
  String get verifyEmailRestart => 'Bestätige deine E-Mail erneut';

  @override
  String get detailsTitle => 'Deine Daten';

  @override
  String get resetEmailTitle => 'Passwort vergessen?';

  @override
  String get resetEmailSubtitle =>
      'Gib deine E-Mail ein und wir schicken dir einen 6-stelligen Code, um ein neues zu erstellen';

  @override
  String get resetBackToLogin => 'Zurück zur Anmeldung';

  @override
  String resetExpiresIn(int minutes) {
    return 'Wenn es für deine E-Mail ein Konto gibt, schicken wir dir einen 6-stelligen Code. Er läuft in $minutes Min. ab';
  }

  @override
  String get resetSendCode => 'Code senden';

  @override
  String get resetCodeLabel => '6-stelliger Code';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Der Code stimmt nicht oder ist abgelaufen. Fordere einen neuen an';

  @override
  String get resetVerifyCode => 'Code prüfen';

  @override
  String get resetResendCode => 'Code erneut senden';

  @override
  String get resetCodeResent => 'Code erneut gesendet';

  @override
  String get resetDemoCode => 'Demomodus: Der Code ist 123456';

  @override
  String get resetNewTitle => 'Erstelle dein neues Passwort';

  @override
  String get resetNewSubtitle =>
      'Beim Speichern wirst du auf deinen anderen Geräten abgemeldet';

  @override
  String get resetNewPasswordLabel => 'Neues Passwort';

  @override
  String get resetSave => 'Passwort speichern';

  @override
  String get resetDoneTitle => 'Passwort aktualisiert';

  @override
  String get resetDoneBody =>
      'Jetzt kannst du dich mit deinem neuen Passwort anmelden';

  @override
  String get resetSignIn => 'Anmelden';

  @override
  String detailsEmailVerified(String email) {
    return '$email bestätigt';
  }

  @override
  String get registerFirstNameLabel => 'Vorname';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Nachname';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-Mail';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Passwort';

  @override
  String get registerPasswordConfirmLabel => 'Passwort bestätigen';

  @override
  String get registerPasswordsMatch => 'Die Passwörter stimmen überein';

  @override
  String get registerPasswordsDontMatch =>
      'Die Passwörter stimmen nicht überein';

  @override
  String get passwordShow => 'Passwort anzeigen';

  @override
  String get passwordHide => 'Passwort ausblenden';

  @override
  String get registerPasswordStrengthWeak => 'Schwaches Passwort';

  @override
  String get registerPasswordStrengthFair => 'Mittleres Passwort';

  @override
  String get registerPasswordStrengthGood => 'Sicheres Passwort';

  @override
  String get registerPasswordStrengthStrong => 'Sehr sicheres Passwort';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level von $total';
  }

  @override
  String get registerTermsPrefix => 'Ich akzeptiere die ';

  @override
  String get registerTermsLink => 'Nutzungsbedingungen';

  @override
  String get registerTermsMiddle => ' und die ';

  @override
  String get registerPrivacyLink => 'Datenschutzerklärung';

  @override
  String get registerSubmit => 'Konto erstellen';

  @override
  String get registerHaveAccount => 'Schon ein Konto? ';

  @override
  String get registerSignIn => 'Anmelden';

  @override
  String get registerErrorRequired => 'Dieses Feld ist erforderlich';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Verwende mindestens $min Zeichen';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Die Bedingungen haben sich geändert. Aktualisiere die App, um sie zu akzeptieren';

  @override
  String get registerErrorVerificationExpired =>
      'Deine Bestätigung ist abgelaufen. Fordere einen neuen Link an';

  @override
  String get registerErrorEmailNotVerified =>
      'Deine E-Mail ist noch nicht bestätigt';

  @override
  String get placeholderQuickAddTitle => 'Erfassen';

  @override
  String get placeholderSettingsTitle => 'Einstellungen';

  @override
  String get placeholderNoticesTitle => 'Benachrichtigungen';

  @override
  String get placeholderAccountsTitle => 'Konten';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Buchungen';

  @override
  String get navGoals => 'Ziele';

  @override
  String get navScenarios => 'Szenarien';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Buchung erfassen';

  @override
  String get navMain => 'Start';

  @override
  String get mapProfile => 'Profil und Einstellungen';

  @override
  String get mapNotices => 'Benachrichtigungen';

  @override
  String get mapShowAmounts => 'Beträge anzeigen';

  @override
  String get mapHideAmounts => 'Beträge ausblenden';

  @override
  String get mapCurrencies => 'Währung';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'gesamt';

  @override
  String get mapIncome => 'Einnahmen';

  @override
  String get mapExpenses => 'Ausgaben';

  @override
  String get mapPayables => 'Offen';

  @override
  String get mapOpenBreakdown =>
      'Sieh dir an, woraus sich Safe to Spend ergibt';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Im Plan · noch $days Tage',
      one: 'Im Plan · noch 1 Tag',
      zero: 'Im Plan · letzter Tag',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Noch $days Tage',
      one: 'Noch 1 Tag',
      zero: 'Letzter Tag des Zeitraums',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Hauptwährung';

  @override
  String get mapEstimate => 'Schätzung auf Basis deiner Daten';

  @override
  String get mapNegative =>
      'Deine Verpflichtungen im Zeitraum übersteigen dein verfügbares Guthaben';

  @override
  String get mapError => 'Wir konnten dein Safe to Spend nicht berechnen';

  @override
  String get mapRetry => 'Erneut versuchen';

  @override
  String get mapEmptyTitle => 'Deine Map ist leer';

  @override
  String get mapEmptyBody =>
      'Füge deine Einnahmen hinzu, um zu sehen, wie viel du ausgeben kannst';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Zurück';

  @override
  String get safeToSpendBalance => 'Aktueller Kontostand';

  @override
  String get safeToSpendRecurring => 'Fixe Zahlungen';

  @override
  String get safeToSpendPlannedSavings => 'Geplantes Sparen';

  @override
  String get safeToSpendGoals => 'Einzahlungen in Ziele';

  @override
  String get safeToSpendFree => 'Frei';

  @override
  String get safeToSpendEditSavings => 'Geplantes Sparen bearbeiten';

  @override
  String get safeToSpendDefineSavings => 'Festlegen';

  @override
  String get safeToSpendChart =>
      'Aktueller Kontostand minus offene Fixzahlungen, geplantes Sparen und Einzahlungen in Ziele: was frei bleibt';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Zeitraum vom $start bis $end';
  }

  @override
  String get mapCash => 'Bargeld';

  @override
  String get mapCard => 'Karte';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count weitere',
      one: '+1 weiteres',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Alle Konten anzeigen';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Karte •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Vervollständige deine Map';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done von $total';
  }

  @override
  String get mapSetupIncome => 'Füge deine Einnahmen hinzu';

  @override
  String get mapSetupFixedExpenses => 'Füge Fixkosten hinzu';

  @override
  String get mapSetupFirstExpense => 'Erfasse deine erste Ausgabe';

  @override
  String get mapSetupDone => 'Erledigt';

  @override
  String get mapBudgetsTitle => 'Budgets';

  @override
  String get mapBudgetsEmpty =>
      'Lege für eine Kategorie ein Monatslimit fest und sieh, wie schnell du ausgibst.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % verbraucht';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Bedarf';

  @override
  String get mapFlowLifestyle => 'Lifestyle';

  @override
  String get mapFlowGoals => 'Ziele';

  @override
  String get mapFlowAvailable => 'Verfügbar';

  @override
  String get mapAllCurrencies => 'Alle';

  @override
  String get mapAllNote => 'Jede Währung für sich, ohne sie zu addieren';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · Haupt';
  }

  @override
  String get mapNoAccounts =>
      'Füge ein Konto hinzu, um zu sehen, wie viel du ausgeben kannst';

  @override
  String get loginLogoLabel => 'MoneyMap-Logo';

  @override
  String get loginEmailLabel => 'E-Mail';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Passwort';

  @override
  String get loginSubmit => 'Anmelden';

  @override
  String get loginOrContinueWith => 'oder weiter mit';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Weiter mit Google';

  @override
  String get loginAppleSemantics => 'Weiter mit Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Google konnte auf diesem Handy nicht geöffnet werden';

  @override
  String get loginErrorGoogle =>
      'Google hat dein Konto nicht bestätigt. Versuch es noch einmal';

  @override
  String get loginErrorAppleUnavailable =>
      'Apple konnte auf diesem Handy nicht geöffnet werden';

  @override
  String get loginErrorApple =>
      'Apple hat dein Konto nicht bestätigt. Versuch es noch einmal';

  @override
  String get profileTitle => 'Vervollständige dein Profil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Es ist zu viel Zeit vergangen. Melde dich erneut mit $provider an';
  }

  @override
  String get profileErrorEmailRequired =>
      'Gib deine E-Mail ein, um das Konto zu erstellen';

  @override
  String get loginNewHere => 'Neu hier? ';

  @override
  String get loginCreateAccount => 'Konto erstellen';

  @override
  String get loginErrorInvalidCredentials => 'E-Mail oder Passwort falsch';

  @override
  String get loginErrorRateLimited =>
      'Zu viele Versuche. Warte einen Moment und versuch es noch einmal';

  @override
  String onboardingStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get onboardingLoadError => 'Wir konnten deine Daten nicht laden';

  @override
  String get onboardingRetry => 'Erneut versuchen';

  @override
  String get onboardingContinue => 'Weiter';

  @override
  String get onboardingErrorPlanLimit =>
      'Dein Tarif erlaubt keine weitere Karte. Du kannst sie später unter Tarife hinzufügen';

  @override
  String get onboardingErrorCurrency =>
      'Diese Währung ist nicht verfügbar. Wähle eine andere';

  @override
  String get onboardingErrorCategory =>
      'Wir haben die Kategorie nicht gefunden. Du kannst sie später hinzufügen';

  @override
  String get onboardingCountryTitle => 'In welchem Land lebst du?';

  @override
  String get onboardingCountrySubtitle =>
      'Anhand deines Landes schlagen wir deine Währung und deine Banken vor';

  @override
  String get onboardingCountrySearch => 'Land suchen';

  @override
  String get onboardingCountryEmpty => 'Wir haben dieses Land nicht gefunden';

  @override
  String get onboardingSuggestedCurrency => 'Vorgeschlagene Währung';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Banken',
      one: '1 Bank',
      zero: 'Keine Banken',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Wähle deine Hauptwährung';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Vorschlag für $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Ändern';

  @override
  String get onboardingCurrencySuggestedBadge => 'VORSCHLAG';

  @override
  String get onboardingCurrencyFreePlan =>
      'Im Gratis-Tarif nutzt du 1 Währung.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Alle $count Währungen anzeigen';
  }

  @override
  String get onboardingCurrencySeeLess => 'Weniger anzeigen';

  @override
  String get onboardingCurrencyNoConversion =>
      'Du kannst Konten in anderen Währungen haben. MoneyMap rechnet nicht zwischen ihnen um';

  @override
  String get onboardingAccountsTitle => 'Wo ist dein Geld?';

  @override
  String get onboardingAccountsSubtitle =>
      'Dein Bargeld und die Karten, die du nutzt';

  @override
  String get onboardingCash => 'Bargeld';

  @override
  String onboardingCashLabel(String currency) {
    return 'Bargeldbestand in $currency';
  }

  @override
  String get onboardingCards => 'Deine Karten';

  @override
  String get onboardingCardsFreeChip => 'Gratis · 1 Karte';

  @override
  String get onboardingBankSearch => 'Bank oder Wallet suchen';

  @override
  String get onboardingBankCustom => 'Eigene';

  @override
  String get onboardingErrorAmount =>
      'Prüf den Betrag: Er hat mehr Nachkommastellen, als die Währung nutzt';

  @override
  String get onboardingErrorValidation =>
      'Prüf die Angaben und versuch es noch einmal';

  @override
  String get onboardingErrorIncomplete =>
      'Ein Schritt fehlt noch: Wir bringen dich hin';

  @override
  String get onboardingBankOthers => 'Weitere';

  @override
  String get onboardingBankAllTitle => 'Banken und Wallets';

  @override
  String get onboardingCardSaved => 'Karte hinzugefügt';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Karte $bank mit Endziffern $last4 hinzugefügt';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Gratis-Tarif: 1 Karte von 1 Institut. Für mehr sieh dir die Tarife an';

  @override
  String get onboardingCardBankName => 'Bank oder Wallet';

  @override
  String get onboardingCardLast4 => 'Letzte 4 Ziffern';

  @override
  String get onboardingCardLast4Invalid => 'Es sind 4 Ziffern';

  @override
  String get onboardingCardLast4Required => 'Gib die letzten 4 Ziffern ein';

  @override
  String get onboardingCardBalance => 'Aktueller Kontostand';

  @override
  String get onboardingCardTitle => 'Deine Karte';

  @override
  String get onboardingCustomCardTitle => 'Eigene Karte';

  @override
  String get onboardingCardEntity => 'Institut';

  @override
  String get onboardingCardWriteManual => 'Manuell eingeben';

  @override
  String get onboardingCardFromCatalog => 'Aus der Liste wählen';

  @override
  String get onboardingCardChange => 'Ändern';

  @override
  String get onboardingCardDefaultBank => 'Meine Bank';

  @override
  String get onboardingCardPreviewBalance => 'Kontostand';

  @override
  String get onboardingCardSave => 'Karte speichern';

  @override
  String get onboardingCashOnly => 'Vorerst nur Bargeld';

  @override
  String get onboardingPeriodTitle => 'Wie oft planst du?';

  @override
  String get onboardingPeriodSubtitle =>
      'So berechnen wir, wie viel dir in jedem Zeitraum frei bleibt';

  @override
  String get onboardingPeriodWeekly => 'Wöchentlich';

  @override
  String get onboardingPeriodWeeklyDetail => 'Jeden Montag';

  @override
  String get onboardingPeriodSemiMonthly => 'Halbmonatlich';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Am 1. und 15.';

  @override
  String get onboardingPeriodMonthly => 'Monatlich';

  @override
  String get onboardingPeriodMonthlyDetail => 'Am 1. jedes Monats';

  @override
  String get onboardingSkipIncomeAndExpenses =>
      'Einnahmen und Ausgaben überspringen';

  @override
  String onboardingCardName(String bank) {
    return 'Karte $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Insgesamt verfügbar';

  @override
  String get onboardingIncomeTitle => 'Wie viel bekommst du im Monat?';

  @override
  String get onboardingOptional => 'Optional. Du kannst es später hinzufügen.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Monatliche Einnahmen in $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Jeden Monat';

  @override
  String get onboardingIncomeOther => 'Weitere Einnahme';

  @override
  String get onboardingIncomeFallback => 'Monatliche Einnahmen';

  @override
  String get onboardingExpensesTitle => 'Deine monatlichen Fixkosten';

  @override
  String get onboardingExpensesSubtitle =>
      'Optional. Du kannst sie später hinzufügen.';

  @override
  String get onboardingExpenseAdd => 'Fixkosten hinzufügen';

  @override
  String get onboardingExpenseName => 'Name der Ausgabe';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Betrag für $name';
  }

  @override
  String get onboardingExpenseFallback => 'Fixkosten';

  @override
  String get onboardingCommittedMonth => 'Gebunden pro Monat';

  @override
  String get onboardingSeeMoneyMap => 'Mein MoneyMap ansehen';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Einnahmen';

  @override
  String get onboardingCommitted => 'Gebunden';

  @override
  String get onboardingBalance => 'Kontostand';

  @override
  String get onboardingGoalsLater => 'Ziele später';

  @override
  String get onboardingBudgetsLater => 'Budgets später';

  @override
  String get onboardingFirstExpense => 'Meine erste Ausgabe erfassen';

  @override
  String get onboardingGoToMap => 'Zur Map';

  @override
  String get onboardingAmountInvalid => 'Prüf den Betrag';

  @override
  String get onboardingAmountTooLarge => 'Der Betrag ist zu hoch';

  @override
  String get onboardingAmountZero => 'Gib einen Betrag über 0 ein';

  @override
  String get onboardingCardNameRequired =>
      'Gib den Namen der Bank oder des Wallets ein';

  @override
  String get onboardingExpenseNameRequired => 'Gib der Ausgabe einen Namen';

  @override
  String get onboardingNameTooLong => 'Das ist zu lang';

  @override
  String get nameNeedsText =>
      'Verwende Buchstaben oder Zahlen im Namen, nicht nur Symbole oder Emojis';

  @override
  String get onboardingClearSearch => 'Suche löschen';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get placeholderPlansTitle => 'Tarife';

  @override
  String get accountsTitle => 'Konten';

  @override
  String get accountsNew => 'Neues Konto';

  @override
  String get accountsNewTitle => 'Neues Konto';

  @override
  String get accountsEditTitle => 'Konto bearbeiten';

  @override
  String get accountsEmpty =>
      'Du hast noch keine Konten. Füge dein Bargeld oder deine Karte hinzu, um loszulegen.';

  @override
  String get accountsNotFound => 'Wir haben dieses Konto nicht gefunden.';

  @override
  String get accountsDefault => 'Standard';

  @override
  String get accountsTypeLabel => 'Kontoart';

  @override
  String get accountsTypeCash => 'Bargeld';

  @override
  String get accountsTypeCard => 'Karte';

  @override
  String get accountsName => 'Name';

  @override
  String get accountsNameHintCash => 'Bargeld';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Aktueller Kontostand';

  @override
  String get accountsCurrency => 'Währung';

  @override
  String get accountsCurrencyHint =>
      'Die Währung lässt sich nur ändern, solange das Konto keine Buchungen hat.';

  @override
  String get accountsCurrencySearch => 'Nach Code oder Name suchen';

  @override
  String get accountsCurrencyNoMatch => 'Keine Währung mit diesem Namen';

  @override
  String get accountsMyCurrencies => 'Meine Währungen';

  @override
  String get accountsOtherCurrencies => 'Weitere Währungen';

  @override
  String get accountsMainCurrency => 'Hauptwährung';

  @override
  String get accountsLast4 => 'Letzte 4';

  @override
  String get accountsBank => 'Finanzinstitut';

  @override
  String get accountsBankHint => 'Wähle deine Bank';

  @override
  String get accountsSave => 'Speichern';

  @override
  String get accountsSeePlans => 'Tarife ansehen';

  @override
  String get accountsCreateAnother => 'Weiteres Konto erstellen';

  @override
  String get accountsErrorNameEmpty => 'Gib dem Konto einen Namen';

  @override
  String get accountsErrorNameTooLong => 'Das ist zu lang';

  @override
  String get accountsErrorLast4 => 'Gib die letzten 4 Ziffern ein';

  @override
  String get accountsErrorBank => 'Wähle das Finanzinstitut';

  @override
  String get accountsErrorAmount => 'Prüf den Betrag';

  @override
  String get accountsErrorPlanLimit =>
      'Dein Tarif erlaubt keine weiteren Karten';

  @override
  String get accountsErrorNameTaken =>
      'Du hast schon ein Konto mit diesem Namen';

  @override
  String get accountsErrorCurrencyLocked =>
      'Dieses Konto hat schon Buchungen: Seine Währung lässt sich nicht ändern. Erstelle ein anderes Konto in dieser Währung.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Diese Währung ist nicht mehr verfügbar';

  @override
  String get accountsErrorValidation => 'Prüf die Kontodaten';

  @override
  String get quickAddTitle => 'Erfassen';

  @override
  String get quickAddKind => 'Buchungsart';

  @override
  String get quickAddExpense => 'Ausgabe';

  @override
  String get quickAddIncome => 'Einnahme';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Betrag: $amount';
  }

  @override
  String get quickAddCategory => 'Kategorie';

  @override
  String get quickAddMoreCategories => 'Mehr';

  @override
  String get quickAddKeypad => 'Ziffernblock';

  @override
  String get quickAddComma => 'Dezimalkomma';

  @override
  String get quickAddDelete => 'Löschen';

  @override
  String get quickAddToday => 'Heute';

  @override
  String get quickAddSave => 'Speichern';

  @override
  String get quickAddDescription => 'Beschreibung (optional)';

  @override
  String get quickAddDescriptionHint => 'Z. B.: Mittagessen mit dem Team';

  @override
  String get descriptionTooLong =>
      'Die Beschreibung darf bis zu 200 Zeichen haben';

  @override
  String get quickAddSavedExpense => 'Ausgabe erfasst';

  @override
  String get quickAddSavedIncome => 'Einnahme erfasst';

  @override
  String get quickAddReceiptFailed =>
      'Ausgabe erfasst, aber der Beleg konnte nicht hochgeladen werden. Häng ihn in der Ausgabe an.';

  @override
  String get quickAddNoAccounts =>
      'Um eine Buchung zu erfassen, erstelle zuerst ein Konto.';

  @override
  String get quickAddErrorNetwork =>
      'Keine Verbindung. Deine Daten sind noch da: Tippe auf Speichern, um es erneut zu versuchen.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Dieser Betrag ist nicht in der Währung dieses Kontos';

  @override
  String get movementsEmpty =>
      'Du hast noch keine Buchungen erfasst. Tippe auf +, um die erste anzulegen.';

  @override
  String get movementsNoMatch => 'Keine Buchungen mit diesem Filter.';

  @override
  String get movementsToday => 'Heute';

  @override
  String get movementsYesterday => 'Gestern';

  @override
  String get movementsMore => 'Mehr anzeigen';

  @override
  String get movementsLoading => 'Wird geladen…';

  @override
  String get movementsAll => 'Alle';

  @override
  String get movementsExpenses => 'Ausgaben';

  @override
  String get movementsIncomes => 'Einnahmen';

  @override
  String get movementsTransfers => 'Umbuchungen';

  @override
  String get movementsGoals => 'Ziele';

  @override
  String movementsGoalContribution(String goal) {
    return 'Einzahlung in $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Entnahme aus $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Keine Einzahlungen oder Entnahmen bei Zielen mit diesen Filtern.';

  @override
  String get movementsAccountFilter => 'Nach Konto filtern';

  @override
  String get movementsAllAccounts => 'Alle Konten';

  @override
  String get movementsTransfer => 'Umbuchung';

  @override
  String get movementsNoCategory => 'Ohne Kategorie';

  @override
  String get movementTitle => 'Buchung';

  @override
  String get movementNotFound => 'Wir haben diese Buchung nicht gefunden.';

  @override
  String get movementAccount => 'Konto';

  @override
  String get movementOtherCurrency =>
      'Für eine andere Währung lösch diese Buchung und erfasse sie auf einem Konto in dieser Währung.';

  @override
  String get movementDate => 'Datum';

  @override
  String get movementDescription => 'Beschreibung';

  @override
  String get movementDescriptionText =>
      'Die Beschreibung braucht Buchstaben oder Zahlen, nicht nur Symbole oder Emojis';

  @override
  String get movementAmount => 'Betrag';

  @override
  String get movementSave => 'Änderungen speichern';

  @override
  String get movementDelete => 'Buchung löschen';

  @override
  String get movementDeleteTitle => 'Diese Buchung löschen?';

  @override
  String get movementDeleteBody => 'Der Betrag geht zurück auf den Kontostand.';

  @override
  String get movementDeleteCancel => 'Abbrechen';

  @override
  String get movementDeleteConfirm => 'Löschen';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Einnahmen';

  @override
  String get moneyFlowNeeds => 'Bedarf';

  @override
  String get moneyFlowLifestyle => 'Lifestyle';

  @override
  String get moneyFlowGoals => 'Ziele';

  @override
  String get moneyFlowAvailable => 'Verfügbar';

  @override
  String get moneyFlowNoAccounts =>
      'Erstelle ein Konto, um zu sehen, wohin dein Geld fließt.';

  @override
  String get moneyFlowNoCategories =>
      'Keine Ausgaben in dieser Gruppe im Zeitraum.';

  @override
  String get moneyFlowMonth => 'Monat';

  @override
  String get goalsNew => 'Neues Ziel';

  @override
  String get goalsNewTitle => 'Neues Ziel';

  @override
  String get goalsEditTitle => 'Ziel bearbeiten';

  @override
  String get goalsEmpty =>
      'Du hast noch keine Ziele. Erstelle das erste und sieh, wie deine Ersparnisse wachsen.';

  @override
  String get goalsNotFound => 'Wir haben dieses Ziel nicht gefunden.';

  @override
  String get goalsAchieved => 'Erreicht';

  @override
  String get goalsPaused => 'Pausiert';

  @override
  String goalsProgress(int percent) {
    return 'Fortschritt $percent Prozent';
  }

  @override
  String get goalsPriority => 'Priorität';

  @override
  String get goalsPriority1 => 'Sehr hoch';

  @override
  String get goalsPriority2 => 'Hoch';

  @override
  String get goalsPriority3 => 'Mittel';

  @override
  String get goalsPriority4 => 'Niedrig';

  @override
  String get goalsPriority5 => 'Sehr niedrig';

  @override
  String get goalsName => 'Name';

  @override
  String get goalsNameHint => 'Notgroschen';

  @override
  String get goalsTarget => 'Zielbetrag';

  @override
  String get goalsDate => 'Zieldatum';

  @override
  String get goalsNoDate => 'Ohne Datum';

  @override
  String get goalsCreate => 'Ziel erstellen';

  @override
  String get goalsSave => 'Änderungen speichern';

  @override
  String get goalsErrorName => 'Gib dem Ziel einen Namen';

  @override
  String get goalsErrorPlanLimit =>
      'Dein Tarif erlaubt keine weiteren aktiven Ziele';

  @override
  String get goalsOf => 'von';

  @override
  String get goalsContribute => 'Einzahlen';

  @override
  String goalsContributeTo(String name) {
    return 'In $name einzahlen';
  }

  @override
  String get goalsWithdraw => 'Entnehmen';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Aus $name entnehmen';
  }

  @override
  String get goalsWithdrawAvailable => 'Im Ziel gespart';

  @override
  String get goalsWithdrawTo => 'Auf welches Konto geht es zurück?';

  @override
  String get goalsContributeFrom => 'Von welchem Konto kommt es?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Du hast kein Konto in $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Du kannst nicht mehr entnehmen, als im Ziel ist';

  @override
  String get goalsErrorAccountBalance => 'Das Konto hat nicht genug Guthaben';

  @override
  String get goalsContributeRemaining => 'Es fehlen noch';

  @override
  String get goalsContributeComplete => 'Ziel abschließen';

  @override
  String get goalsErrorExceedsRemaining =>
      'Das Ziel braucht nur noch den Rest: Mehr kannst du nicht einzahlen';

  @override
  String get goalsErrorClosed =>
      'Dieses Ziel ist schon erreicht oder archiviert: Es nimmt keine Einzahlungen mehr an';

  @override
  String get goalsErrorCurrency =>
      'Das Konto muss in der Währung des Ziels sein';

  @override
  String get goalsDelete => 'Ziel löschen';

  @override
  String goalsDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get goalsDeleteBody =>
      'Das Ziel und seine Einzahlungen werden gelöscht.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'In diesem Ziel sind $amount gespart';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Wähle vor dem Löschen, auf welches Konto das Geld zurückgeht.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Entnehmen und löschen';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Du hast kein Konto in $currency. Erstelle eins, um das Geld zurückzubekommen.';
  }

  @override
  String get goalsErrorHasSaved =>
      'In diesem Ziel ist Geld. Entnimm es auf ein Konto, bevor du es löschst.';

  @override
  String get loginBiometric => 'Gesicht oder Fingerabdruck';

  @override
  String get unlockOfferTitle =>
      'Nächstes Mal mit Gesicht oder Fingerabdruck anmelden?';

  @override
  String get unlockOfferBody =>
      'Dein Handy prüft, ob du es bist. MoneyMap sieht und speichert deine biometrischen Daten nie.';

  @override
  String get unlockOfferEnableFace => 'Gesicht aktivieren';

  @override
  String get unlockOfferEnableFingerprint => 'Fingerabdruck aktivieren';

  @override
  String get unlockOfferLater => 'Jetzt nicht';

  @override
  String unlockHello(String name) {
    return 'Hallo, $name';
  }

  @override
  String get unlockHelloAlone => 'Hallo';

  @override
  String get unlockPrivacy =>
      'Von deinem Handy geprüft · wir speichern keine Biometrie';

  @override
  String get unlockReason => 'Öffne deine MoneyMap-Sitzung';

  @override
  String get unlockUseFace => 'Gesicht verwenden';

  @override
  String get unlockUseFingerprint => 'Fingerabdruck verwenden';

  @override
  String get unlockPassword => 'Passwort';

  @override
  String get settingsLogout => 'Abmelden';

  @override
  String get settingsLogoutTitle => 'Abmelden?';

  @override
  String get settingsLogoutBody =>
      'Um dich auf diesem Handy wieder anzumelden, brauchst du dein Passwort. Das Entsperren mit Gesicht oder Fingerabdruck wird ausgeschaltet.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Was kostet es?';

  @override
  String get affordCategory => 'Kategorie';

  @override
  String get affordNoCategory => 'Ohne Kategorie';

  @override
  String get affordAnalyze => 'Analysieren';

  @override
  String get affordYesTitle => 'Das kannst du dir leisten';

  @override
  String affordYesLeft(String amount) {
    return 'Danach blieben dir noch $amount';
  }

  @override
  String get affordNotYetTitle => 'Noch nicht';

  @override
  String affordNotYetMissing(String amount) {
    return 'Dir fehlen $amount';
  }

  @override
  String get affordAvailable => 'Verfügbar für diesen Kauf';

  @override
  String get affordBalance => 'Kontostand heute';

  @override
  String get affordPending => 'Offen';

  @override
  String get affordPlannedSavings => 'Geplantes Sparen';

  @override
  String get affordGoalContributions => 'Ziele';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Noch erwartete Einnahmen';

  @override
  String get affordVariableLeft => 'Verbleibende variable Ausgaben';

  @override
  String get affordBreakdownNote =>
      'Wir ziehen nur die variablen Ausgaben für die restlichen Tage des Zeitraums ab.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate später',
      one: '1 Monat später',
      zero: 'Keine Verzögerung',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Kein Spartempo';

  @override
  String affordNotYetWhen(String month) {
    return 'Du könntest es im $month kaufen';
  }

  @override
  String get affordCurveToday => 'Heute';

  @override
  String get affordCurveSavings => 'Deine Ersparnisse';

  @override
  String get affordCurvePrice => 'Preis';

  @override
  String get affordCurveNote =>
      'Die Kurve beginnt beim Verfügbaren, nicht beim Kontostand: Sie rechnet das noch ausstehende Gehalt schon ein.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Deine Ersparnisse wachsen um $surplus im Monat und erreichen $amount im $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Mit deinen aktuellen Einnahmen und Ausgaben geht die Rechnung nicht auf. Passe deine wiederkehrenden Posten oder dein Sparen an, um ein Datum zu sehen.';

  @override
  String get affordGoalsInfo => 'Wenn du es mit deinen Zielen bezahlst:';

  @override
  String get affordLimitedHistory =>
      'Es gibt noch keine vollen Monate an Verlauf: Die variablen Ausgaben werden aus dem laufenden Monat geschätzt.';

  @override
  String get affordMonthly => 'Pro Monat';

  @override
  String affordPeriod(String start, String end) {
    return 'Vom $start bis $end';
  }

  @override
  String get affordMonthlyIncome => 'Einnahmen';

  @override
  String get affordMonthlyExpenses => 'Ausgaben';

  @override
  String get affordMonthlyGoals => 'Ziele';

  @override
  String get affordMonthlySavings => 'Sparen';

  @override
  String get affordMonthlySurplus => 'Dir bleiben';

  @override
  String get affordEstimate => 'Das ist eine Schätzung, keine Beratung.';

  @override
  String get affordEmpty =>
      'Gib den Preis ein und tippe auf Analysieren, um zu sehen, ob du es dir nach Einnahmen und Ausgaben leisten kannst. Es wird nichts gespeichert.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Deine erste Money Story kommt, wenn der Monat abgeschlossen ist.';

  @override
  String get storyFirstMonth =>
      'Das ist dein erster Monat in dieser Währung: Es gibt noch keinen Vormonat zum Vergleich.';

  @override
  String get storyRate => 'Sparquote';

  @override
  String storyRateLabel(String rate) {
    return 'Du hast $rate deiner Einnahmen gespart';
  }

  @override
  String get storyIncome => 'Eingenommen';

  @override
  String get storyExpense => 'Ausgegeben';

  @override
  String get storySavings => 'Gespart';

  @override
  String get storyDeficit => 'Zu viel ausgegeben';

  @override
  String get storyMapEntry => 'So lief dein letzter Monat';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Gespart';

  @override
  String get storySame => '= gleich';

  @override
  String storyTopBefore(String category) {
    return 'Größte Ausgabe im Vormonat · $category';
  }

  @override
  String get storyGoalsBefore => 'Einzahlungen in Ziele im Vormonat';

  @override
  String storySummary(String month, String income, String expense) {
    return 'Im $month kamen $income rein und $expense gingen raus.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Du hast $savings gespart: $rate % deiner Einnahmen.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Es gingen $deficit mehr raus als reinkamen. Hier ist etwas, das du dir vielleicht ansehen möchtest.';
  }

  @override
  String get storyBalanced => 'Es ging genauso viel raus wie reinkam.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Deine größte Ausgabe war $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Du hast $amount in deine Ziele eingezahlt.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Es kamen $difference mehr rein als im $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Es kamen $difference weniger rein als im $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Es kam genauso viel rein wie im $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Du hast $difference mehr gespart als im $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Du hast $difference weniger gespart als im $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Du hast genauso viel gespart wie im $month.';
  }

  @override
  String get settingsPersonalization => 'Personalisierung';

  @override
  String get settingsCategories => 'Kategorien';

  @override
  String get settingsBiometric => 'Gesicht oder Fingerabdruck';

  @override
  String get settingsPassword => 'Passwort';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsSaveFailed =>
      'Wir konnten die Änderung nicht speichern. Versuch es noch einmal';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeSystem => 'Wie das Handy';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsAccent => 'Akzentfarbe';

  @override
  String get settingsPrivateMode => 'Mit ausgeblendeten Beträgen öffnen';

  @override
  String get settingsPrivateModeHint =>
      '„•••“ wird angezeigt, bis du auf das Auge tippst';

  @override
  String get settingsWeekStart => 'Die Woche beginnt am';

  @override
  String get settingsWeekMonday => 'Montag';

  @override
  String get settingsWeekSunday => 'Sonntag';

  @override
  String get settingsWeekStartHint =>
      'Lege fest, mit welchem Tag deine Woche beginnt. Das gilt für Kalender und Wochenübersichten.';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageHint =>
      'Wird sofort übernommen. Mit „System“ gilt die Sprache des Handys.';

  @override
  String get settingsLanguageOnly =>
      'Im Moment gibt es MoneyMap nur auf Spanisch.';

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
  String get profileFirstName => 'Vorname';

  @override
  String get profileLastName => 'Nachname';

  @override
  String get profileDisplayName => 'Wie sollen wir dich nennen?';

  @override
  String get profileEmail => 'E-Mail';

  @override
  String get profileCountry => 'Land';

  @override
  String get profileCity => 'Stadt';

  @override
  String get profileOccupation => 'Beruf';

  @override
  String get profileRequired => 'Diese Angabe ist erforderlich';

  @override
  String get profileSave => 'Speichern';

  @override
  String get occupationStudent => 'Studierend';

  @override
  String get occupationEmployee => 'Angestellt';

  @override
  String get occupationSelfEmployed => 'Selbstständig';

  @override
  String get occupationEntrepreneur => 'Unternehmer:in';

  @override
  String get occupationUnemployed => 'Arbeitssuchend';

  @override
  String get occupationRetired => 'Im Ruhestand';

  @override
  String get occupationOther => 'Sonstiges';

  @override
  String get categoriesNew => 'Neue Kategorie';

  @override
  String get categoriesEdit => 'Kategorie bearbeiten';

  @override
  String get categoriesExpenses => 'Ausgaben';

  @override
  String get categoriesIncomes => 'Einnahmen';

  @override
  String get categoriesExpense => 'Ausgabe';

  @override
  String get categoriesIncome => 'Einnahme';

  @override
  String get categoriesName => 'Name';

  @override
  String get categoriesIcon => 'Symbol';

  @override
  String get categoriesColor => 'Farbe';

  @override
  String get categoriesDelete => 'Kategorie löschen';

  @override
  String categoriesDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get categoriesDeleteBody =>
      'Ihre Buchungen gehen nicht verloren: Sie stehen dann unter „Ohne Kategorie“.';

  @override
  String get categoriesErrorNameTaken =>
      'Du hast schon eine Kategorie mit diesem Namen';

  @override
  String get categoriesErrorTypeInUse =>
      'Sie hat schon Buchungen: Sie kann nicht von Ausgabe zu Einnahme wechseln oder umgekehrt';

  @override
  String get categoriesErrorInUse =>
      'Eine fixe Ausgabe oder Einnahme nutzt sie. Ändere dort die Kategorie und versuch es noch einmal';

  @override
  String get settingsDeleteAccount => 'Konto löschen';

  @override
  String get deleteAccountTitle => 'Konto löschen';

  @override
  String get deleteAccountLead =>
      'Dein Konto und alle deine Daten (Konten, Buchungen, Ziele und Einstellungen) werden in 30 Tagen gelöscht.';

  @override
  String get deleteAccountCancelHint =>
      'Wenn du dich vor diesem Datum wieder anmeldest, wird die Löschung abgebrochen.';

  @override
  String get deleteAccountSessions => 'Du wirst auf allen Geräten abgemeldet.';

  @override
  String get deleteAccountPasswordLabel => 'Bestätige mit deinem Passwort';

  @override
  String get deleteAccountConfirm => 'Mein Konto löschen';

  @override
  String get deleteAccountOr => 'oder bestätige mit';

  @override
  String get deleteAccountGoogleSemantics => 'Mit Google bestätigen';

  @override
  String get deleteAccountAppleSemantics => 'Mit Apple bestätigen';

  @override
  String get deleteAccountWrongPassword => 'Das Passwort stimmt nicht';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Dein Konto wird am $date gelöscht';
  }

  @override
  String get deleteAccountDoneBody =>
      'Wenn du es dir anders überlegst, melde dich vor diesem Datum an und die Löschung wird abgebrochen.';

  @override
  String get deleteAccountDoneOk => 'Verstanden';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Zeitraum';

  @override
  String forecastDays(int days) {
    return '$days T';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days Tage';
  }

  @override
  String get forecastToday => 'Heute';

  @override
  String forecastOnDate(String date) {
    return 'Am $date hast du';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount ggü. heute';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Prognostizierter Kontostand: heute $today, $d30 in 30 Tagen, $d60 in 60 und $d90 in 90';
  }

  @override
  String get forecastAssumptionsTitle => 'WORAUS ES SICH ERGIBT';

  @override
  String get forecastEvery30 => 'ALLE 30 TAGE';

  @override
  String get forecastRowBalance => 'Du hast heute';

  @override
  String get forecastRowBalanceSub => 'Stand deiner Konten';

  @override
  String get forecastRowIncome => 'Feste Einnahmen';

  @override
  String get forecastRowIncomeSub =>
      'Die in den nächsten 30 Tagen fällig werden';

  @override
  String get forecastRowExpenses => 'Fixe Zahlungen';

  @override
  String get forecastRowExpensesSub =>
      'Die in den nächsten 30 Tagen fällig werden';

  @override
  String get forecastRowGoals => 'Ziele';

  @override
  String get forecastRowGoalsSub => 'Was du jeden Monat zurücklegst';

  @override
  String get forecastRowVariable => 'Alltag';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Durchschnitt deiner letzten $count Monate',
      one: 'Durchschnitt deines letzten Monats',
      zero: 'Der bisherige Monat, auf 30 Tage hochgerechnet',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Schätzung anhand deiner Durchschnittswerte · keine Empfehlung';

  @override
  String forecastGoesNegative(String date) {
    return 'In diesem Tempo würde dein Kontostand um den $date unter null fallen.';
  }

  @override
  String get forecastLimitedHistory =>
      'Du hast noch wenig Verlauf: Die Schätzung wird mit mehr Buchungen genauer.';

  @override
  String get forecastNoAccounts =>
      'Füge ein Konto hinzu, um zu sehen, wie sich dein Kontostand entwickelt.';

  @override
  String mapForecastTitle(String date) {
    return 'In 30 Tagen · $date';
  }

  @override
  String get mapForecastToday => 'Du hast heute';

  @override
  String get mapForecastIncome => 'Kommt rein';

  @override
  String get mapForecastExpenses => 'Fixe Zahlungen';

  @override
  String get mapForecastOpen => 'Forecast öffnen';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Zeitraum';

  @override
  String get whatIfPeriodMonth => 'Monat';

  @override
  String get whatIfPeriodSemiMonthly => 'Halbmonat';

  @override
  String get whatIfPeriodWeekly => 'Woche';

  @override
  String get whatIfCurrency => 'Währung';

  @override
  String get whatIfSource => 'Woher kommt es?';

  @override
  String get whatIfAllAccounts => 'Alle Konten';

  @override
  String get whatIfTotal => 'Summe des Zeitraums';

  @override
  String whatIfRange(String start, String end) {
    return 'Vom $start bis $end';
  }

  @override
  String get whatIfGeneral => 'Wie du insgesamt dastehst';

  @override
  String whatIfToday(String amount) {
    return 'Heute $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount ggü. Ist';
  }

  @override
  String get whatIfReset => 'Zurücksetzen';

  @override
  String get whatIfExpensesTitle => 'Ausgaben';

  @override
  String get whatIfIncomeTitle => 'Einnahmen';

  @override
  String get whatIfOtherExpenses => 'Sonstige Ausgaben';

  @override
  String get whatIfOtherIncome => 'Sonstige Einnahmen';

  @override
  String get whatIfNoCategory => 'Ohne Kategorie';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du erreichst es in $count Monaten',
      one: 'Du erreichst es in 1 Monat',
      zero: 'Schon erreicht',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Nie';

  @override
  String get whatIfNothingSaved =>
      'Es wird nichts gespeichert: Das ist eine Schätzung, keine Beratung.';

  @override
  String whatIfAmountOf(String name) {
    return 'Betrag für $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Was ändert sich';

  @override
  String get whatIfKindIncome => 'Einnahme';

  @override
  String get whatIfKindExpense => 'Fixe Ausgabe';

  @override
  String get whatIfKindGoal => 'Einzahlung Ziel';

  @override
  String get whatIfKindSavings => 'Sparen';

  @override
  String get whatIfIncomeUp => 'Steigt';

  @override
  String get whatIfIncomeDown => 'Sinkt';

  @override
  String get whatIfExpenseAdd => 'Hinzufügen';

  @override
  String get whatIfExpenseRemove => 'Streichen';

  @override
  String get whatIfAmountMonthly => 'Wie viel pro Monat?';

  @override
  String get whatIfAmountGoal => 'Neue Einzahlung pro Monat';

  @override
  String get whatIfAmountSavings => 'Neues Sparen im Zeitraum';

  @override
  String get whatIfGoalPick => 'Ziel';

  @override
  String get whatIfNoGoals => 'Du hast keine aktiven Ziele in dieser Währung';

  @override
  String whatIfChangeNumber(int number) {
    return 'Änderung $number';
  }

  @override
  String get whatIfSecond => 'Zweite Änderung';

  @override
  String get whatIfRemove => 'Diese Änderung entfernen';

  @override
  String get whatIfSimulate => 'Simulieren';

  @override
  String get whatIfEmpty =>
      'Wähle, was sich ändert, und tippe auf Simulieren, um dein Safe to Spend, deinen Kontostand und deine Ziele vorher und nachher zu sehen. Es wird nichts gespeichert.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend ändert sich von $before auf $after';
  }

  @override
  String get whatIfBefore => 'Vorher';

  @override
  String get whatIfAfter => 'Mit den Änderungen';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Kontostand nach 30, 60 und 90 Tagen. Vorher: $before. Mit den Änderungen: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Deine Ziele';

  @override
  String whatIfGoalSame(String month) {
    return '$month · gleich';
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
      other: '$count Monate später',
      one: '1 Monat später',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate früher',
      one: '1 Monat früher',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Mit diesen Änderungen würde dein Kontostand um den $date unter null fallen.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Annahmen: Zeitraum vom $start bis $end und Sparen von $before pro Monat ($after mit den Änderungen). Das ist eine Schätzung, keine Beratung.';
  }

  @override
  String get whatIfErrorGoal =>
      'Dieses Ziel ist nicht mehr verfügbar: Wähle ein anderes';

  @override
  String get menuTitle => 'Alle Bildschirme';

  @override
  String get menuOpen => 'Alle Bildschirme';

  @override
  String get menuSectionToday => 'Dein Geld heute';

  @override
  String get menuSectionMoney => 'Konten und Buchungen';

  @override
  String get menuSectionPlans => 'Ziele und Szenarien';

  @override
  String get menuSectionAccount => 'Dein Konto';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Neues Konto';

  @override
  String get menuIncome => 'Feste Einnahmen';

  @override
  String get menuFixedExpenses => 'Fixkosten';

  @override
  String get menuSoon => 'Bald';

  @override
  String menuSoonSemantics(String name) {
    return '$name, bald verfügbar';
  }

  @override
  String get movementsSearch => 'Suchen';

  @override
  String get movementsFilters => 'Filter';

  @override
  String get movementsClear => 'Zurücksetzen';

  @override
  String get movementsDates => 'Datum';

  @override
  String get movementsDatesAll => 'Alle';

  @override
  String get movementsThisMonth => 'Dieser Monat';

  @override
  String get movementsLastMonth => 'Letzter Monat';

  @override
  String get movementsRange => 'Zeitraum';

  @override
  String get movementsCategory => 'Kategorie';

  @override
  String get movementsAccount => 'Konto';

  @override
  String get movementsAllCategories => 'Alle';

  @override
  String get movementsShow => 'Buchungen anzeigen';

  @override
  String get movementsThisWeek => 'Diese Woche';

  @override
  String get movementsLastWeek => 'Letzte Woche';

  @override
  String get movementsThisHalf => 'Dieser Halbmonat';

  @override
  String get movementsLastHalf => 'Letzter Halbmonat';

  @override
  String get movementsThisPeriod => 'Dieser Zeitraum';

  @override
  String get movementsLastPeriod => 'Letzter Zeitraum';

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsNew => 'Neues Budget';

  @override
  String get budgetsNewTitle => 'Neues Budget';

  @override
  String get budgetsEditTitle => 'Budget bearbeiten';

  @override
  String get budgetsEmpty =>
      'Du hast noch keine Budgets. Lege für eine Kategorie ein Monatslimit fest und sieh, wie schnell du ausgibst.';

  @override
  String get budgetsNotFound => 'Wir haben dieses Budget nicht gefunden.';

  @override
  String get budgetsCategory => 'Kategorie';

  @override
  String get budgetsNoFreeCategory =>
      'Alle deine Ausgabenkategorien haben in dieser Währung schon ein Budget.';

  @override
  String get budgetsErrorCategory => 'Wähle eine Ausgabenkategorie';

  @override
  String get budgetsLimit => 'Monatslimit';

  @override
  String get budgetsRepeats => 'Wiederholt sich jeden Monat';

  @override
  String get budgetsAlerts => 'Hinweis bei 80 % und 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Es ändert dein Safe to Spend nicht. Was du nicht ausgibst, wird nicht in den nächsten Monat übertragen.';

  @override
  String get budgetsCreate => 'Budget erstellen';

  @override
  String get budgetsSave => 'Änderungen speichern';

  @override
  String get budgetsDelete => 'Budget löschen';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Budget für $category löschen?';
  }

  @override
  String get budgetsDeleteBody =>
      'Deine Ausgaben ändern sich nicht; du siehst nur das Limit und das Tempo nicht mehr.';

  @override
  String get budgetsErrorPlanLimit =>
      'Dein Tarif erlaubt keine weiteren Budgets';

  @override
  String get budgetsErrorExists =>
      'Diese Kategorie hat in dieser Währung schon ein Budget';

  @override
  String get budgetsPaceOnTrack => 'Im Plan';

  @override
  String get budgetsPaceABitFast => 'Etwas schnell';

  @override
  String get budgetsPaceTooFast => 'Zu schnell';

  @override
  String get budgetsOverspent => 'Überschritten';

  @override
  String get budgetsPaceTooEarly =>
      'Das Tempo erscheint ab dem vierten Tag des Monats.';

  @override
  String get budgetsProjection => 'Monatsende ≈';

  @override
  String get budgetsProjectionLead =>
      'In diesem Tempo würdest du den Monat abschließen mit';

  @override
  String get budgetsLeft => 'Dir bleiben';

  @override
  String get budgetsOverBy => 'Überschritten um';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Monat: Tag $day von $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Monat bei $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Jedes Budget startet zu Monatsbeginn wieder bei null.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % verbraucht; der Monat ist bei $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Deine Ausgaben und ihre Hochrechnung zum Monatsende neben dem idealen Tempo bis zum Limit';

  @override
  String get budgetsChartSpent => 'Deine Ausgaben';

  @override
  String get budgetsChartIdeal => 'Ideales Tempo';

  @override
  String get placeholderBudgetsTitle => 'Budgets';

  @override
  String goalsForecast(String name, String month) {
    return 'Im aktuellen Tempo erreichst du $name im $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Im Verzug: Im aktuellen Tempo erreichst du es im $month.';
  }

  @override
  String get goalsForecastNone =>
      'Zahle etwas ein, damit wir schätzen können, wann du es erreichst.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'pro Woche',
      'semi_monthly': 'pro Halbmonat',
      'other': 'pro Monat',
    });
    return 'Um dein Datum zu erreichen, zahle $amount $_temp0 ein.';
  }

  @override
  String get goalsForecastTooFar =>
      'In diesem Tempo liegt das Datum zu weit weg. Zahle mehr ein, um es zu schätzen.';

  @override
  String get goalsReached => 'Geschafft!';

  @override
  String get goalsEstimated => 'Geschätzt';

  @override
  String get goalsLeft => 'Es fehlen';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
      zero: 'Diesen Monat',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Umbuchen';

  @override
  String get transferFrom => 'Von';

  @override
  String get transferTo => 'Nach';

  @override
  String transferNoDestination(String currency) {
    return 'Du hast kein weiteres Konto in $currency';
  }

  @override
  String get transferNote =>
      'Nur zwischen Konten derselben Währung. Es ändert dein Safe to Spend nicht.';

  @override
  String get transferSave => 'Umbuchen';

  @override
  String get transferSaved => 'Umbuchung erfasst';

  @override
  String get transferErrorCurrency =>
      'Beide Konten müssen dieselbe Währung haben';

  @override
  String get transferErrorAccount =>
      'Eines der Konten gibt es nicht mehr. Wähle ein anderes.';

  @override
  String get recurringIncomeTitle => 'Feste Einnahmen';

  @override
  String get recurringExpenseTitle => 'Fixkosten';

  @override
  String get recurringNewIncome => 'Neue feste Einnahme';

  @override
  String get recurringNewExpense => 'Neue fixe Ausgabe';

  @override
  String get recurringEditTitle => 'Bearbeiten';

  @override
  String get recurringIncomeEmpty =>
      'Du hast noch keine festen Einnahmen. Füge dein Gehalt hinzu, damit Safe to Spend weiß, wann es kommt.';

  @override
  String get recurringExpenseEmpty =>
      'Du hast noch keine Fixkosten. Füge Miete, Nebenkosten oder Abos hinzu.';

  @override
  String get recurringWeekly => 'Jede Woche';

  @override
  String get recurringBiweekly => 'Alle zwei Wochen';

  @override
  String get recurringMonthly => 'Jeden Monat';

  @override
  String get recurringYearly => 'Jedes Jahr';

  @override
  String recurringNextDue(String date) {
    return 'Nächste: $date';
  }

  @override
  String get recurringMarkPaid => 'Als bezahlt markieren';

  @override
  String get recurringMarkReceived => 'Als erhalten markieren';

  @override
  String get recurringPayBody =>
      'Wird heute mit seinem Betrag auf dem Konto deiner Wahl erfasst und springt zur nächsten Fälligkeit.';

  @override
  String get recurringPayConfirm => 'Erfassen';

  @override
  String get recurringPaid => 'Erfasst';

  @override
  String get recurringSkip => 'Schon anderweitig bezahlt';

  @override
  String get recurringSkipIncome => 'Schon anderweitig erhalten';

  @override
  String get recurringSkipped => 'Zur nächsten Fälligkeit gesprungen';

  @override
  String get recurringDescription => 'Was ist es?';

  @override
  String get recurringIncomeHint => 'Gehalt';

  @override
  String get recurringExpenseHint => 'Miete';

  @override
  String get recurringAccount => 'Konto';

  @override
  String get recurringAmount => 'Betrag';

  @override
  String get recurringFrequency => 'Wiederholt sich';

  @override
  String get recurringStart => 'Erste Fälligkeit';

  @override
  String get recurringErrorDescription => 'Gib an, was es ist';

  @override
  String get recurringErrorCategory => 'Wähle eine Kategorie';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend zieht es ab, solange es im Zeitraum offen ist. Die Währung ist die des Kontos.';

  @override
  String get recurringCreate => 'Speichern';

  @override
  String get recurringDelete => 'Beenden';

  @override
  String recurringDeleteTitle(String name) {
    return '$name beenden?';
  }

  @override
  String get recurringDeleteBody =>
      'Es wird nicht mehr fällig. Die bereits erfassten Buchungen bleiben.';

  @override
  String get recurringErrorPlanLimit =>
      'Dein Tarif erlaubt keine weiteren wiederkehrenden Posten';

  @override
  String get recurringNotFound =>
      'Wir haben diesen wiederkehrenden Posten nicht gefunden.';

  @override
  String get moneySettingsTitle => 'Währung und Sparen';

  @override
  String get moneySettingsMain => 'Hauptwährung';

  @override
  String get moneySettingsMainHint =>
      'Sie wird auf der Map und in Berichten zuerst angezeigt. Du wählst sie aus Meine Währungen.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return '$code als Hauptwährung verwenden?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Deine Beträge ändern sich nicht: Nur die Währung, die du zuerst siehst, ändert sich.';

  @override
  String get moneySettingsChange => 'Ändern';

  @override
  String get moneySettingsMine => 'Meine Währungen';

  @override
  String get moneySettingsAdd => 'Währung hinzufügen';

  @override
  String moneySettingsRemove(String code) {
    return '$code entfernen';
  }

  @override
  String get moneySettingsLockedMain => 'Das ist deine Hauptwährung';

  @override
  String get moneySettingsLockedAccounts => 'Sie hat aktive Konten';

  @override
  String get moneySettingsSavings => 'Geplantes Sparen';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Was du in jedem Zeitraum zurücklegst, in $code. Safe to Spend zieht es ab; 0, wenn du nichts zurücklegst.';
  }

  @override
  String get moneySettingsSaved => 'Gespeichert';

  @override
  String get moneySettingsErrorInUse =>
      'Lässt sich nicht entfernen: Es ist die Hauptwährung oder sie hat aktive Konten';

  @override
  String get noticesSettingsTitle => 'Benachrichtigungen';

  @override
  String get noticeMoneyStory => 'Monatliche Money Story';

  @override
  String get noticeRecurring => 'Anstehende Zahlungen';

  @override
  String get noticeGoalMilestone => 'Meilensteine bei Zielen';

  @override
  String get noticeGoalAchieved => 'Ziel erreicht';

  @override
  String get noticeBudgetThreshold => 'Budget bei 80 %';

  @override
  String get noticeBudgetExceeded => 'Budget überschritten';

  @override
  String get noticeSecurity => 'Sicherheit deines Kontos';

  @override
  String get noticeAlwaysOn => 'Immer aktiv';

  @override
  String get noticeSaveError =>
      'Die Änderung konnte nicht gespeichert werden. Versuch es noch einmal.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesen',
      one: '1 ungelesen',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Alles gelesen';

  @override
  String get inboxMarkRead => 'Alle als gelesen markieren';

  @override
  String get inboxMarkError =>
      'Sie konnten nicht als gelesen markiert werden. Versuch es noch einmal.';

  @override
  String get inboxSettings => 'Benachrichtigungseinstellungen';

  @override
  String get inboxEmpty =>
      'Du hast noch keine Benachrichtigungen. Hier siehst du deine Ziele, Budgets und anstehenden Zahlungen.';

  @override
  String get inboxMore => 'Ältere Benachrichtigungen anzeigen';

  @override
  String get inboxUnreadLabel => 'Ungelesen';

  @override
  String get inboxToday => 'Heute';

  @override
  String get inboxYesterday => 'Gestern';

  @override
  String get voiceTitle => 'Spracheingabe';

  @override
  String get voiceDictate => 'Diktieren';

  @override
  String get voiceStop => 'Stoppen';

  @override
  String get voiceHint =>
      'Tippe auf das Mikrofon und sag deine Ausgabe oder Einnahme, zum Beispiel: „Mittagessen 35 mit der Visa“.';

  @override
  String get voiceListening =>
      'Hört zu… tippe zum Stoppen (bis zu 60 Sekunden).';

  @override
  String get voiceProcessing => 'Wir verstehen, was du gesagt hast…';

  @override
  String get voiceCancel => 'Abbrechen';

  @override
  String get voiceWriteLabel => 'Oder schreib es';

  @override
  String get voiceWriteHint => 'Taxi 20 bar';

  @override
  String get voiceSend => 'Senden';

  @override
  String get voicePrivacy =>
      'Das Audio wird nicht gespeichert · deine Kontostände gehen nie an die KI';

  @override
  String get voiceConfirmTitle => 'Prüfen und bestätigen';

  @override
  String get voiceCategory => 'Kategorie';

  @override
  String get voiceAccount => 'Konto';

  @override
  String get voiceDate => 'Datum';

  @override
  String get voiceToday => 'Heute';

  @override
  String get voiceMissing => 'Fehlt';

  @override
  String get voiceMissingAmount => 'Betrag fehlt';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Du hast kein Konto in $currency. Eins erstellen oder auf einem anderen Konto erfassen?';
  }

  @override
  String get voiceCreateAccount => 'Konto erstellen';

  @override
  String get voiceOtherAccount => 'Auf einem anderen Konto erfassen';

  @override
  String get voiceCorrect => 'Korrigieren';

  @override
  String get voiceConfirm => 'Bestätigen';

  @override
  String get voiceErrorMic =>
      'Erlaube zum Diktieren das Mikrofon in den Handy-Einstellungen.';

  @override
  String get voiceErrorFailed =>
      'Wir haben das Diktat nicht verstanden. Versuch es noch einmal oder schreib es.';

  @override
  String get voiceErrorPlanLimit =>
      'Du hast die Diktate deines Tarifs diesen Monat schon aufgebraucht.';

  @override
  String get voiceErrorAudio =>
      'Das Audio konnte nicht gesendet werden. Nimm es noch einmal auf, bis zu 60 Sekunden.';

  @override
  String get voiceErrorQueue =>
      'Die Spracheingabe ist gerade nicht verfügbar. Versuch es gleich noch einmal.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used von $limit Diktaten diesen Monat genutzt';
  }

  @override
  String voiceListHint(int count) {
    return 'Dein Satz enthielt $count Buchungen. Tippe auf eine, um sie zu korrigieren.';
  }

  @override
  String voiceConfirmAll(int count) {
    return '$count bestätigen';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Buchungen erfasst',
      one: 'Buchung erfasst',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Tarif';

  @override
  String get plansTitle => 'Tarife';

  @override
  String get plansClose => 'Schließen';

  @override
  String get plansBilling => 'Zahlweise';

  @override
  String get plansMonthly => 'Monatlich';

  @override
  String get plansYearly => 'Jährlich';

  @override
  String get plansFree => 'Gratis';

  @override
  String get plansPerMonth => 'pro Monat';

  @override
  String get plansPerYear => 'pro Jahr';

  @override
  String plansSaving(String pct) {
    return 'Du sparst $pct %';
  }

  @override
  String get plansUnlimited => 'Unbegrenzt';

  @override
  String get plansCash => 'Bargeld';

  @override
  String get plansIncluded => 'Inklusive';

  @override
  String get plansNotIncluded => 'Nicht enthalten';

  @override
  String get plansCurrent => 'Dein Tarif';

  @override
  String plansYourPlan(String name) {
    return 'Dein Tarif: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used von $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Du hast das Limit deines Tarifs erreicht bei: $features';
  }

  @override
  String get plansFeature => 'Was drin ist';

  @override
  String plansChoose(String name) {
    return '$name wählen';
  }

  @override
  String get plansSoon =>
      'Bald kannst du einen Tarif direkt in der App bezahlen. Im Moment nutzen alle den Gratis-Tarif.';

  @override
  String get plansKeepFree => 'Bei Gratis bleiben';

  @override
  String get plansStatusTrial => 'Im Test';

  @override
  String get plansStatusGrace => 'Prüf deine Zahlung';

  @override
  String get plansStatusOnHold =>
      'Zahlung ausstehend: Du hast die Limits des Gratis-Tarifs';

  @override
  String categoriesMore(int count) {
    return 'Mehr ($count)';
  }

  @override
  String get categoriesFewer => 'Weniger';

  @override
  String get statusNotFoundCode => 'Fehler 404';

  @override
  String get statusNotFoundTitle => 'Diesen Bildschirm gibt es nicht';

  @override
  String get statusNotFoundBody =>
      'Vielleicht ist der Link falsch oder der Bildschirm wurde verschoben.';

  @override
  String get statusNotFoundHome => 'Zur Map';

  @override
  String get planLimitTitle => 'Du hast das Limit deines Tarifs erreicht';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used von $limit. Wechsle den Tarif, um mehr zu bekommen.';
  }

  @override
  String get planLimitSeePlans => 'Tarife ansehen';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Dir bleiben diesen Monat $left von $limit';
  }

  @override
  String plansChanged(String name) {
    return 'Fertig: Du hast jetzt den Tarif $name';
  }

  @override
  String get plansNoCharge =>
      'Vorerst keine Kosten: Der Wechsel gilt sofort und du kannst jederzeit zurück.';

  @override
  String plansChooseFree(String name) {
    return 'Zurück zu $name';
  }

  @override
  String get plansChangeError =>
      'Wir konnten deinen Tarif nicht wechseln. Versuch es noch einmal.';

  @override
  String get plansDowngradeNote =>
      'Ein kleinerer Tarif löscht nichts: Was du hast, bleibt, aber du kannst nichts Neues anlegen, bis du wieder im Limit bist.';

  @override
  String get recurringCurrency => 'Währung';

  @override
  String get recurringPayWith => 'Mit welchem Konto zahlst du?';

  @override
  String get recurringPayPickAccount => 'Wähle, mit welchem Konto du zahlst';

  @override
  String get errorAccountInsufficient => 'Das Konto hat nicht genug Guthaben';

  @override
  String get goalsErrorNameTaken => 'Du hast schon ein Ziel mit diesem Namen';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesene Benachrichtigungen',
      one: '1 ungelesene Benachrichtigung',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Fällig am $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du hast heute $count Zahlungen',
      one: 'Du hast heute eine Zahlung',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint =>
      'Zahl sie jetzt und wähle das Konto: Bargeld oder Karte.';

  @override
  String get mapDuePay => 'Bezahlen';

  @override
  String get mapForecastVariable =>
      'Es zieht auch deine Alltagsausgaben ab, pro Monat:';

  @override
  String get voiceNotInPlanTitle =>
      'Die Spracheingabe gehört zu den kostenpflichtigen Tarifen';

  @override
  String get voiceNotInPlanBody =>
      'Mit Premium diktierst du deine Ausgaben und Einnahmen und MoneyMap erfasst sie für dich.';

  @override
  String get categoriesErrorEmoji =>
      'Der Kategoriename hat keine Emojis: Das Symbol kennzeichnet sie schon';

  @override
  String recurringOverdue(String date) {
    return 'Fällig seit $date';
  }

  @override
  String get recurringDueToday => 'Heute fällig';

  @override
  String recurringDueOn(String date) {
    return 'Fällig am $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Wird nach der vom $date bezahlt';
  }

  @override
  String get recurringErrorDuplicate =>
      'So einen hast du schon: gleicher Name, Betrag und Rhythmus';

  @override
  String get onboardingCardBalanceRequired =>
      'Gib den Kartensaldo ein, auch wenn er 0 ist';

  @override
  String mapThisMonth(String month) {
    return '$month · dieser Monat';
  }

  @override
  String get mapPastMonthNote =>
      'Was in diesem Monat reinkam, rausging und gespart wurde. Safe to Spend und Offen gelten nur für den aktuellen Monat.';

  @override
  String get mapPastMonthBalance => 'Stand am Monatsende';

  @override
  String mapPastMonthMovements(String month) {
    return 'Buchungen vom $month ansehen';
  }

  @override
  String get mapBackToNow => 'Zurück zu diesem Monat';

  @override
  String get receiptTitle => 'Beleg';

  @override
  String get receiptAttach => 'Foto vom Beleg anhängen';

  @override
  String get receiptCamera => 'Foto aufnehmen';

  @override
  String get receiptGallery => 'Aus der Galerie wählen';

  @override
  String get receiptReplace => 'Foto ändern';

  @override
  String get receiptRemove => 'Entfernen';

  @override
  String get receiptAttached => 'Beleg gespeichert';

  @override
  String get receiptRemoved => 'Beleg entfernt';

  @override
  String get receiptLoadError =>
      'Das Foto konnte nicht geladen werden. Tippe, um es noch einmal zu versuchen.';

  @override
  String get receiptErrorInvalid =>
      'Das Foto muss JPEG, PNG oder WebP sein, bis 5 MB';

  @override
  String get receiptSemantics =>
      'Foto vom Beleg. Tippe, um es groß anzuzeigen.';

  @override
  String get quickAddNeedBoth =>
      'Gib den Betrag ein und wähle eine Kategorie, um zu speichern';

  @override
  String get quickAddNeedAmount => 'Gib den Betrag ein, um zu speichern';

  @override
  String get quickAddNeedCategory => 'Wähle eine Kategorie, um zu speichern';

  @override
  String get receiptAttachOptional => 'Beleg anhängen';

  @override
  String get receiptOptional => 'Optional';

  @override
  String get receiptAttachedLabel => 'Beleg angehängt';

  @override
  String get receiptReminderTitle => 'Ohne Beleg speichern?';

  @override
  String get receiptReminderBody =>
      'Wir empfehlen, ein Foto vom Kassenbon oder der Rechnung hochzuladen: So hast du für jede Ausgabe einen Nachweis. Du kannst es jetzt oder später in der Ausgabe anhängen.';

  @override
  String get receiptReminderSkip => 'Ohne Beleg speichern';

  @override
  String get receiptReminderAttach => 'Beleg anhängen';

  @override
  String get receiptReminderDontShow => 'Nicht mehr anzeigen';

  @override
  String get agendaErrorNotFound =>
      'Das Ereignis wurde nicht gefunden oder wurde gelöscht.';

  @override
  String get agendaErrorValidation => 'Die Ereignisdaten sind ungültig.';

  @override
  String get agendaLoadError => 'Die Aktivität konnte nicht geladen werden.';

  @override
  String get agendaFormLoadError => 'Das Ereignis konnte nicht geladen werden.';

  @override
  String get agendaEventNotFound => 'Ereignis nicht gefunden';

  @override
  String get agendaDetailTitle => 'Aktivitätsdetails';

  @override
  String get agendaNewTitle => 'Neue Aktivität';

  @override
  String get agendaEditTitle => 'Aktivität bearbeiten';

  @override
  String get agendaSettingsTitle => 'Agenda-Einstellungen';

  @override
  String get agendaSync => 'Synchronisierung';

  @override
  String get agendaSettingsTooltip => 'Einstellungen';

  @override
  String get agendaFilters => 'Filter';

  @override
  String get agendaCreate => 'Aktivität erstellen';

  @override
  String get agendaSaveChanges => 'Änderungen speichern';

  @override
  String get agendaSaving => 'Wird gespeichert...';

  @override
  String get agendaDelete => 'Löschen';

  @override
  String get agendaEdit => 'Bearbeiten';

  @override
  String get agendaCancel => 'Abbrechen';

  @override
  String get agendaSeeAll => 'Alle anzeigen';

  @override
  String get agendaApplyFilters => 'Filter anwenden';

  @override
  String get agendaClearFilters => 'Löschen';

  @override
  String get agendaViewList => 'Liste';

  @override
  String get agendaViewCalendar => 'Kalender';

  @override
  String get agendaViewDay => 'Tag';

  @override
  String get agendaFilterAll => 'Alle';

  @override
  String get agendaFilterActivities => 'Aktivitäten';

  @override
  String get agendaFilterPayments => 'Zahlungen';

  @override
  String get agendaBackToCalendar => 'Zurück zum Kalender';

  @override
  String get agendaEmptyTitle => 'Keine geplanten Ereignisse';

  @override
  String get agendaEmptyBody =>
      'Tippe auf \"+\", um eine neue Aktivität oder Erinnerung zu erstellen.';

  @override
  String get agendaPaymentsSection => 'Geplante feste Zahlungen';

  @override
  String get agendaToday => 'Heute';

  @override
  String get agendaTomorrow => 'Morgen';

  @override
  String agendaNextDue(String date) {
    return 'Nächste Fälligkeit: $date';
  }

  @override
  String get agendaPayment => 'Zahlung';

  @override
  String get agendaUpcomingEvents => 'Kommende Ereignisse';

  @override
  String get agendaNoUpcomingEvents => 'Keine kommenden Ereignisse.';

  @override
  String get agendaFieldDate => 'Datum';

  @override
  String get agendaFieldSchedule => 'Zeit';

  @override
  String get agendaFieldRecurrence => 'Wiederholung';

  @override
  String get agendaFieldDescription => 'Beschreibung';

  @override
  String get agendaFieldFrom => 'Von';

  @override
  String get agendaFieldUntil => 'Bis';

  @override
  String get agendaTitleLabel => 'Titel *';

  @override
  String get agendaTitleHint => 'Z. B. Training, Meeting mit Klient';

  @override
  String get agendaTitleRequired => 'Der Titel ist erforderlich';

  @override
  String get agendaTitleMaxLength => 'Maximal 120 Zeichen';

  @override
  String get agendaDescriptionLabel => 'Beschreibung (optional)';

  @override
  String get agendaDescriptionHint => 'Notizen oder Details hinzufügen...';

  @override
  String get agendaActivityTypeLabel => 'Aktivitätstyp';

  @override
  String get agendaRepeatLabel => 'Wiederholen (optional)';

  @override
  String get agendaSchedulePayment => 'Zahlung planen';

  @override
  String get agendaRecurrenceNone => 'Wiederholt sich nicht';

  @override
  String get agendaRecurrenceWeekly => 'Jede Woche';

  @override
  String get agendaRecurrenceMonthly => 'Jeden Monat';

  @override
  String get agendaRecurrenceYearly => 'Jedes Jahr';

  @override
  String get agendaReminderNone => 'Keine Erinnerung';

  @override
  String get agendaReminderAtEvent => 'Zur Veranstaltungszeit';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes Minuten vorher';
  }

  @override
  String get agendaReminderHour => '1 Stunde vorher';

  @override
  String agendaReminderHours(int hours) {
    return '$hours Stunden vorher';
  }

  @override
  String get agendaReminderDay => '1 Tag vorher';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Lernen';

  @override
  String get agendaWork => 'Arbeit';

  @override
  String get agendaMeeting => 'Meeting';

  @override
  String get agendaAppointment => 'Termin';

  @override
  String get agendaPersonal => 'Persönlich';

  @override
  String get agendaOther => 'Sonstiges';

  @override
  String get agendaDeleteTitle => 'Diese Aktivität löschen?';

  @override
  String agendaDeleteBody(String title) {
    return 'Diese Aktion kann nicht rückgängig gemacht werden. Alle zukünftigen Vorkommen von \"$title\" werden gelöscht.';
  }

  @override
  String get agendaExternalCalendar => 'Externer Kalender';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Demnächst';

  @override
  String get agendaRemindersSection => 'Erinnerungen';

  @override
  String get agendaRemindersTitle => 'Aktivitätserinnerungen';

  @override
  String get agendaRemindersLead =>
      'Erhalte Benachrichtigungen, bevor deine Aktivitäten beginnen';

  @override
  String get agendaLeadTime => 'Vorlaufzeit';

  @override
  String get agendaDefaultView => 'Standardansicht';

  @override
  String get agendaViewListDay => 'Liste, nach Tag gruppiert';

  @override
  String get agendaViewCalendarMonth => 'Monatskalender';

  @override
  String get agendaSyncConnect => 'Verbinde deinen Kalender';

  @override
  String get agendaSyncBody =>
      'Synchronisiere deine Ereignisse mit externen Kalendern, um deine Aktivitäten und Finanzen an einem Ort zu sehen.';

  @override
  String get agendaSyncPhase2 => 'Integration in Entwicklung (Phase 2)';

  @override
  String get agendaActivity => 'Aktivität';

  @override
  String get agendaReminder => 'Erinnerung';

  @override
  String get agendaCalendars => 'Kalender';

  @override
  String get agendaMyCalendar => 'Mein Kalender';

  @override
  String get agendaErrorNetwork =>
      'Prüfe deine Verbindung und versuche es erneut';
}
