// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonComingSoon => 'Bientôt disponible';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Montant masqué';

  @override
  String get demoBanner => 'DÉMO';

  @override
  String get errorNetwork => 'Pas de connexion';

  @override
  String get errorUnknown => 'Un problème est survenu. Réessayez.';

  @override
  String get sessionExpired => 'Votre session a expiré. Reconnectez-vous';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerEmailTitle => 'Votre e-mail';

  @override
  String get registerEmailSubtitle =>
      'Nous vous enverrons un lien pour le confirmer';

  @override
  String get registerEmailInvalid =>
      'Vérifiez votre e-mail, il manque quelque chose';

  @override
  String get registerEmailTaken => 'Cet e-mail a déjà un compte';

  @override
  String get registerEmailTakenTitle => 'Vous avez déjà un compte';

  @override
  String get registerEmailTakenBody => 'Connectez-vous avec votre mot de passe';

  @override
  String get registerForgotPassword => 'Mot de passe oublié ?';

  @override
  String get registerSendLink => 'Envoyer le lien';

  @override
  String get verifyEmailTitle => 'Consultez vos e-mails';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'Le lien expire dans $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Touchez le lien que nous vous avons envoyé';

  @override
  String get verifyEmailContinue => 'C\'est confirmé · Continuer';

  @override
  String get verifyEmailResend => 'Renvoyer le lien';

  @override
  String verifyEmailResendIn(String time) {
    return 'Renvoyer dans $time';
  }

  @override
  String get verifyEmailResent => 'Lien renvoyé';

  @override
  String get verifyEmailChange => 'Changer d\'e-mail';

  @override
  String get verifyEmailNotSeenTitle => 'Pas encore confirmé';

  @override
  String get verifyEmailNotSeenBody => 'Ouvrez le lien depuis votre e-mail';

  @override
  String get verifyEmailExpiredTitle => 'Le lien a expiré';

  @override
  String get verifyEmailExpiredBody =>
      'Il est valable 5 minutes. Demandez-en un autre.';

  @override
  String get verifyEmailSendNew => 'Envoyer un nouveau lien';

  @override
  String get verifyEmailVerifiedTitle => 'E-mail confirmé';

  @override
  String get verifyEmailVerifiedBody =>
      'Vous pouvez maintenant créer votre compte';

  @override
  String get verifyEmailVerifiedContinue => 'Continuer';

  @override
  String get verifyEmailRestart => 'Confirmez à nouveau votre e-mail';

  @override
  String get detailsTitle => 'Vos informations';

  @override
  String get resetEmailTitle => 'Mot de passe oublié ?';

  @override
  String get resetEmailSubtitle =>
      'Saisissez votre e-mail et nous vous enverrons un code à 6 chiffres pour en créer un nouveau';

  @override
  String get resetBackToLogin => 'Retour à la connexion';

  @override
  String resetExpiresIn(int minutes) {
    return 'Si votre e-mail a un compte, nous vous enverrons un code à 6 chiffres. Il expire dans $minutes min';
  }

  @override
  String get resetSendCode => 'Envoyer le code';

  @override
  String get resetCodeLabel => 'Code à 6 chiffres';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'Le code ne correspond pas ou a expiré. Demandez-en un nouveau';

  @override
  String get resetVerifyCode => 'Vérifier le code';

  @override
  String get resetResendCode => 'Renvoyer le code';

  @override
  String get resetCodeResent => 'Code renvoyé';

  @override
  String get resetDemoCode => 'Mode démo : le code est 123456';

  @override
  String get resetNewTitle => 'Créez votre nouveau mot de passe';

  @override
  String get resetNewSubtitle =>
      'En l\'enregistrant, vous serez déconnecté de vos autres appareils';

  @override
  String get resetNewPasswordLabel => 'Nouveau mot de passe';

  @override
  String get resetSave => 'Enregistrer le mot de passe';

  @override
  String get resetDoneTitle => 'Mot de passe mis à jour';

  @override
  String get resetDoneBody =>
      'Vous pouvez maintenant vous connecter avec votre nouveau mot de passe';

  @override
  String get resetSignIn => 'Se connecter';

  @override
  String detailsEmailVerified(String email) {
    return '$email confirmé';
  }

  @override
  String get registerFirstNameLabel => 'Prénom';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Nom';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-mail';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Mot de passe';

  @override
  String get registerPasswordConfirmLabel => 'Confirmer le mot de passe';

  @override
  String get registerPasswordsMatch => 'Les mots de passe correspondent';

  @override
  String get registerPasswordsDontMatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get passwordShow => 'Afficher le mot de passe';

  @override
  String get passwordHide => 'Masquer le mot de passe';

  @override
  String get registerPasswordStrengthWeak => 'Mot de passe faible';

  @override
  String get registerPasswordStrengthFair => 'Mot de passe moyen';

  @override
  String get registerPasswordStrengthGood => 'Mot de passe sûr';

  @override
  String get registerPasswordStrengthStrong => 'Mot de passe très sûr';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level sur $total';
  }

  @override
  String get registerTermsPrefix => 'J\'accepte les ';

  @override
  String get registerTermsLink => 'Conditions';

  @override
  String get registerTermsMiddle => ' et la ';

  @override
  String get registerPrivacyLink => 'Politique de confidentialité';

  @override
  String get registerSubmit => 'Créer un compte';

  @override
  String get registerHaveAccount => 'Vous avez déjà un compte ? ';

  @override
  String get registerSignIn => 'Se connecter';

  @override
  String get registerErrorRequired => 'Ce champ est obligatoire';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Utilisez au moins $min caractères';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Les conditions ont changé. Mettez l\'application à jour pour les accepter';

  @override
  String get registerErrorVerificationExpired =>
      'Votre confirmation a expiré. Demandez un nouveau lien';

  @override
  String get registerErrorEmailNotVerified =>
      'Votre e-mail n\'apparaît pas encore comme confirmé';

  @override
  String get placeholderQuickAddTitle => 'Enregistrer';

  @override
  String get placeholderSettingsTitle => 'Paramètres';

  @override
  String get placeholderNoticesTitle => 'Notifications';

  @override
  String get placeholderAccountsTitle => 'Comptes';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Opérations';

  @override
  String get navGoals => 'Objectifs';

  @override
  String get navScenarios => 'Scénarios';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Enregistrer une opération';

  @override
  String get navMain => 'Accueil';

  @override
  String get mapProfile => 'Profil et paramètres';

  @override
  String get mapNotices => 'Notifications';

  @override
  String get mapShowAmounts => 'Afficher les montants';

  @override
  String get mapHideAmounts => 'Masquer les montants';

  @override
  String get mapCurrencies => 'Devise';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'total';

  @override
  String get mapIncome => 'Revenus';

  @override
  String get mapExpenses => 'Dépenses';

  @override
  String get mapPayables => 'À payer';

  @override
  String get mapOpenBreakdown => 'Voir d\'où vient le Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dans les clous · $days jours restants',
      one: 'Dans les clous · 1 jour restant',
      zero: 'Dans les clous · dernier jour',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours restants',
      one: '1 jour restant',
      zero: 'Dernier jour de la période',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Devise principale';

  @override
  String get mapEstimate => 'Estimation basée sur vos données';

  @override
  String get mapNegative =>
      'Vos engagements de la période dépassent votre solde disponible';

  @override
  String get mapError => 'Impossible de calculer votre Safe to Spend';

  @override
  String get mapRetry => 'Réessayer';

  @override
  String get mapEmptyTitle => 'Votre carte est vide';

  @override
  String get mapEmptyBody =>
      'Ajoutez vos revenus pour voir combien vous pouvez dépenser';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Retour';

  @override
  String get safeToSpendBalance => 'Solde actuel';

  @override
  String get safeToSpendRecurring => 'Paiements fixes';

  @override
  String get safeToSpendPlannedSavings => 'Épargne prévue';

  @override
  String get safeToSpendGoals => 'Versements aux objectifs';

  @override
  String get safeToSpendFree => 'Disponible';

  @override
  String get safeToSpendEditSavings => 'Modifier l\'épargne prévue';

  @override
  String get safeToSpendDefineSavings => 'Définir';

  @override
  String get safeToSpendChart =>
      'Solde actuel moins les paiements fixes à venir, l\'épargne prévue et les versements aux objectifs : ce qui reste disponible';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Période du $start au $end';
  }

  @override
  String get mapCash => 'Espèces';

  @override
  String get mapCard => 'Carte';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count autres',
      one: '+1 autre',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Voir tous les comptes';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Carte •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Complétez votre carte';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done sur $total';
  }

  @override
  String get mapSetupIncome => 'Ajoutez vos revenus';

  @override
  String get mapSetupFixedExpenses => 'Ajoutez vos dépenses fixes';

  @override
  String get mapSetupFirstExpense => 'Enregistrez votre première dépense';

  @override
  String get mapSetupDone => 'Fait';

  @override
  String get mapBudgetsTitle => 'Budgets';

  @override
  String get mapBudgetsEmpty =>
      'Fixez une limite mensuelle à une catégorie et suivez le rythme de vos dépenses.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category : $value % utilisé';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Besoins';

  @override
  String get mapFlowLifestyle => 'Style de vie';

  @override
  String get mapFlowGoals => 'Objectifs';

  @override
  String get mapFlowAvailable => 'Disponible';

  @override
  String get mapAllCurrencies => 'Toutes';

  @override
  String get mapAllNote => 'Chaque devise séparément, sans les additionner';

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
      'Ajoutez un compte pour voir combien vous pouvez dépenser';

  @override
  String get loginLogoLabel => 'Logo de MoneyMap';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Mot de passe';

  @override
  String get loginSubmit => 'Se connecter';

  @override
  String get loginOrContinueWith => 'ou continuer avec';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continuer avec Google';

  @override
  String get loginAppleSemantics => 'Continuer avec Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Impossible d\'ouvrir Google sur ce téléphone';

  @override
  String get loginErrorGoogle =>
      'Google n\'a pas confirmé votre compte. Réessayez';

  @override
  String get loginErrorAppleUnavailable =>
      'Impossible d\'ouvrir Apple sur ce téléphone';

  @override
  String get loginErrorApple =>
      'Apple n\'a pas confirmé votre compte. Réessayez';

  @override
  String get profileTitle => 'Complétez votre profil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Trop de temps s\'est écoulé. Reconnectez-vous avec $provider';
  }

  @override
  String get profileErrorEmailRequired =>
      'Saisissez votre e-mail pour créer le compte';

  @override
  String get loginNewHere => 'Nouveau ici ? ';

  @override
  String get loginCreateAccount => 'Créer un compte';

  @override
  String get loginErrorInvalidCredentials => 'E-mail ou mot de passe incorrect';

  @override
  String get loginErrorRateLimited =>
      'Trop de tentatives. Patientez un instant et réessayez';

  @override
  String onboardingStep(int step, int total) {
    return 'Étape $step sur $total';
  }

  @override
  String get onboardingLoadError => 'Impossible de charger vos données';

  @override
  String get onboardingRetry => 'Réessayer';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get onboardingErrorPlanLimit =>
      'Votre forfait ne permet pas une autre carte. Vous pourrez l\'ajouter plus tard depuis Forfaits';

  @override
  String get onboardingErrorCurrency =>
      'Cette devise n\'est pas disponible. Choisissez-en une autre';

  @override
  String get onboardingErrorCategory =>
      'Catégorie introuvable. Vous pourrez l\'ajouter plus tard';

  @override
  String get onboardingCountryTitle => 'Dans quel pays vivez-vous ?';

  @override
  String get onboardingCountrySubtitle =>
      'Selon votre pays, nous suggérons votre devise et vos banques';

  @override
  String get onboardingCountrySearch => 'Rechercher un pays';

  @override
  String get onboardingCountryEmpty => 'Pays introuvable';

  @override
  String get onboardingSuggestedCurrency => 'Devise suggérée';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count banques',
      one: '1 banque',
      zero: 'Aucune banque',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Choisissez votre devise principale';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Suggérée pour $country : $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Changer';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGGÉRÉE';

  @override
  String get onboardingCurrencyFreePlan =>
      'Avec le forfait Gratuit, vous utilisez 1 devise.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Voir les $count devises';
  }

  @override
  String get onboardingCurrencySeeLess => 'Voir moins';

  @override
  String get onboardingCurrencyNoConversion =>
      'Vous pouvez avoir des comptes dans d\'autres devises. MoneyMap ne les convertit pas entre elles';

  @override
  String get onboardingAccountsTitle => 'Où est votre argent ?';

  @override
  String get onboardingAccountsSubtitle =>
      'Vos espèces et les cartes que vous utilisez';

  @override
  String get onboardingCash => 'Espèces';

  @override
  String onboardingCashLabel(String currency) {
    return 'Solde en espèces en $currency';
  }

  @override
  String get onboardingCards => 'Vos cartes';

  @override
  String get onboardingCardsFreeChip => 'Gratuit · 1 carte';

  @override
  String get onboardingBankSearch => 'Rechercher une banque ou un portefeuille';

  @override
  String get onboardingBankCustom => 'Personnalisée';

  @override
  String get onboardingErrorAmount =>
      'Vérifiez le montant : il a plus de décimales que la devise n\'en utilise';

  @override
  String get onboardingErrorValidation =>
      'Vérifiez les informations et réessayez';

  @override
  String get onboardingErrorIncomplete =>
      'Il manque une étape : nous vous y emmenons';

  @override
  String get onboardingBankOthers => 'Autres';

  @override
  String get onboardingBankAllTitle => 'Banques et portefeuilles';

  @override
  String get onboardingCardSaved => 'Carte ajoutée';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Carte $bank se terminant par $last4, ajoutée';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Forfait Gratuit : 1 carte d\'un seul établissement. Pour plus, consultez les forfaits';

  @override
  String get onboardingCardBankName => 'Banque ou portefeuille';

  @override
  String get onboardingCardLast4 => '4 derniers chiffres';

  @override
  String get onboardingCardLast4Invalid => 'Ce sont 4 chiffres';

  @override
  String get onboardingCardLast4Required => 'Saisissez les 4 derniers chiffres';

  @override
  String get onboardingCardBalance => 'Solde actuel';

  @override
  String get onboardingCardTitle => 'Votre carte';

  @override
  String get onboardingCustomCardTitle => 'Carte personnalisée';

  @override
  String get onboardingCardEntity => 'Établissement';

  @override
  String get onboardingCardWriteManual => 'Saisir manuellement';

  @override
  String get onboardingCardFromCatalog => 'Choisir dans la liste';

  @override
  String get onboardingCardChange => 'Changer';

  @override
  String get onboardingCardDefaultBank => 'Ma banque';

  @override
  String get onboardingCardPreviewBalance => 'Solde';

  @override
  String get onboardingCardSave => 'Enregistrer la carte';

  @override
  String get onboardingCashOnly => 'Seulement des espèces pour l\'instant';

  @override
  String get onboardingPeriodTitle => 'À quelle fréquence planifiez-vous ?';

  @override
  String get onboardingPeriodSubtitle =>
      'C\'est ainsi que nous calculons ce qui vous reste à chaque période';

  @override
  String get onboardingPeriodWeekly => 'Hebdomadaire';

  @override
  String get onboardingPeriodWeeklyDetail => 'Chaque lundi';

  @override
  String get onboardingPeriodSemiMonthly => 'Bimensuelle';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Le 1er et le 15';

  @override
  String get onboardingPeriodMonthly => 'Mensuelle';

  @override
  String get onboardingPeriodMonthlyDetail => 'Le 1er de chaque mois';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Passer revenus et dépenses';

  @override
  String onboardingCardName(String bank) {
    return 'Carte $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Total disponible';

  @override
  String get onboardingIncomeTitle => 'Combien recevez-vous par mois ?';

  @override
  String get onboardingOptional =>
      'Facultatif. Vous pourrez l\'ajouter plus tard.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Revenu mensuel en $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Chaque mois';

  @override
  String get onboardingIncomeOther => 'Autre revenu';

  @override
  String get onboardingIncomeFallback => 'Revenu mensuel';

  @override
  String get onboardingExpensesTitle => 'Vos dépenses fixes du mois';

  @override
  String get onboardingExpensesSubtitle =>
      'Facultatif. Vous pourrez les ajouter plus tard.';

  @override
  String get onboardingExpenseAdd => 'Ajouter une dépense fixe';

  @override
  String get onboardingExpenseName => 'Nom de la dépense';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Montant de $name';
  }

  @override
  String get onboardingExpenseFallback => 'Dépense fixe';

  @override
  String get onboardingCommittedMonth => 'Engagé par mois';

  @override
  String get onboardingSeeMoneyMap => 'Voir mon MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Revenus';

  @override
  String get onboardingCommitted => 'Engagé';

  @override
  String get onboardingBalance => 'Solde';

  @override
  String get onboardingGoalsLater => 'Objectifs plus tard';

  @override
  String get onboardingBudgetsLater => 'Budgets plus tard';

  @override
  String get onboardingFirstExpense => 'Enregistrer ma première dépense';

  @override
  String get onboardingGoToMap => 'Aller à la Map';

  @override
  String get onboardingAmountInvalid => 'Vérifiez le montant';

  @override
  String get onboardingAmountTooLarge => 'Le montant est trop élevé';

  @override
  String get onboardingAmountZero => 'Saisissez un montant supérieur à 0';

  @override
  String get onboardingCardNameRequired =>
      'Saisissez le nom de la banque ou du portefeuille';

  @override
  String get onboardingExpenseNameRequired => 'Donnez un nom à la dépense';

  @override
  String get onboardingNameTooLong => 'C\'est trop long';

  @override
  String get nameNeedsText =>
      'Utilisez des lettres ou des chiffres dans le nom, pas seulement des symboles ou des émojis';

  @override
  String get onboardingClearSearch => 'Effacer la recherche';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get placeholderPlansTitle => 'Forfaits';

  @override
  String get accountsTitle => 'Comptes';

  @override
  String get accountsNew => 'Nouveau compte';

  @override
  String get accountsNewTitle => 'Nouveau compte';

  @override
  String get accountsEditTitle => 'Modifier le compte';

  @override
  String get accountsEmpty =>
      'Vous n\'avez pas encore de compte. Ajoutez vos espèces ou votre carte pour commencer.';

  @override
  String get accountsNotFound => 'Compte introuvable.';

  @override
  String get accountsDefault => 'Par défaut';

  @override
  String get accountsTypeLabel => 'Type de compte';

  @override
  String get accountsTypeCash => 'Espèces';

  @override
  String get accountsTypeCard => 'Carte';

  @override
  String get accountsName => 'Nom';

  @override
  String get accountsNameHintCash => 'Espèces';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Solde actuel';

  @override
  String get accountsCurrency => 'Devise';

  @override
  String get accountsCurrencyHint =>
      'La devise ne peut être corrigée que tant que le compte n\'a pas d\'opérations.';

  @override
  String get accountsCurrencySearch => 'Rechercher par code ou par nom';

  @override
  String get accountsCurrencyNoMatch => 'Aucune devise avec ce nom';

  @override
  String get accountsMyCurrencies => 'Mes devises';

  @override
  String get accountsOtherCurrencies => 'Autres devises';

  @override
  String get accountsMainCurrency => 'Devise principale';

  @override
  String get accountsLast4 => '4 derniers';

  @override
  String get accountsBank => 'Établissement financier';

  @override
  String get accountsBankHint => 'Choisissez votre banque';

  @override
  String get accountsSave => 'Enregistrer';

  @override
  String get accountsSeePlans => 'Voir les forfaits';

  @override
  String get accountsCreateAnother => 'Créer un autre compte';

  @override
  String get accountsErrorNameEmpty => 'Donnez un nom au compte';

  @override
  String get accountsErrorNameTooLong => 'C\'est trop long';

  @override
  String get accountsErrorLast4 => 'Saisissez les 4 derniers chiffres';

  @override
  String get accountsErrorBank => 'Choisissez l\'établissement financier';

  @override
  String get accountsErrorAmount => 'Vérifiez le montant';

  @override
  String get accountsErrorPlanLimit =>
      'Votre forfait ne permet pas plus de cartes';

  @override
  String get accountsErrorNameTaken => 'Vous avez déjà un compte avec ce nom';

  @override
  String get accountsErrorCurrencyLocked =>
      'Ce compte a déjà des opérations : sa devise ne change pas. Créez un autre compte dans cette devise.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Cette devise n\'est plus disponible';

  @override
  String get accountsErrorValidation => 'Vérifiez les informations du compte';

  @override
  String get quickAddTitle => 'Enregistrer';

  @override
  String get quickAddKind => 'Type d\'opération';

  @override
  String get quickAddExpense => 'Dépense';

  @override
  String get quickAddIncome => 'Revenu';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Montant : $amount';
  }

  @override
  String get quickAddCategory => 'Catégorie';

  @override
  String get quickAddMoreCategories => 'Plus';

  @override
  String get quickAddKeypad => 'Pavé numérique';

  @override
  String get quickAddComma => 'Virgule décimale';

  @override
  String get quickAddDelete => 'Effacer';

  @override
  String get quickAddToday => 'Aujourd\'hui';

  @override
  String get quickAddSave => 'Enregistrer';

  @override
  String get quickAddDescription => 'Description (facultatif)';

  @override
  String get quickAddDescriptionHint => 'Ex. : Déjeuner avec l\'équipe';

  @override
  String get descriptionTooLong =>
      'La description peut contenir jusqu\'à 200 caractères';

  @override
  String get quickAddSavedExpense => 'Dépense enregistrée';

  @override
  String get quickAddSavedIncome => 'Revenu enregistré';

  @override
  String get quickAddReceiptFailed =>
      'Dépense enregistrée, mais impossible d\'envoyer le justificatif. Joignez-le depuis la dépense.';

  @override
  String get quickAddNoAccounts =>
      'Pour enregistrer une opération, créez d\'abord un compte.';

  @override
  String get quickAddErrorNetwork =>
      'Pas de connexion. Vos données sont toujours là : touchez Enregistrer pour réessayer.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Ce montant n\'est pas dans la devise de ce compte';

  @override
  String get movementsEmpty =>
      'Vous n\'avez encore enregistré aucune opération. Touchez + pour la première.';

  @override
  String get movementsNoMatch => 'Aucune opération avec ce filtre.';

  @override
  String get movementsToday => 'Aujourd\'hui';

  @override
  String get movementsYesterday => 'Hier';

  @override
  String get movementsMore => 'Voir plus';

  @override
  String get movementsLoading => 'Chargement…';

  @override
  String get movementsAll => 'Tout';

  @override
  String get movementsExpenses => 'Dépenses';

  @override
  String get movementsIncomes => 'Revenus';

  @override
  String get movementsTransfers => 'Virements';

  @override
  String get movementsGoals => 'Objectifs';

  @override
  String movementsGoalContribution(String goal) {
    return 'Versement à $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Retrait de $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Aucun versement ni retrait d\'objectif avec ces filtres.';

  @override
  String get movementsAccountFilter => 'Filtrer par compte';

  @override
  String get movementsAllAccounts => 'Tous les comptes';

  @override
  String get movementsTransfer => 'Virement';

  @override
  String get movementsNoCategory => 'Sans catégorie';

  @override
  String get movementTitle => 'Opération';

  @override
  String get movementNotFound => 'Opération introuvable.';

  @override
  String get movementAccount => 'Compte';

  @override
  String get movementOtherCurrency =>
      'Pour utiliser une autre devise, supprimez cette opération et enregistrez-la dans un compte de cette devise.';

  @override
  String get movementDate => 'Date';

  @override
  String get movementDescription => 'Description';

  @override
  String get movementDescriptionText =>
      'La description doit contenir des lettres ou des chiffres, pas seulement des symboles ou des émojis';

  @override
  String get movementAmount => 'Montant';

  @override
  String get movementSave => 'Enregistrer les modifications';

  @override
  String get movementDelete => 'Supprimer l\'opération';

  @override
  String get movementDeleteTitle => 'Supprimer cette opération ?';

  @override
  String get movementDeleteBody => 'Le montant revient au solde de son compte.';

  @override
  String get movementDeleteCancel => 'Annuler';

  @override
  String get movementDeleteConfirm => 'Supprimer';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Revenus';

  @override
  String get moneyFlowNeeds => 'Besoins';

  @override
  String get moneyFlowLifestyle => 'Style de vie';

  @override
  String get moneyFlowGoals => 'Objectifs';

  @override
  String get moneyFlowAvailable => 'Disponible';

  @override
  String get moneyFlowNoAccounts =>
      'Créez un compte pour voir où va votre argent.';

  @override
  String get moneyFlowNoCategories =>
      'Aucune dépense dans ce groupe sur la période.';

  @override
  String get moneyFlowMonth => 'Mois';

  @override
  String get goalsNew => 'Nouvel objectif';

  @override
  String get goalsNewTitle => 'Nouvel objectif';

  @override
  String get goalsEditTitle => 'Modifier l\'objectif';

  @override
  String get goalsEmpty =>
      'Vous n\'avez pas encore d\'objectif. Créez le premier pour suivre votre épargne.';

  @override
  String get goalsNotFound => 'Objectif introuvable.';

  @override
  String get goalsAchieved => 'Atteint';

  @override
  String get goalsPaused => 'En pause';

  @override
  String goalsProgress(int percent) {
    return 'Progression de $percent pour cent';
  }

  @override
  String get goalsPriority => 'Priorité';

  @override
  String get goalsPriority1 => 'Très haute';

  @override
  String get goalsPriority2 => 'Haute';

  @override
  String get goalsPriority3 => 'Moyenne';

  @override
  String get goalsPriority4 => 'Basse';

  @override
  String get goalsPriority5 => 'Très basse';

  @override
  String get goalsName => 'Nom';

  @override
  String get goalsNameHint => 'Fonds d\'urgence';

  @override
  String get goalsTarget => 'Montant visé';

  @override
  String get goalsDate => 'Date visée';

  @override
  String get goalsNoDate => 'Sans date';

  @override
  String get goalsCreate => 'Créer l\'objectif';

  @override
  String get goalsSave => 'Enregistrer les modifications';

  @override
  String get goalsErrorName => 'Donnez un nom à l\'objectif';

  @override
  String get goalsErrorPlanLimit =>
      'Votre forfait ne permet pas plus d\'objectifs actifs';

  @override
  String get goalsOf => 'sur';

  @override
  String get goalsContribute => 'Verser';

  @override
  String goalsContributeTo(String name) {
    return 'Verser à $name';
  }

  @override
  String get goalsWithdraw => 'Retirer';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Retirer de $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Épargné dans l\'objectif';

  @override
  String get goalsWithdrawTo => 'Vers quel compte revient-il ?';

  @override
  String get goalsContributeFrom => 'De quel compte part-il ?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Vous n\'avez pas de compte en $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Vous ne pouvez pas retirer plus que ce que contient l\'objectif';

  @override
  String get goalsErrorAccountBalance => 'Le solde du compte est insuffisant';

  @override
  String get goalsContributeRemaining => 'Il manque';

  @override
  String get goalsContributeComplete => 'Compléter l\'objectif';

  @override
  String get goalsErrorExceedsRemaining =>
      'L\'objectif n\'a besoin que de ce qui manque : vous ne pouvez pas verser plus';

  @override
  String get goalsErrorClosed =>
      'Cet objectif est déjà atteint ou archivé : il ne reçoit plus de versements';

  @override
  String get goalsErrorCurrency =>
      'Le compte doit être dans la devise de l\'objectif';

  @override
  String get goalsDelete => 'Supprimer l\'objectif';

  @override
  String goalsDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get goalsDeleteBody =>
      'L\'objectif et ses versements seront supprimés.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Cet objectif contient $amount d\'épargne';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Choisissez vers quel compte revient l\'argent avant de le supprimer.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Retirer et supprimer';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Vous n\'avez pas de compte en $currency. Créez-en un pour récupérer l\'argent.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Cet objectif contient de l\'épargne. Retirez-la vers un compte avant de le supprimer.';

  @override
  String get loginBiometric => 'Visage ou empreinte';

  @override
  String get unlockOfferTitle =>
      'La prochaine fois, vous connecter avec votre visage ou votre empreinte ?';

  @override
  String get unlockOfferBody =>
      'Votre téléphone vérifie que c\'est bien vous. MoneyMap ne voit ni ne stocke jamais vos données biométriques.';

  @override
  String get unlockOfferEnableFace => 'Activer le visage';

  @override
  String get unlockOfferEnableFingerprint => 'Activer l\'empreinte';

  @override
  String get unlockOfferLater => 'Pas maintenant';

  @override
  String unlockHello(String name) {
    return 'Bonjour, $name';
  }

  @override
  String get unlockHelloAlone => 'Bonjour';

  @override
  String get unlockPrivacy =>
      'Vérifié par votre téléphone · nous ne stockons pas de biométrie';

  @override
  String get unlockReason => 'Ouvrez votre session MoneyMap';

  @override
  String get unlockUseFace => 'Utiliser le visage';

  @override
  String get unlockUseFingerprint => 'Utiliser l\'empreinte';

  @override
  String get unlockPassword => 'Mot de passe';

  @override
  String get settingsLogout => 'Se déconnecter';

  @override
  String get settingsLogoutTitle => 'Se déconnecter ?';

  @override
  String get settingsLogoutBody =>
      'Pour vous reconnecter sur ce téléphone, vous aurez besoin de votre mot de passe. Le déverrouillage par visage ou empreinte sera désactivé.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Combien ça coûte ?';

  @override
  String get affordCategory => 'Catégorie';

  @override
  String get affordNoCategory => 'Sans catégorie';

  @override
  String get affordAnalyze => 'Analyser';

  @override
  String get affordYesTitle => 'Vous pouvez vous le permettre';

  @override
  String affordYesLeft(String amount) {
    return 'Il vous resterait $amount après tout le reste';
  }

  @override
  String get affordNotYetTitle => 'Pas encore';

  @override
  String affordNotYetMissing(String amount) {
    return 'Il vous manque $amount';
  }

  @override
  String get affordAvailable => 'Disponible pour cet achat';

  @override
  String get affordBalance => 'Solde aujourd\'hui';

  @override
  String get affordPending => 'À payer';

  @override
  String get affordPlannedSavings => 'Épargne prévue';

  @override
  String get affordGoalContributions => 'Objectifs';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Revenus encore à venir';

  @override
  String get affordVariableLeft => 'Dépenses variables restantes';

  @override
  String get affordBreakdownNote =>
      'Nous ne déduisons que les dépenses variables des jours restants de la période.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retard de $count mois',
      one: 'Retard d\'1 mois',
      zero: 'Aucun retard',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Pas de rythme d\'épargne';

  @override
  String affordNotYetWhen(String month) {
    return 'Vous pourriez l\'acheter en $month';
  }

  @override
  String get affordCurveToday => 'Aujourd\'hui';

  @override
  String get affordCurveSavings => 'Votre épargne';

  @override
  String get affordCurvePrice => 'Prix';

  @override
  String get affordCurveNote =>
      'La courbe part du disponible, pas du solde : elle compte déjà le salaire encore à venir.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Votre épargne augmente de $surplus par mois et atteint $amount en $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Avec vos revenus et dépenses actuels, le compte n\'y est pas. Ajustez vos opérations récurrentes ou votre épargne pour voir une date.';

  @override
  String get affordGoalsInfo => 'Si vous le payiez avec vos objectifs :';

  @override
  String get affordLimitedHistory =>
      'Pas encore de mois complet d\'historique : les dépenses variables sont estimées à partir du mois en cours.';

  @override
  String get affordMonthly => 'Par mois';

  @override
  String affordPeriod(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get affordMonthlyIncome => 'Revenus';

  @override
  String get affordMonthlyExpenses => 'Dépenses';

  @override
  String get affordMonthlyGoals => 'Objectifs';

  @override
  String get affordMonthlySavings => 'Épargne';

  @override
  String get affordMonthlySurplus => 'Il vous reste';

  @override
  String get affordEstimate => 'C\'est une estimation, pas un conseil.';

  @override
  String get affordEmpty =>
      'Saisissez le prix et touchez Analyser pour voir si vous pouvez vous le permettre après vos revenus et dépenses. Rien n\'est enregistré.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Votre première Money Story arrivera à la clôture du mois.';

  @override
  String get storyFirstMonth =>
      'C\'est votre premier mois dans cette devise : il n\'y a pas encore de mois précédent à comparer.';

  @override
  String get storyRate => 'épargne';

  @override
  String storyRateLabel(String rate) {
    return 'Vous avez épargné $rate de ce qui est entré';
  }

  @override
  String get storyIncome => 'Vous avez gagné';

  @override
  String get storyExpense => 'Vous avez dépensé';

  @override
  String get storySavings => 'Vous avez épargné';

  @override
  String get storyDeficit => 'Vous avez trop dépensé';

  @override
  String get storyMapEntry => 'Votre mois dernier en bref';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Épargne';

  @override
  String get storySame => '= pareil';

  @override
  String storyTopBefore(String category) {
    return 'Plus grosse dépense le mois précédent · $category';
  }

  @override
  String get storyGoalsBefore => 'Versements aux objectifs le mois précédent';

  @override
  String storySummary(String month, String income, String expense) {
    return 'En $month, $income sont entrés et $expense sont sortis.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Vous avez épargné $savings : $rate % de ce qui est entré.';
  }

  @override
  String storyOverspent(String deficit) {
    return '$deficit de plus sont sortis qu\'entrés. Voici quelque chose qui mérite peut-être un coup d\'œil.';
  }

  @override
  String get storyBalanced => 'Il est sorti autant qu\'il est entré.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Votre plus grosse dépense : $category, $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Vous avez versé $amount à vos objectifs.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return '$difference de plus sont entrés qu\'en $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return '$difference de moins sont entrés qu\'en $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Il est entré autant qu\'en $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Vous avez épargné $difference de plus qu\'en $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Vous avez épargné $difference de moins qu\'en $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Vous avez épargné autant qu\'en $month.';
  }

  @override
  String get settingsPersonalization => 'Personnalisation';

  @override
  String get settingsCategories => 'Catégories';

  @override
  String get settingsBiometric => 'Visage ou empreinte';

  @override
  String get settingsPassword => 'Mot de passe';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsSaveFailed =>
      'Impossible d\'enregistrer la modification. Réessayez';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeSystem => 'Du téléphone';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsAccent => 'Couleur d\'accent';

  @override
  String get settingsPrivateMode => 'Ouvrir avec les montants masqués';

  @override
  String get settingsPrivateModeHint =>
      '« ••• » s\'affiche jusqu\'à ce que vous touchiez l\'œil';

  @override
  String get settingsWeekStart => 'La semaine commence le';

  @override
  String get settingsWeekMonday => 'Lundi';

  @override
  String get settingsWeekSunday => 'Dimanche';

  @override
  String get settingsWeekStartHint =>
      'Choisissez le jour où commence votre semaine. Il est utilisé dans les calendriers et les résumés hebdomadaires.';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageHint =>
      'S\'applique immédiatement. Avec « Système », c\'est la langue du téléphone.';

  @override
  String get settingsLanguageOnly =>
      'Pour l\'instant, MoneyMap n\'est disponible qu\'en espagnol.';

  @override
  String get settingsLanguageSystem => 'Système';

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
  String get profileFirstName => 'Prénom';

  @override
  String get profileLastName => 'Nom';

  @override
  String get profileDisplayName => 'Comment voulez-vous qu\'on vous appelle ?';

  @override
  String get profileEmail => 'E-mail';

  @override
  String get profileCountry => 'Pays';

  @override
  String get profileCity => 'Ville';

  @override
  String get profileOccupation => 'Profession';

  @override
  String get profileRequired => 'Ce champ est obligatoire';

  @override
  String get profileSave => 'Enregistrer';

  @override
  String get occupationStudent => 'Étudiant';

  @override
  String get occupationEmployee => 'Salarié';

  @override
  String get occupationSelfEmployed => 'Indépendant';

  @override
  String get occupationEntrepreneur => 'Entrepreneur';

  @override
  String get occupationUnemployed => 'Sans emploi';

  @override
  String get occupationRetired => 'Retraité';

  @override
  String get occupationOther => 'Autre';

  @override
  String get categoriesNew => 'Nouvelle catégorie';

  @override
  String get categoriesEdit => 'Modifier la catégorie';

  @override
  String get categoriesExpenses => 'Dépenses';

  @override
  String get categoriesIncomes => 'Revenus';

  @override
  String get categoriesExpense => 'Dépense';

  @override
  String get categoriesIncome => 'Revenu';

  @override
  String get categoriesName => 'Nom';

  @override
  String get categoriesIcon => 'Icône';

  @override
  String get categoriesColor => 'Couleur';

  @override
  String get categoriesDelete => 'Supprimer la catégorie';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get categoriesDeleteBody =>
      'Ses opérations ne sont pas perdues : elles passent en « Sans catégorie ».';

  @override
  String get categoriesErrorNameTaken =>
      'Vous avez déjà une catégorie avec ce nom';

  @override
  String get categoriesErrorTypeInUse =>
      'Elle a déjà des opérations : elle ne peut pas passer de dépense à revenu ni l\'inverse';

  @override
  String get categoriesErrorInUse =>
      'Une dépense ou un revenu fixe l\'utilise. Changez sa catégorie et réessayez';

  @override
  String get settingsDeleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountTitle => 'Supprimer le compte';

  @override
  String get deleteAccountLead =>
      'Votre compte et toutes vos données (comptes, opérations, objectifs et paramètres) seront supprimés dans 30 jours.';

  @override
  String get deleteAccountCancelHint =>
      'Si vous vous reconnectez avant cette date, la suppression est annulée.';

  @override
  String get deleteAccountSessions =>
      'Vous serez déconnecté de tous vos appareils.';

  @override
  String get deleteAccountPasswordLabel => 'Confirmez avec votre mot de passe';

  @override
  String get deleteAccountConfirm => 'Supprimer mon compte';

  @override
  String get deleteAccountOr => 'ou confirmez avec';

  @override
  String get deleteAccountGoogleSemantics => 'Confirmer avec Google';

  @override
  String get deleteAccountAppleSemantics => 'Confirmer avec Apple';

  @override
  String get deleteAccountWrongPassword => 'Le mot de passe ne correspond pas';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Votre compte sera supprimé le $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Si vous changez d\'avis, connectez-vous avant cette date et la suppression sera annulée.';

  @override
  String get deleteAccountDoneOk => 'Compris';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Horizon';

  @override
  String forecastDays(int days) {
    return '$days j';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days jours';
  }

  @override
  String get forecastToday => 'Aujourd\'hui';

  @override
  String forecastOnDate(String date) {
    return 'Le $date, vous aurez';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs aujourd\'hui';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Solde prévu : $today aujourd\'hui, $d30 dans 30 jours, $d60 dans 60 et $d90 dans 90';
  }

  @override
  String get forecastAssumptionsTitle => 'D\'OÙ ÇA VIENT';

  @override
  String get forecastEvery30 => 'TOUS LES 30 JOURS';

  @override
  String get forecastRowBalance => 'Vous avez aujourd\'hui';

  @override
  String get forecastRowBalanceSub => 'Solde de vos comptes';

  @override
  String get forecastRowIncome => 'Revenus fixes';

  @override
  String get forecastRowIncomeSub =>
      'Ceux qui tombent dans les 30 prochains jours';

  @override
  String get forecastRowExpenses => 'Paiements fixes';

  @override
  String get forecastRowExpensesSub =>
      'Ceux qui tombent dans les 30 prochains jours';

  @override
  String get forecastRowGoals => 'Objectifs';

  @override
  String get forecastRowGoalsSub => 'Ce que vous mettez de côté chaque mois';

  @override
  String get forecastRowVariable => 'Au quotidien';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Moyenne de vos $count derniers mois',
      one: 'Moyenne de votre dernier mois',
      zero: 'Le mois en cours, ramené à 30 jours',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Estimation d\'après vos moyennes · ce n\'est pas une recommandation';

  @override
  String forecastGoesNegative(String date) {
    return 'À ce rythme, votre solde passerait sous zéro vers le $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Votre historique est encore court : l\'estimation s\'affine avec plus d\'opérations.';

  @override
  String get forecastNoAccounts =>
      'Ajoutez un compte pour voir l\'évolution de votre solde.';

  @override
  String mapForecastTitle(String date) {
    return 'Dans 30 jours · $date';
  }

  @override
  String get mapForecastToday => 'Vous avez aujourd\'hui';

  @override
  String get mapForecastIncome => 'À recevoir';

  @override
  String get mapForecastExpenses => 'Paiements fixes';

  @override
  String get mapForecastOpen => 'Ouvrir Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Période';

  @override
  String get whatIfPeriodMonth => 'Mois';

  @override
  String get whatIfPeriodSemiMonthly => 'Quinzaine';

  @override
  String get whatIfPeriodWeekly => 'Semaine';

  @override
  String get whatIfCurrency => 'Devise';

  @override
  String get whatIfSource => 'D\'où vient l\'argent ?';

  @override
  String get whatIfAllAccounts => 'Tous les comptes';

  @override
  String get whatIfTotal => 'Total de la période';

  @override
  String whatIfRange(String start, String end) {
    return 'Du $start au $end';
  }

  @override
  String get whatIfGeneral => 'Où vous en êtes globalement';

  @override
  String whatIfToday(String amount) {
    return 'Aujourd\'hui $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs réel';
  }

  @override
  String get whatIfReset => 'Réinitialiser';

  @override
  String get whatIfExpensesTitle => 'Dépenses';

  @override
  String get whatIfIncomeTitle => 'Revenus';

  @override
  String get whatIfOtherExpenses => 'Autres dépenses';

  @override
  String get whatIfOtherIncome => 'Autres revenus';

  @override
  String get whatIfNoCategory => 'Sans catégorie';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous y arrivez dans $count mois',
      one: 'Vous y arrivez dans 1 mois',
      zero: 'Vous y êtes déjà',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Jamais';

  @override
  String get whatIfNothingSaved =>
      'Rien n\'est enregistré : c\'est une estimation, pas un conseil.';

  @override
  String whatIfAmountOf(String name) {
    return 'Montant de $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name : $amount';
  }

  @override
  String get whatIfKinds => 'Ce qui change';

  @override
  String get whatIfKindIncome => 'Revenu';

  @override
  String get whatIfKindExpense => 'Dépense fixe';

  @override
  String get whatIfKindGoal => 'Versement à un objectif';

  @override
  String get whatIfKindSavings => 'Épargne';

  @override
  String get whatIfIncomeUp => 'Augmente';

  @override
  String get whatIfIncomeDown => 'Diminue';

  @override
  String get whatIfExpenseAdd => 'Je l\'ajoute';

  @override
  String get whatIfExpenseRemove => 'Je l\'enlève';

  @override
  String get whatIfAmountMonthly => 'Combien par mois ?';

  @override
  String get whatIfAmountGoal => 'Nouveau versement par mois';

  @override
  String get whatIfAmountSavings => 'Nouvelle épargne de la période';

  @override
  String get whatIfGoalPick => 'Objectif';

  @override
  String get whatIfNoGoals =>
      'Vous n\'avez pas d\'objectif actif dans cette devise';

  @override
  String whatIfChangeNumber(int number) {
    return 'Changement $number';
  }

  @override
  String get whatIfSecond => 'Deuxième changement';

  @override
  String get whatIfRemove => 'Retirer ce changement';

  @override
  String get whatIfSimulate => 'Simuler';

  @override
  String get whatIfEmpty =>
      'Choisissez ce qui change et touchez Simuler pour voir votre Safe to Spend, votre solde et vos objectifs avant et après. Rien n\'est enregistré.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Le Safe to Spend passe de $before à $after';
  }

  @override
  String get whatIfBefore => 'Avant';

  @override
  String get whatIfAfter => 'Avec les changements';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Solde à 30, 60 et 90 jours. Avant : $before. Avec les changements : $after';
  }

  @override
  String get whatIfGoalsTitle => 'Vos objectifs';

  @override
  String whatIfGoalSame(String month) {
    return '$month · inchangé';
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
      other: 'Retard de $count mois',
      one: 'Retard d\'1 mois',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois d\'avance',
      one: '1 mois d\'avance',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Avec ces changements, votre solde passerait sous zéro vers le $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Hypothèses : période du $start au $end et une épargne de $before par mois ($after avec les changements). C\'est une estimation, pas un conseil.';
  }

  @override
  String get whatIfErrorGoal =>
      'Cet objectif n\'est plus disponible : choisissez-en un autre';

  @override
  String get menuTitle => 'Tous les écrans';

  @override
  String get menuOpen => 'Tous les écrans';

  @override
  String get menuSectionToday => 'Votre argent aujourd\'hui';

  @override
  String get menuSectionMoney => 'Comptes et opérations';

  @override
  String get menuSectionPlans => 'Objectifs et scénarios';

  @override
  String get menuSectionAccount => 'Votre compte';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nouveau compte';

  @override
  String get menuIncome => 'Revenus fixes';

  @override
  String get menuFixedExpenses => 'Dépenses fixes';

  @override
  String get menuSoon => 'Bientôt';

  @override
  String menuSoonSemantics(String name) {
    return '$name, bientôt disponible';
  }

  @override
  String get movementsSearch => 'Rechercher';

  @override
  String get movementsFilters => 'Filtres';

  @override
  String get movementsClear => 'Effacer';

  @override
  String get movementsDates => 'Date';

  @override
  String get movementsDatesAll => 'Tout';

  @override
  String get movementsThisMonth => 'Ce mois-ci';

  @override
  String get movementsLastMonth => 'Le mois dernier';

  @override
  String get movementsRange => 'Plage';

  @override
  String get movementsCategory => 'Catégorie';

  @override
  String get movementsAccount => 'Compte';

  @override
  String get movementsAllCategories => 'Toutes';

  @override
  String get movementsShow => 'Voir les opérations';

  @override
  String get movementsThisWeek => 'Cette semaine';

  @override
  String get movementsLastWeek => 'La semaine dernière';

  @override
  String get movementsThisHalf => 'Cette quinzaine';

  @override
  String get movementsLastHalf => 'La quinzaine dernière';

  @override
  String get movementsThisPeriod => 'Cette période';

  @override
  String get movementsLastPeriod => 'Période précédente';

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsNew => 'Nouveau budget';

  @override
  String get budgetsNewTitle => 'Nouveau budget';

  @override
  String get budgetsEditTitle => 'Modifier le budget';

  @override
  String get budgetsEmpty =>
      'Vous n\'avez pas encore de budget. Fixez une limite mensuelle à une catégorie et suivez le rythme de vos dépenses.';

  @override
  String get budgetsNotFound => 'Budget introuvable.';

  @override
  String get budgetsCategory => 'Catégorie';

  @override
  String get budgetsNoFreeCategory =>
      'Toutes vos catégories de dépenses ont déjà un budget dans cette devise.';

  @override
  String get budgetsErrorCategory => 'Choisissez une catégorie de dépenses';

  @override
  String get budgetsLimit => 'Limite mensuelle';

  @override
  String get budgetsRepeats => 'Se répète chaque mois';

  @override
  String get budgetsAlerts => 'Alerte à 80 % et à 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Cela ne change pas votre Safe to Spend. Ce que vous ne dépensez pas n\'est pas reporté au mois suivant.';

  @override
  String get budgetsCreate => 'Créer le budget';

  @override
  String get budgetsSave => 'Enregistrer les modifications';

  @override
  String get budgetsDelete => 'Supprimer le budget';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Supprimer le budget $category ?';
  }

  @override
  String get budgetsDeleteBody =>
      'Vos dépenses ne changent pas ; vous ne voyez simplement plus la limite ni son rythme.';

  @override
  String get budgetsErrorPlanLimit =>
      'Votre forfait ne permet pas plus de budgets';

  @override
  String get budgetsErrorExists =>
      'Cette catégorie a déjà un budget dans cette devise';

  @override
  String get budgetsPaceOnTrack => 'Dans le rythme';

  @override
  String get budgetsPaceABitFast => 'Un peu rapide';

  @override
  String get budgetsPaceTooFast => 'Trop rapide';

  @override
  String get budgetsOverspent => 'Limite dépassée';

  @override
  String get budgetsPaceTooEarly =>
      'Le rythme s\'affiche à partir du quatrième jour du mois.';

  @override
  String get budgetsProjection => 'Fin du mois ≈';

  @override
  String get budgetsProjectionLead => 'À ce rythme, vous finiriez le mois à';

  @override
  String get budgetsLeft => 'Il vous reste';

  @override
  String get budgetsOverBy => 'Dépassement de';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Mois : jour $day sur $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Mois à $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Chaque budget repart de zéro au début du mois.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % utilisé ; le mois est à $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Vos dépenses et leur projection à la fin du mois, à côté du rythme idéal jusqu\'à la limite';

  @override
  String get budgetsChartSpent => 'Vos dépenses';

  @override
  String get budgetsChartIdeal => 'Rythme idéal';

  @override
  String get placeholderBudgetsTitle => 'Budgets';

  @override
  String goalsForecast(String name, String month) {
    return 'Au rythme actuel, vous atteindrez $name en $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'En retard : au rythme actuel, vous l\'atteindrez en $month.';
  }

  @override
  String get goalsForecastNone =>
      'Faites un versement pour estimer quand vous l\'atteindrez.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'par semaine',
      'semi_monthly': 'par quinzaine',
      'other': 'par mois',
    });
    return 'Pour atteindre votre date, versez $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'À ce rythme, la date est trop lointaine. Versez davantage pour l\'estimer.';

  @override
  String get goalsReached => 'Objectif atteint !';

  @override
  String get goalsEstimated => 'Estimée';

  @override
  String get goalsLeft => 'Il manque';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mois',
      one: '1 mois',
      zero: 'Ce mois-ci',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Virement';

  @override
  String get transferFrom => 'De';

  @override
  String get transferTo => 'Vers';

  @override
  String transferNoDestination(String currency) {
    return 'Vous n\'avez pas d\'autre compte en $currency';
  }

  @override
  String get transferNote =>
      'Uniquement entre comptes de la même devise. Cela ne change pas votre Safe to Spend.';

  @override
  String get transferSave => 'Virer';

  @override
  String get transferSaved => 'Virement enregistré';

  @override
  String get transferErrorCurrency =>
      'Les deux comptes doivent être dans la même devise';

  @override
  String get transferErrorAccount =>
      'L\'un des comptes n\'existe plus. Choisissez-en un autre.';

  @override
  String get recurringIncomeTitle => 'Revenus fixes';

  @override
  String get recurringExpenseTitle => 'Dépenses fixes';

  @override
  String get recurringNewIncome => 'Nouveau revenu fixe';

  @override
  String get recurringNewExpense => 'Nouvelle dépense fixe';

  @override
  String get recurringEditTitle => 'Modifier';

  @override
  String get recurringIncomeEmpty =>
      'Vous n\'avez pas encore de revenu fixe. Ajoutez votre salaire pour que Safe to Spend sache quand il arrive.';

  @override
  String get recurringExpenseEmpty =>
      'Vous n\'avez pas encore de dépense fixe. Ajoutez le loyer, les factures ou les abonnements.';

  @override
  String get recurringWeekly => 'Chaque semaine';

  @override
  String get recurringBiweekly => 'Toutes les deux semaines';

  @override
  String get recurringMonthly => 'Chaque mois';

  @override
  String get recurringYearly => 'Chaque année';

  @override
  String recurringNextDue(String date) {
    return 'Prochain : $date';
  }

  @override
  String get recurringMarkPaid => 'Marquer comme payé';

  @override
  String get recurringMarkReceived => 'Marquer comme reçu';

  @override
  String get recurringPayBody =>
      'Il est enregistré aujourd\'hui, avec son montant, sur le compte que vous choisissez, puis passe à l\'échéance suivante.';

  @override
  String get recurringPayConfirm => 'Enregistrer';

  @override
  String get recurringPaid => 'Enregistré';

  @override
  String get recurringSkip => 'Je l\'ai déjà payé ailleurs';

  @override
  String get recurringSkipIncome => 'Je l\'ai déjà reçu ailleurs';

  @override
  String get recurringSkipped => 'Passé à l\'échéance suivante';

  @override
  String get recurringDescription => 'Qu\'est-ce que c\'est ?';

  @override
  String get recurringIncomeHint => 'Salaire';

  @override
  String get recurringExpenseHint => 'Loyer';

  @override
  String get recurringAccount => 'Compte';

  @override
  String get recurringAmount => 'Montant';

  @override
  String get recurringFrequency => 'Se répète';

  @override
  String get recurringStart => 'Première échéance';

  @override
  String get recurringErrorDescription => 'Indiquez ce que c\'est';

  @override
  String get recurringErrorCategory => 'Choisissez une catégorie';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend le déduit tant qu\'il est en attente sur la période. La devise est celle du compte.';

  @override
  String get recurringCreate => 'Enregistrer';

  @override
  String get recurringDelete => 'Désactiver';

  @override
  String recurringDeleteTitle(String name) {
    return 'Désactiver $name ?';
  }

  @override
  String get recurringDeleteBody =>
      'Il n\'arrive plus à échéance. Les opérations déjà enregistrées restent.';

  @override
  String get recurringErrorPlanLimit =>
      'Votre forfait ne permet pas plus d\'opérations récurrentes';

  @override
  String get recurringNotFound => 'Opération récurrente introuvable.';

  @override
  String get moneySettingsTitle => 'Devise et épargne';

  @override
  String get moneySettingsMain => 'Devise principale';

  @override
  String get moneySettingsMainHint =>
      'C\'est celle que la Map et les rapports affichent en premier. Elle se choisit parmi Mes devises.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Utiliser $code comme devise principale ?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Vos montants ne changent pas : seule change la devise que vous voyez en premier.';

  @override
  String get moneySettingsChange => 'Changer';

  @override
  String get moneySettingsMine => 'Mes devises';

  @override
  String get moneySettingsAdd => 'Ajouter une devise';

  @override
  String moneySettingsRemove(String code) {
    return 'Retirer $code';
  }

  @override
  String get moneySettingsLockedMain => 'C\'est votre devise principale';

  @override
  String get moneySettingsLockedAccounts => 'Elle a des comptes actifs';

  @override
  String get moneySettingsSavings => 'Épargne prévue';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Ce que vous mettez de côté à chaque période, en $code. Safe to Spend le déduit ; 0 si vous ne mettez rien de côté.';
  }

  @override
  String get moneySettingsSaved => 'Enregistré';

  @override
  String get moneySettingsErrorInUse =>
      'Impossible de la retirer : c\'est la principale ou elle a des comptes actifs';

  @override
  String get noticesSettingsTitle => 'Notifications';

  @override
  String get noticeMoneyStory => 'Money Story mensuelle';

  @override
  String get noticeRecurring => 'Paiements à venir';

  @override
  String get noticeGoalMilestone => 'Étapes des objectifs';

  @override
  String get noticeGoalAchieved => 'Objectif atteint';

  @override
  String get noticeBudgetThreshold => 'Budget à 80 %';

  @override
  String get noticeBudgetExceeded => 'Budget dépassé';

  @override
  String get noticeSecurity => 'Sécurité de votre compte';

  @override
  String get noticeAlwaysOn => 'Toujours activé';

  @override
  String get noticeSaveError =>
      'Impossible d\'enregistrer la modification. Réessayez.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non lues',
      one: '1 non lue',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Tout est lu';

  @override
  String get inboxMarkRead => 'Tout marquer comme lu';

  @override
  String get inboxMarkError =>
      'Impossible de les marquer comme lues. Réessayez.';

  @override
  String get inboxSettings => 'Paramètres des notifications';

  @override
  String get inboxEmpty =>
      'Vous n\'avez pas encore de notification. Vous verrez ici vos objectifs, vos budgets et les paiements à venir.';

  @override
  String get inboxMore => 'Voir les notifications précédentes';

  @override
  String get inboxUnreadLabel => 'Non lues';

  @override
  String get inboxToday => 'Aujourd\'hui';

  @override
  String get inboxYesterday => 'Hier';

  @override
  String get voiceTitle => 'Saisie vocale';

  @override
  String get voiceDictate => 'Dicter';

  @override
  String get voiceStop => 'Arrêter';

  @override
  String get voiceHint =>
      'Touchez le micro et dites votre dépense ou votre revenu, par exemple : « Déjeuner 35 avec la Visa ».';

  @override
  String get voiceListening =>
      'À l\'écoute… touchez pour arrêter (jusqu\'à 60 secondes).';

  @override
  String get voiceProcessing => 'Nous analysons ce que vous avez dit…';

  @override
  String get voiceCancel => 'Annuler';

  @override
  String get voiceWriteLabel => 'Ou écrivez-le';

  @override
  String get voiceWriteHint => 'Taxi 20 en espèces';

  @override
  String get voiceSend => 'Envoyer';

  @override
  String get voicePrivacy =>
      'L\'audio n\'est pas conservé · vos soldes ne sont jamais envoyés à l\'IA';

  @override
  String get voiceConfirmTitle => 'Vérifiez et confirmez';

  @override
  String get voiceCategory => 'Catégorie';

  @override
  String get voiceAccount => 'Compte';

  @override
  String get voiceDate => 'Date';

  @override
  String get voiceToday => 'Aujourd\'hui';

  @override
  String get voiceMissing => 'Manquant';

  @override
  String get voiceMissingAmount => 'Montant manquant';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Vous n\'avez pas de compte en $currency. En créer un ou l\'enregistrer sur un autre compte ?';
  }

  @override
  String get voiceCreateAccount => 'Créer un compte';

  @override
  String get voiceOtherAccount => 'L\'enregistrer sur un autre compte';

  @override
  String get voiceCorrect => 'Corriger';

  @override
  String get voiceConfirm => 'Confirmer';

  @override
  String get voiceErrorMic =>
      'Pour dicter, autorisez le micro dans les réglages du téléphone.';

  @override
  String get voiceErrorFailed =>
      'Nous n\'avons pas compris. Réessayez ou écrivez-le.';

  @override
  String get voiceErrorPlanLimit =>
      'Vous avez déjà utilisé les dictées de votre forfait ce mois-ci.';

  @override
  String get voiceErrorAudio =>
      'Impossible d\'envoyer l\'audio. Enregistrez à nouveau, jusqu\'à 60 secondes.';

  @override
  String get voiceErrorQueue =>
      'La saisie vocale n\'est pas disponible pour le moment. Réessayez dans un instant.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used dictées sur $limit utilisées ce mois-ci';
  }

  @override
  String voiceListHint(int count) {
    return 'Votre phrase contenait $count opérations. Touchez-en une pour la corriger.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Confirmer $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count opérations enregistrées',
      one: 'Opération enregistrée',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Forfait';

  @override
  String get plansTitle => 'Forfaits';

  @override
  String get plansClose => 'Fermer';

  @override
  String get plansBilling => 'Facturation';

  @override
  String get plansMonthly => 'Mensuel';

  @override
  String get plansYearly => 'Annuel';

  @override
  String get plansFree => 'Gratuit';

  @override
  String get plansPerMonth => 'par mois';

  @override
  String get plansPerYear => 'par an';

  @override
  String plansSaving(String pct) {
    return 'Économisez $pct %';
  }

  @override
  String get plansUnlimited => 'Illimité';

  @override
  String get plansCash => 'Espèces';

  @override
  String get plansIncluded => 'Inclus';

  @override
  String get plansNotIncluded => 'Non inclus';

  @override
  String get plansCurrent => 'Votre forfait';

  @override
  String plansYourPlan(String name) {
    return 'Votre forfait : $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used sur $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Vous avez atteint la limite de votre forfait pour : $features';
  }

  @override
  String get plansFeature => 'Ce qui est inclus';

  @override
  String plansChoose(String name) {
    return 'Choisir $name';
  }

  @override
  String get plansSoon =>
      'Bientôt, vous pourrez payer un forfait depuis l\'application. Pour l\'instant, tout le monde utilise le forfait Gratuit.';

  @override
  String get plansKeepFree => 'Rester sur Gratuit';

  @override
  String get plansStatusTrial => 'Essai en cours';

  @override
  String get plansStatusGrace => 'Vérifiez votre paiement';

  @override
  String get plansStatusOnHold =>
      'Paiement en attente : vous avez les limites du forfait Gratuit';

  @override
  String categoriesMore(int count) {
    return 'Plus ($count)';
  }

  @override
  String get categoriesFewer => 'Moins';

  @override
  String get statusNotFoundCode => 'Erreur 404';

  @override
  String get statusNotFoundTitle => 'Cet écran n\'existe pas';

  @override
  String get statusNotFoundBody =>
      'Le lien est peut-être erroné ou l\'écran a été déplacé.';

  @override
  String get statusNotFoundHome => 'Aller à la Map';

  @override
  String get planLimitTitle => 'Vous avez atteint la limite de votre forfait';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature : $used sur $limit. Changez de forfait pour en avoir plus.';
  }

  @override
  String get planLimitSeePlans => 'Voir les forfaits';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Il vous reste $left sur $limit ce mois-ci';
  }

  @override
  String plansChanged(String name) {
    return 'C\'est fait : vous avez maintenant le forfait $name';
  }

  @override
  String get plansNoCharge =>
      'Aucun paiement pour l\'instant : le changement est immédiat et vous pouvez revenir quand vous voulez.';

  @override
  String plansChooseFree(String name) {
    return 'Revenir à $name';
  }

  @override
  String get plansChangeError =>
      'Impossible de changer votre forfait. Réessayez.';

  @override
  String get plansDowngradeNote =>
      'Passer à un forfait inférieur ne supprime rien : ce que vous avez reste, mais vous ne pourrez plus rien créer tant que vous dépassez la limite.';

  @override
  String get recurringCurrency => 'Devise';

  @override
  String get recurringPayWith => 'Avec quel compte payez-vous ?';

  @override
  String get recurringPayPickAccount =>
      'Choisissez le compte avec lequel vous payez';

  @override
  String get errorAccountInsufficient => 'Le solde du compte est insuffisant';

  @override
  String get goalsErrorNameTaken => 'Vous avez déjà un objectif avec ce nom';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications non lues',
      one: '1 notification non lue',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Échéance le $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez $count paiements aujourd\'hui',
      one: 'Vous avez un paiement aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint =>
      'Payez-le maintenant et choisissez le compte : espèces ou carte.';

  @override
  String get mapDuePay => 'Payer';

  @override
  String get mapForecastVariable =>
      'Il déduit aussi vos dépenses du quotidien, par mois :';

  @override
  String get voiceNotInPlanTitle =>
      'La saisie vocale fait partie des forfaits payants';

  @override
  String get voiceNotInPlanBody =>
      'Avec Premium, vous dictez vos dépenses et vos revenus et MoneyMap les enregistre pour vous.';

  @override
  String get categoriesErrorEmoji =>
      'Le nom de la catégorie ne contient pas d\'émoji : l\'icône l\'identifie déjà';

  @override
  String recurringOverdue(String date) {
    return 'Échu le $date';
  }

  @override
  String get recurringDueToday => 'Échéance aujourd\'hui';

  @override
  String recurringDueOn(String date) {
    return 'Échéance le $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Se paie après celle du $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Vous en avez déjà un identique : même nom, montant et fréquence';

  @override
  String get onboardingCardBalanceRequired =>
      'Saisissez le solde de la carte, même s\'il est de 0';

  @override
  String mapThisMonth(String month) {
    return '$month · ce mois-ci';
  }

  @override
  String get mapPastMonthNote =>
      'Ce qui est entré, sorti et ce que vous avez épargné ce mois-là. Safe to Spend et À payer ne concernent que le mois en cours.';

  @override
  String get mapPastMonthBalance => 'Solde à la clôture';

  @override
  String mapPastMonthMovements(String month) {
    return 'Voir les opérations de $month';
  }

  @override
  String get mapBackToNow => 'Revenir à ce mois-ci';

  @override
  String get receiptTitle => 'Justificatif';

  @override
  String get receiptAttach => 'Joindre une photo du justificatif';

  @override
  String get receiptCamera => 'Prendre une photo';

  @override
  String get receiptGallery => 'Choisir dans la galerie';

  @override
  String get receiptReplace => 'Changer la photo';

  @override
  String get receiptRemove => 'Retirer';

  @override
  String get receiptAttached => 'Justificatif enregistré';

  @override
  String get receiptRemoved => 'Justificatif retiré';

  @override
  String get receiptLoadError =>
      'Impossible de charger la photo. Touchez pour réessayer.';

  @override
  String get receiptErrorInvalid =>
      'La photo doit être au format JPEG, PNG ou WebP, jusqu\'à 5 Mo';

  @override
  String get receiptSemantics =>
      'Photo du justificatif. Touchez pour l\'afficher en grand.';

  @override
  String get quickAddNeedBoth =>
      'Saisissez le montant et choisissez une catégorie pour enregistrer';

  @override
  String get quickAddNeedAmount => 'Saisissez le montant pour enregistrer';

  @override
  String get quickAddNeedCategory =>
      'Choisissez une catégorie pour enregistrer';

  @override
  String get receiptAttachOptional => 'Joindre un justificatif';

  @override
  String get receiptOptional => 'Facultatif';

  @override
  String get receiptAttachedLabel => 'Justificatif joint';

  @override
  String get receiptReminderTitle => 'Enregistrer sans justificatif ?';

  @override
  String get receiptReminderBody =>
      'Nous vous conseillons d\'envoyer la photo du ticket ou de la facture : vous gardez ainsi une preuve de chaque dépense. Vous pouvez la joindre maintenant ou plus tard, depuis la dépense.';

  @override
  String get receiptReminderSkip => 'Enregistrer sans justificatif';

  @override
  String get receiptReminderAttach => 'Joindre un justificatif';

  @override
  String get receiptReminderDontShow => 'Ne plus afficher';

  @override
  String get agendaErrorNotFound =>
      'L\'événement est introuvable ou a été supprimé.';

  @override
  String get agendaErrorValidation =>
      'Les données de l\'événement ne sont pas valides.';

  @override
  String get agendaLoadError => 'Impossible de charger l\'activité.';

  @override
  String get agendaFormLoadError => 'Impossible de charger l\'événement.';

  @override
  String get agendaEventNotFound => 'Événement introuvable';

  @override
  String get agendaDetailTitle => 'Détails de l\'activité';

  @override
  String get agendaNewTitle => 'Nouvelle activité';

  @override
  String get agendaEditTitle => 'Modifier l\'activité';

  @override
  String get agendaSettingsTitle => 'Paramètres de l\'agenda';

  @override
  String get agendaSync => 'Synchronisation';

  @override
  String get agendaSettingsTooltip => 'Paramètres';

  @override
  String get agendaFilters => 'Filtres';

  @override
  String get agendaCreate => 'Créer une activité';

  @override
  String get agendaSaveChanges => 'Enregistrer les modifications';

  @override
  String get agendaSaving => 'Enregistrement...';

  @override
  String get agendaDelete => 'Supprimer';

  @override
  String get agendaEdit => 'Modifier';

  @override
  String get agendaCancel => 'Annuler';

  @override
  String get agendaSeeAll => 'Tout voir';

  @override
  String get agendaApplyFilters => 'Appliquer les filtres';

  @override
  String get agendaClearFilters => 'Effacer';

  @override
  String get agendaViewList => 'Liste';

  @override
  String get agendaViewCalendar => 'Calendrier';

  @override
  String get agendaViewDay => 'Jour';

  @override
  String get agendaFilterAll => 'Tous';

  @override
  String get agendaFilterActivities => 'Activités';

  @override
  String get agendaFilterPayments => 'Paiements';

  @override
  String get agendaBackToCalendar => 'Retour au calendario';

  @override
  String get agendaEmptyTitle => 'Aucun événement programmé';

  @override
  String get agendaEmptyBody =>
      'Touchez \"+\" pour créer une nouvelle activité ou un rappel.';

  @override
  String get agendaPaymentsSection => 'Paiements fixes programmés';

  @override
  String get agendaToday => 'Aujourd\'hui';

  @override
  String get agendaTomorrow => 'Demain';

  @override
  String agendaNextDue(String date) {
    return 'Prochaine échéance : $date';
  }

  @override
  String get agendaPayment => 'Paiement';

  @override
  String get agendaUpcomingEvents => 'Événements à venir';

  @override
  String get agendaNoUpcomingEvents => 'Aucun événement à venir.';

  @override
  String get agendaFieldDate => 'Date';

  @override
  String get agendaFieldSchedule => 'Horaire';

  @override
  String get agendaFieldRecurrence => 'Répétition';

  @override
  String get agendaFieldDescription => 'Description';

  @override
  String get agendaFieldFrom => 'De';

  @override
  String get agendaFieldUntil => 'Jusqu\'à';

  @override
  String get agendaTitleLabel => 'Titre *';

  @override
  String get agendaTitleHint =>
      'Ex. : entraînement, rendez-vous avec un client';

  @override
  String get agendaTitleRequired => 'Le titre est obligatoire';

  @override
  String get agendaTitleMaxLength => 'Maximum 120 caractères';

  @override
  String get agendaDescriptionLabel => 'Description (facultative)';

  @override
  String get agendaDescriptionHint => 'Ajouter des notes ou des détails...';

  @override
  String get agendaActivityTypeLabel => 'Type d\'activité';

  @override
  String get agendaRepeatLabel => 'Répéter (facultatif)';

  @override
  String get agendaSchedulePayment => 'Planifier un paiement';

  @override
  String get agendaRecurrenceNone => 'Ne se répète pas';

  @override
  String get agendaRecurrenceWeekly => 'Chaque semaine';

  @override
  String get agendaRecurrenceMonthly => 'Chaque mois';

  @override
  String get agendaRecurrenceYearly => 'Chaque année';

  @override
  String get agendaReminderNone => 'Aucun rappel';

  @override
  String get agendaReminderAtEvent => 'Au moment de l\'événement';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minutes avant';
  }

  @override
  String get agendaReminderHour => '1 heure avant';

  @override
  String agendaReminderHours(int hours) {
    return '$hours heures avant';
  }

  @override
  String get agendaReminderDay => '1 jour avant';

  @override
  String get agendaSport => 'Sport';

  @override
  String get agendaStudy => 'Études';

  @override
  String get agendaWork => 'Travail';

  @override
  String get agendaMeeting => 'Réunion';

  @override
  String get agendaAppointment => 'Rendez-vous';

  @override
  String get agendaPersonal => 'Personnel';

  @override
  String get agendaOther => 'Autres';

  @override
  String get agendaDeleteTitle => 'Supprimer cette activité ?';

  @override
  String agendaDeleteBody(String title) {
    return 'Cette action est irréversible. Toutes les occurrences futures de « $title » seront supprimées.';
  }

  @override
  String get agendaExternalCalendar => 'Calendrier externe';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Bientôt';

  @override
  String get agendaRemindersSection => 'Rappels';

  @override
  String get agendaRemindersTitle => 'Rappels d\'activités';

  @override
  String get agendaRemindersLead =>
      'Recevez une notification avant le début de vos activités';

  @override
  String get agendaLeadTime => 'Délai de prévenance';

  @override
  String get agendaDefaultView => 'Vue par défaut';

  @override
  String get agendaViewListDay => 'Liste groupée par jour';

  @override
  String get agendaViewCalendarMonth => 'Calendrier mensuel';

  @override
  String get agendaSyncConnect => 'Connectez votre calendrier';

  @override
  String get agendaSyncBody =>
      'Synchronisez vos événements avec des calendriers externes pour voir vos activités et vos finances au même endroit.';

  @override
  String get agendaSyncPhase2 => 'Intégration en développement (phase 2)';

  @override
  String get agendaActivity => 'Activité';

  @override
  String get agendaReminder => 'Rappel';

  @override
  String get agendaCalendars => 'Calendriers';

  @override
  String get agendaMyCalendar => 'Mon calendrier';

  @override
  String get agendaErrorNetwork => 'Vérifie ta connexion et réessaie';
}
