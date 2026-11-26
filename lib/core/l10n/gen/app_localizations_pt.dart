// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Voltar';

  @override
  String get commonComingSoon => 'Em breve';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Valor oculto';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Sem conexão';

  @override
  String get errorUnknown => 'Algo deu errado. Tente novamente.';

  @override
  String get sessionExpired => 'Sua sessão expirou. Entre novamente';

  @override
  String get registerTitle => 'Criar conta';

  @override
  String get registerEmailTitle => 'Seu e-mail';

  @override
  String get registerEmailSubtitle => 'Vamos enviar um link para confirmá-lo';

  @override
  String get registerEmailInvalid => 'Confira o e-mail, falta algo';

  @override
  String get registerEmailTaken => 'Este e-mail já tem uma conta';

  @override
  String get registerEmailTakenTitle => 'Você já tem conta';

  @override
  String get registerEmailTakenBody => 'Entre com sua senha';

  @override
  String get registerForgotPassword => 'Esqueceu sua senha?';

  @override
  String get registerSendLink => 'Enviar link';

  @override
  String get verifyEmailTitle => 'Confira seu e-mail';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'O link expira em $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Toque no link que enviamos';

  @override
  String get verifyEmailContinue => 'Já confirmei · Continuar';

  @override
  String get verifyEmailResend => 'Reenviar link';

  @override
  String verifyEmailResendIn(String time) {
    return 'Reenviar em $time';
  }

  @override
  String get verifyEmailResent => 'Link reenviado';

  @override
  String get verifyEmailChange => 'Trocar e-mail';

  @override
  String get verifyEmailNotSeenTitle => 'Ainda não confirmamos';

  @override
  String get verifyEmailNotSeenBody => 'Abra o link pelo seu e-mail';

  @override
  String get verifyEmailExpiredTitle => 'O link expirou';

  @override
  String get verifyEmailExpiredBody => 'Ele vale por 5 minutos. Peça outro.';

  @override
  String get verifyEmailSendNew => 'Enviar novo link';

  @override
  String get verifyEmailVerifiedTitle => 'E-mail confirmado';

  @override
  String get verifyEmailVerifiedBody => 'Agora você já pode criar sua conta';

  @override
  String get verifyEmailVerifiedContinue => 'Continuar';

  @override
  String get verifyEmailRestart => 'Confirme seu e-mail novamente';

  @override
  String get detailsTitle => 'Seus dados';

  @override
  String get resetEmailTitle => 'Esqueceu sua senha?';

  @override
  String get resetEmailSubtitle =>
      'Digite seu e-mail e enviaremos um código de 6 dígitos para criar uma nova';

  @override
  String get resetBackToLogin => 'Voltar para o login';

  @override
  String resetExpiresIn(int minutes) {
    return 'Se o seu e-mail tiver uma conta, enviaremos um código de 6 dígitos. Ele expira em $minutes min';
  }

  @override
  String get resetSendCode => 'Enviar código';

  @override
  String get resetCodeLabel => 'Código de 6 dígitos';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'O código não confere ou já expirou. Peça outro';

  @override
  String get resetVerifyCode => 'Verificar código';

  @override
  String get resetResendCode => 'Reenviar código';

  @override
  String get resetCodeResent => 'Código reenviado';

  @override
  String get resetDemoCode => 'Modo demo: o código é 123456';

  @override
  String get resetNewTitle => 'Crie sua nova senha';

  @override
  String get resetNewSubtitle =>
      'Ao salvar, sua sessão será encerrada nos outros dispositivos';

  @override
  String get resetNewPasswordLabel => 'Nova senha';

  @override
  String get resetSave => 'Salvar senha';

  @override
  String get resetDoneTitle => 'Senha atualizada';

  @override
  String get resetDoneBody => 'Agora você já pode entrar com a nova senha';

  @override
  String get resetSignIn => 'Entrar';

  @override
  String detailsEmailVerified(String email) {
    return '$email confirmado';
  }

  @override
  String get registerFirstNameLabel => 'Nome';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Sobrenome';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'E-mail';

  @override
  String get registerEmailHint => 'ana@email.com';

  @override
  String get registerPasswordLabel => 'Senha';

  @override
  String get registerPasswordConfirmLabel => 'Confirmar senha';

  @override
  String get registerPasswordsMatch => 'As senhas são iguais';

  @override
  String get registerPasswordsDontMatch => 'As senhas não são iguais';

  @override
  String get passwordShow => 'Mostrar senha';

  @override
  String get passwordHide => 'Ocultar senha';

  @override
  String get registerPasswordStrengthWeak => 'Senha fraca';

  @override
  String get registerPasswordStrengthFair => 'Senha razoável';

  @override
  String get registerPasswordStrengthGood => 'Senha forte';

  @override
  String get registerPasswordStrengthStrong => 'Senha muito forte';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level de $total';
  }

  @override
  String get registerTermsPrefix => 'Aceito os ';

  @override
  String get registerTermsLink => 'Termos';

  @override
  String get registerTermsMiddle => ' e a ';

  @override
  String get registerPrivacyLink => 'Política de Privacidade';

  @override
  String get registerSubmit => 'Criar conta';

  @override
  String get registerHaveAccount => 'Já tem uma conta? ';

  @override
  String get registerSignIn => 'Entrar';

  @override
  String get registerErrorRequired => 'Este campo é obrigatório';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Use pelo menos $min caracteres';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Os termos mudaram. Atualize o app para aceitá-los';

  @override
  String get registerErrorVerificationExpired =>
      'Sua confirmação expirou. Peça um novo link';

  @override
  String get registerErrorEmailNotVerified =>
      'Ainda não vemos seu e-mail confirmado';

  @override
  String get placeholderQuickAddTitle => 'Registrar';

  @override
  String get placeholderSettingsTitle => 'Configurações';

  @override
  String get placeholderNoticesTitle => 'Notificações';

  @override
  String get placeholderAccountsTitle => 'Contas';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Transações';

  @override
  String get navGoals => 'Metas';

  @override
  String get navScenarios => 'Cenários';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Registrar transação';

  @override
  String get navMain => 'Início';

  @override
  String get mapProfile => 'Perfil e configurações';

  @override
  String get mapNotices => 'Notificações';

  @override
  String get mapShowAmounts => 'Mostrar valores';

  @override
  String get mapHideAmounts => 'Ocultar valores';

  @override
  String get mapCurrencies => 'Moeda';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'total';

  @override
  String get mapIncome => 'Receitas';

  @override
  String get mapExpenses => 'Despesas';

  @override
  String get mapPayables => 'A pagar';

  @override
  String get mapOpenBreakdown => 'Ver de onde vem o Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'No ritmo · faltam $days dias',
      one: 'No ritmo · falta 1 dia',
      zero: 'No ritmo · último dia',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias',
      one: 'Falta 1 dia',
      zero: 'Último dia do período',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Moeda principal';

  @override
  String get mapEstimate => 'Estimativa com base nos seus dados';

  @override
  String get mapNegative =>
      'Seus compromissos do período passam do seu saldo disponível';

  @override
  String get mapError => 'Não conseguimos calcular seu Safe to Spend';

  @override
  String get mapRetry => 'Tentar novamente';

  @override
  String get mapEmptyTitle => 'Seu mapa está vazio';

  @override
  String get mapEmptyBody =>
      'Adicione sua receita para ver quanto você pode gastar';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Voltar';

  @override
  String get safeToSpendBalance => 'Saldo atual';

  @override
  String get safeToSpendRecurring => 'Pagamentos fixos';

  @override
  String get safeToSpendPlannedSavings => 'Economia planejada';

  @override
  String get safeToSpendGoals => 'Aportes nas metas';

  @override
  String get safeToSpendFree => 'Livre';

  @override
  String get safeToSpendEditSavings => 'Editar economia planejada';

  @override
  String get safeToSpendDefineSavings => 'Definir';

  @override
  String get safeToSpendChart =>
      'Saldo atual menos pagamentos fixos pendentes, economia planejada e aportes nas metas: o que fica livre';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Período de $start a $end';
  }

  @override
  String get mapCash => 'Dinheiro';

  @override
  String get mapCard => 'Cartão';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count outras',
      one: '+1 outra',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Ver todas as contas';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Cartão •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Complete seu mapa';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get mapSetupIncome => 'Adicione sua receita';

  @override
  String get mapSetupFixedExpenses => 'Adicione despesas fixas';

  @override
  String get mapSetupFirstExpense => 'Registre sua primeira despesa';

  @override
  String get mapSetupDone => 'Feito';

  @override
  String get mapBudgetsTitle => 'Orçamentos';

  @override
  String get mapBudgetsEmpty =>
      'Defina um limite mensal para uma categoria e acompanhe o ritmo dos seus gastos.';

  @override
  String mapPercent(int value) {
    return '$value %';
  }

  @override
  String mapBudgetSemantics(String category, int value) {
    return '$category: $value % usado';
  }

  @override
  String get mapFlowTitle => 'Money Flow';

  @override
  String get mapFlowNeeds => 'Necessidades';

  @override
  String get mapFlowLifestyle => 'Estilo de vida';

  @override
  String get mapFlowGoals => 'Metas';

  @override
  String get mapFlowAvailable => 'Disponível';

  @override
  String get mapAllCurrencies => 'Todas';

  @override
  String get mapAllNote => 'Cada moeda separada, sem somá-las';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · principal';
  }

  @override
  String get mapNoAccounts =>
      'Adicione uma conta para ver quanto você pode gastar';

  @override
  String get loginLogoLabel => 'Logo do MoneyMap';

  @override
  String get loginEmailLabel => 'E-mail';

  @override
  String get loginEmailHint => 'ana@email.com';

  @override
  String get loginPasswordLabel => 'Senha';

  @override
  String get loginSubmit => 'Entrar';

  @override
  String get loginOrContinueWith => 'ou continue com';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continuar com Google';

  @override
  String get loginAppleSemantics => 'Continuar com Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'Não foi possível abrir o Google neste celular';

  @override
  String get loginErrorGoogle =>
      'O Google não confirmou sua conta. Tente novamente';

  @override
  String get loginErrorAppleUnavailable =>
      'Não foi possível abrir a Apple neste celular';

  @override
  String get loginErrorApple =>
      'A Apple não confirmou sua conta. Tente novamente';

  @override
  String get profileTitle => 'Complete seu perfil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Passou muito tempo. Entre de novo com $provider';
  }

  @override
  String get profileErrorEmailRequired =>
      'Digite seu e-mail para criar a conta';

  @override
  String get loginNewHere => 'Novo por aqui? ';

  @override
  String get loginCreateAccount => 'Criar conta';

  @override
  String get loginErrorInvalidCredentials => 'E-mail ou senha incorretos';

  @override
  String get loginErrorRateLimited =>
      'Muitas tentativas. Aguarde um momento e tente novamente';

  @override
  String onboardingStep(int step, int total) {
    return 'Passo $step de $total';
  }

  @override
  String get onboardingLoadError => 'Não conseguimos carregar seus dados';

  @override
  String get onboardingRetry => 'Tentar novamente';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingErrorPlanLimit =>
      'Seu plano não permite outro cartão. Você pode adicioná-lo depois em Planos';

  @override
  String get onboardingErrorCurrency =>
      'Essa moeda não está disponível. Escolha outra';

  @override
  String get onboardingErrorCategory =>
      'Não encontramos a categoria. Você pode adicioná-la depois';

  @override
  String get onboardingCountryTitle => 'Em que país você mora?';

  @override
  String get onboardingCountrySubtitle =>
      'Com o seu país, sugerimos sua moeda e seus bancos';

  @override
  String get onboardingCountrySearch => 'Buscar país';

  @override
  String get onboardingCountryEmpty => 'Não encontramos esse país';

  @override
  String get onboardingSuggestedCurrency => 'Moeda sugerida';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bancos',
      one: '1 banco',
      zero: 'Sem bancos',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Escolha sua moeda principal';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Sugerida para $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Trocar';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGERIDA';

  @override
  String get onboardingCurrencyFreePlan => 'No plano Grátis você usa 1 moeda.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Ver as $count moedas';
  }

  @override
  String get onboardingCurrencySeeLess => 'Ver menos';

  @override
  String get onboardingCurrencyNoConversion =>
      'Você pode ter contas em outras moedas. O MoneyMap não converte entre elas';

  @override
  String get onboardingAccountsTitle => 'Onde está o seu dinheiro?';

  @override
  String get onboardingAccountsSubtitle =>
      'Seu dinheiro em espécie e os cartões que você usa';

  @override
  String get onboardingCash => 'Dinheiro';

  @override
  String onboardingCashLabel(String currency) {
    return 'Saldo em dinheiro em $currency';
  }

  @override
  String get onboardingCards => 'Seus cartões';

  @override
  String get onboardingCardsFreeChip => 'Grátis · 1 cartão';

  @override
  String get onboardingBankSearch => 'Buscar banco ou carteira digital';

  @override
  String get onboardingBankCustom => 'Personalizado';

  @override
  String get onboardingErrorAmount =>
      'Confira o valor: ele tem mais casas decimais do que a moeda usa';

  @override
  String get onboardingErrorValidation => 'Confira os dados e tente novamente';

  @override
  String get onboardingErrorIncomplete =>
      'Falta uma etapa: vamos levar você até ela';

  @override
  String get onboardingBankOthers => 'Outros';

  @override
  String get onboardingBankAllTitle => 'Bancos e carteiras digitais';

  @override
  String get onboardingCardSaved => 'Cartão adicionado';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Cartão $bank com final $last4, adicionado';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Plano Grátis: 1 cartão de 1 instituição. Para mais, veja os planos';

  @override
  String get onboardingCardBankName => 'Banco ou carteira digital';

  @override
  String get onboardingCardLast4 => 'Últimos 4 dígitos';

  @override
  String get onboardingCardLast4Invalid => 'São 4 números';

  @override
  String get onboardingCardLast4Required => 'Digite os últimos 4 dígitos';

  @override
  String get onboardingCardBalance => 'Saldo atual';

  @override
  String get onboardingCardTitle => 'Seu cartão';

  @override
  String get onboardingCustomCardTitle => 'Cartão personalizado';

  @override
  String get onboardingCardEntity => 'Instituição';

  @override
  String get onboardingCardWriteManual => 'Digitar manualmente';

  @override
  String get onboardingCardFromCatalog => 'Escolher da lista';

  @override
  String get onboardingCardChange => 'Trocar';

  @override
  String get onboardingCardDefaultBank => 'Meu banco';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Salvar cartão';

  @override
  String get onboardingCashOnly => 'Só dinheiro por enquanto';

  @override
  String get onboardingPeriodTitle => 'Com que frequência você planeja?';

  @override
  String get onboardingPeriodSubtitle =>
      'Assim calculamos quanto fica livre em cada período';

  @override
  String get onboardingPeriodWeekly => 'Semanal';

  @override
  String get onboardingPeriodWeeklyDetail => 'Toda segunda-feira';

  @override
  String get onboardingPeriodSemiMonthly => 'Quinzenal';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Dias 1 e 15';

  @override
  String get onboardingPeriodMonthly => 'Mensal';

  @override
  String get onboardingPeriodMonthlyDetail => 'Dia 1 de cada mês';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Pular receita e despesas';

  @override
  String onboardingCardName(String bank) {
    return 'Cartão $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Total disponível';

  @override
  String get onboardingIncomeTitle => 'Quanto você recebe por mês?';

  @override
  String get onboardingOptional => 'Opcional. Você pode adicionar depois.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Receita mensal em $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Todo mês';

  @override
  String get onboardingIncomeOther => 'Outra receita';

  @override
  String get onboardingIncomeFallback => 'Receita mensal';

  @override
  String get onboardingExpensesTitle => 'Suas despesas fixas do mês';

  @override
  String get onboardingExpensesSubtitle =>
      'Opcional. Você pode adicioná-las depois.';

  @override
  String get onboardingExpenseAdd => 'Adicionar despesa fixa';

  @override
  String get onboardingExpenseName => 'Nome da despesa';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Valor de $name';
  }

  @override
  String get onboardingExpenseFallback => 'Despesa fixa';

  @override
  String get onboardingCommittedMonth => 'Comprometido por mês';

  @override
  String get onboardingSeeMoneyMap => 'Ver meu MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Receitas';

  @override
  String get onboardingCommitted => 'Comprometido';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Metas depois';

  @override
  String get onboardingBudgetsLater => 'Orçamentos depois';

  @override
  String get onboardingFirstExpense => 'Registrar minha primeira despesa';

  @override
  String get onboardingGoToMap => 'Ir para o Map';

  @override
  String get onboardingAmountInvalid => 'Confira o valor';

  @override
  String get onboardingAmountTooLarge => 'O valor é grande demais';

  @override
  String get onboardingAmountZero => 'Digite um valor maior que 0';

  @override
  String get onboardingCardNameRequired =>
      'Digite o nome do banco ou da carteira digital';

  @override
  String get onboardingExpenseNameRequired => 'Dê um nome à despesa';

  @override
  String get onboardingNameTooLong => 'É longo demais';

  @override
  String get nameNeedsText =>
      'Use letras ou números no nome, não só símbolos ou emojis';

  @override
  String get onboardingClearSearch => 'Limpar busca';

  @override
  String get commonRetry => 'Tentar novamente';

  @override
  String get placeholderPlansTitle => 'Planos';

  @override
  String get accountsTitle => 'Contas';

  @override
  String get accountsNew => 'Nova conta';

  @override
  String get accountsNewTitle => 'Nova conta';

  @override
  String get accountsEditTitle => 'Editar conta';

  @override
  String get accountsEmpty =>
      'Você ainda não tem contas. Crie a de dinheiro ou a do seu cartão para começar.';

  @override
  String get accountsNotFound => 'Não encontramos esta conta.';

  @override
  String get accountsDefault => 'Padrão';

  @override
  String get accountsTypeLabel => 'Tipo de conta';

  @override
  String get accountsTypeCash => 'Dinheiro';

  @override
  String get accountsTypeCard => 'Cartão';

  @override
  String get accountsName => 'Nome';

  @override
  String get accountsNameHintCash => 'Dinheiro';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Saldo atual';

  @override
  String get accountsCurrency => 'Moeda';

  @override
  String get accountsCurrencyHint =>
      'A moeda só pode ser corrigida enquanto a conta não tiver transações.';

  @override
  String get accountsCurrencySearch => 'Buscar por código ou nome';

  @override
  String get accountsCurrencyNoMatch => 'Nenhuma moeda com esse nome';

  @override
  String get accountsMyCurrencies => 'Minhas moedas';

  @override
  String get accountsOtherCurrencies => 'Outras moedas';

  @override
  String get accountsMainCurrency => 'Moeda principal';

  @override
  String get accountsLast4 => 'Últimos 4';

  @override
  String get accountsBank => 'Instituição financeira';

  @override
  String get accountsBankHint => 'Escolha seu banco';

  @override
  String get accountsSave => 'Salvar';

  @override
  String get accountsSeePlans => 'Ver planos';

  @override
  String get accountsCreateAnother => 'Criar outra conta';

  @override
  String get accountsErrorNameEmpty => 'Dê um nome à conta';

  @override
  String get accountsErrorNameTooLong => 'É longo demais';

  @override
  String get accountsErrorLast4 => 'Digite os 4 últimos dígitos';

  @override
  String get accountsErrorBank => 'Escolha a instituição financeira';

  @override
  String get accountsErrorAmount => 'Confira o valor';

  @override
  String get accountsErrorPlanLimit => 'Seu plano não permite mais cartões';

  @override
  String get accountsErrorNameTaken => 'Você já tem uma conta com esse nome';

  @override
  String get accountsErrorCurrencyLocked =>
      'Esta conta já tem transações: a moeda dela não muda. Crie outra conta nessa moeda.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Essa moeda não está mais disponível';

  @override
  String get accountsErrorValidation => 'Confira os dados da conta';

  @override
  String get quickAddTitle => 'Registrar';

  @override
  String get quickAddKind => 'Tipo de transação';

  @override
  String get quickAddExpense => 'Despesa';

  @override
  String get quickAddIncome => 'Receita';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Valor: $amount';
  }

  @override
  String get quickAddCategory => 'Categoria';

  @override
  String get quickAddMoreCategories => 'Mais';

  @override
  String get quickAddKeypad => 'Teclado numérico';

  @override
  String get quickAddComma => 'Vírgula decimal';

  @override
  String get quickAddDelete => 'Apagar';

  @override
  String get quickAddToday => 'Hoje';

  @override
  String get quickAddSave => 'Salvar';

  @override
  String get quickAddDescription => 'Descrição (opcional)';

  @override
  String get quickAddDescriptionHint => 'Ex.: Almoço com a equipe';

  @override
  String get descriptionTooLong => 'A descrição pode ter até 200 caracteres';

  @override
  String get quickAddSavedExpense => 'Despesa registrada';

  @override
  String get quickAddSavedIncome => 'Receita registrada';

  @override
  String get quickAddReceiptFailed =>
      'Despesa registrada, mas não conseguimos enviar o comprovante. Anexe-o pela despesa.';

  @override
  String get quickAddNoAccounts =>
      'Para registrar uma transação, primeiro crie uma conta.';

  @override
  String get quickAddErrorNetwork =>
      'Sem conexão. Seus dados continuam aqui: toque em Salvar para tentar novamente.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Esse valor não está na moeda desta conta';

  @override
  String get movementsEmpty =>
      'Você ainda não registrou transações. Toque em + para a primeira.';

  @override
  String get movementsNoMatch => 'Nenhuma transação com este filtro.';

  @override
  String get movementsToday => 'Hoje';

  @override
  String get movementsYesterday => 'Ontem';

  @override
  String get movementsMore => 'Ver mais';

  @override
  String get movementsLoading => 'Carregando…';

  @override
  String get movementsAll => 'Tudo';

  @override
  String get movementsExpenses => 'Despesas';

  @override
  String get movementsIncomes => 'Receitas';

  @override
  String get movementsTransfers => 'Transferências';

  @override
  String get movementsGoals => 'Metas';

  @override
  String movementsGoalContribution(String goal) {
    return 'Aporte em $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Resgate de $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'Nenhum aporte ou resgate de metas com estes filtros.';

  @override
  String get movementsAccountFilter => 'Filtrar por conta';

  @override
  String get movementsAllAccounts => 'Todas as contas';

  @override
  String get movementsTransfer => 'Transferência';

  @override
  String get movementsNoCategory => 'Sem categoria';

  @override
  String get movementTitle => 'Transação';

  @override
  String get movementNotFound => 'Não encontramos esta transação.';

  @override
  String get movementAccount => 'Conta';

  @override
  String get movementOtherCurrency =>
      'Para usar outra moeda, exclua esta transação e registre-a em uma conta dessa moeda.';

  @override
  String get movementDate => 'Data';

  @override
  String get movementDescription => 'Descrição';

  @override
  String get movementDescriptionText =>
      'A descrição precisa de letras ou números, não só símbolos ou emojis';

  @override
  String get movementAmount => 'Valor';

  @override
  String get movementSave => 'Salvar alterações';

  @override
  String get movementDelete => 'Excluir transação';

  @override
  String get movementDeleteTitle => 'Excluir esta transação?';

  @override
  String get movementDeleteBody => 'O valor volta para o saldo da conta.';

  @override
  String get movementDeleteCancel => 'Cancelar';

  @override
  String get movementDeleteConfirm => 'Excluir';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Receitas';

  @override
  String get moneyFlowNeeds => 'Necessidades';

  @override
  String get moneyFlowLifestyle => 'Estilo de vida';

  @override
  String get moneyFlowGoals => 'Metas';

  @override
  String get moneyFlowAvailable => 'Disponível';

  @override
  String get moneyFlowNoAccounts =>
      'Crie uma conta para ver para onde vai o seu dinheiro.';

  @override
  String get moneyFlowNoCategories => 'Nenhuma despesa neste grupo no período.';

  @override
  String get moneyFlowMonth => 'Mês';

  @override
  String get goalsNew => 'Nova meta';

  @override
  String get goalsNewTitle => 'Nova meta';

  @override
  String get goalsEditTitle => 'Editar meta';

  @override
  String get goalsEmpty =>
      'Você ainda não tem metas. Crie a primeira para acompanhar sua economia.';

  @override
  String get goalsNotFound => 'Não encontramos esta meta.';

  @override
  String get goalsAchieved => 'Concluída';

  @override
  String get goalsPaused => 'Pausada';

  @override
  String goalsProgress(int percent) {
    return 'Progresso de $percent por cento';
  }

  @override
  String get goalsPriority => 'Prioridade';

  @override
  String get goalsPriority1 => 'Muito alta';

  @override
  String get goalsPriority2 => 'Alta';

  @override
  String get goalsPriority3 => 'Média';

  @override
  String get goalsPriority4 => 'Baixa';

  @override
  String get goalsPriority5 => 'Muito baixa';

  @override
  String get goalsName => 'Nome';

  @override
  String get goalsNameHint => 'Reserva de emergência';

  @override
  String get goalsTarget => 'Valor da meta';

  @override
  String get goalsDate => 'Data da meta';

  @override
  String get goalsNoDate => 'Sem data';

  @override
  String get goalsCreate => 'Criar meta';

  @override
  String get goalsSave => 'Salvar alterações';

  @override
  String get goalsErrorName => 'Dê um nome à meta';

  @override
  String get goalsErrorPlanLimit => 'Seu plano não permite mais metas ativas';

  @override
  String get goalsOf => 'de';

  @override
  String get goalsContribute => 'Aportar';

  @override
  String goalsContributeTo(String name) {
    return 'Aportar em $name';
  }

  @override
  String get goalsWithdraw => 'Resgatar';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Resgatar de $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Guardado na meta';

  @override
  String get goalsWithdrawTo => 'Para qual conta volta?';

  @override
  String get goalsContributeFrom => 'De qual conta sai?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'Você não tem uma conta em $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'Você não pode resgatar mais do que a meta tem';

  @override
  String get goalsErrorAccountBalance => 'A conta não tem saldo suficiente';

  @override
  String get goalsContributeRemaining => 'Faltam';

  @override
  String get goalsContributeComplete => 'Completar meta';

  @override
  String get goalsErrorExceedsRemaining =>
      'A meta só precisa do que falta: você não pode aportar mais';

  @override
  String get goalsErrorClosed =>
      'Esta meta já foi concluída ou arquivada: não recebe mais aportes';

  @override
  String get goalsErrorCurrency => 'A conta precisa estar na moeda da meta';

  @override
  String get goalsDelete => 'Excluir meta';

  @override
  String goalsDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String get goalsDeleteBody => 'A meta e seus aportes serão excluídos.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Esta meta tem $amount guardados';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Escolha para qual conta o dinheiro volta antes de excluí-la.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Resgatar e excluir';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'Você não tem uma conta em $currency. Crie uma para devolver o dinheiro.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Esta meta tem saldo. Resgate-o para uma conta antes de excluí-la.';

  @override
  String get loginBiometric => 'Rosto ou digital';

  @override
  String get unlockOfferTitle =>
      'Da próxima vez, quer entrar com o rosto ou a digital?';

  @override
  String get unlockOfferBody =>
      'Seu celular confirma que é você. O MoneyMap nunca vê nem guarda sua biometria.';

  @override
  String get unlockOfferEnableFace => 'Ativar rosto';

  @override
  String get unlockOfferEnableFingerprint => 'Ativar digital';

  @override
  String get unlockOfferLater => 'Agora não';

  @override
  String unlockHello(String name) {
    return 'Olá, $name';
  }

  @override
  String get unlockHelloAlone => 'Olá';

  @override
  String get unlockPrivacy =>
      'Validado pelo seu celular · não guardamos biometria';

  @override
  String get unlockReason => 'Abra sua sessão do MoneyMap';

  @override
  String get unlockUseFace => 'Usar rosto';

  @override
  String get unlockUseFingerprint => 'Usar digital';

  @override
  String get unlockPassword => 'Senha';

  @override
  String get settingsLogout => 'Sair';

  @override
  String get settingsLogoutTitle => 'Sair da conta?';

  @override
  String get settingsLogoutBody =>
      'Para entrar de novo neste celular, você vai precisar da sua senha. O desbloqueio com rosto ou digital será desativado.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => 'Quanto custa?';

  @override
  String get affordCategory => 'Categoria';

  @override
  String get affordNoCategory => 'Sem categoria';

  @override
  String get affordAnalyze => 'Analisar';

  @override
  String get affordYesTitle => 'Dá para comprar';

  @override
  String affordYesLeft(String amount) {
    return 'Sobrariam $amount depois de tudo';
  }

  @override
  String get affordNotYetTitle => 'Ainda não dá';

  @override
  String affordNotYetMissing(String amount) {
    return 'Faltam $amount';
  }

  @override
  String get affordAvailable => 'Disponível para esta compra';

  @override
  String get affordBalance => 'Saldo hoje';

  @override
  String get affordPending => 'A pagar';

  @override
  String get affordPlannedSavings => 'Economia planejada';

  @override
  String get affordGoalContributions => 'Metas';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Receitas que ainda vão entrar';

  @override
  String get affordVariableLeft => 'Gasto variável restante';

  @override
  String get affordBreakdownNote =>
      'Só descontamos o gasto variável dos dias que faltam no período.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Atrasa $count meses',
      one: 'Atrasa 1 mês',
      zero: 'Sem atraso',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Sem ritmo de economia';

  @override
  String affordNotYetWhen(String month) {
    return 'Você poderia comprar em $month';
  }

  @override
  String get affordCurveToday => 'Hoje';

  @override
  String get affordCurveSavings => 'Sua economia';

  @override
  String get affordCurvePrice => 'Preço';

  @override
  String get affordCurveNote =>
      'A curva começa no disponível, não no saldo: já conta o salário que ainda vai entrar.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Sua economia cresce $surplus por mês e chega a $amount em $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Com suas receitas e despesas atuais, a conta não fecha. Ajuste seus recorrentes ou sua economia para ver uma data.';

  @override
  String get affordGoalsInfo => 'Se você pagasse com suas metas:';

  @override
  String get affordLimitedHistory =>
      'Ainda não há meses completos de histórico: o gasto variável é estimado com o mês atual.';

  @override
  String get affordMonthly => 'Por mês';

  @override
  String affordPeriod(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String get affordMonthlyIncome => 'Receitas';

  @override
  String get affordMonthlyExpenses => 'Despesas';

  @override
  String get affordMonthlyGoals => 'Metas';

  @override
  String get affordMonthlySavings => 'Economia';

  @override
  String get affordMonthlySurplus => 'Sobram';

  @override
  String get affordEstimate => 'É uma estimativa, não um conselho.';

  @override
  String get affordEmpty =>
      'Digite o preço e toque em Analisar para ver se dá para comprar depois das suas receitas e despesas. Nada é salvo.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty =>
      'Sua primeira Money Story chega quando o mês fechar.';

  @override
  String get storyFirstMonth =>
      'É seu primeiro mês nesta moeda: ainda não há um mês anterior para comparar.';

  @override
  String get storyRate => 'economia';

  @override
  String storyRateLabel(String rate) {
    return 'Você guardou $rate do que entrou';
  }

  @override
  String get storyIncome => 'Você recebeu';

  @override
  String get storyExpense => 'Você gastou';

  @override
  String get storySavings => 'Você guardou';

  @override
  String get storyDeficit => 'Você gastou a mais';

  @override
  String get storyMapEntry => 'Como foi o mês passado';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Economia';

  @override
  String get storySame => '= igual';

  @override
  String storyTopBefore(String category) {
    return 'Maior gasto no mês anterior · $category';
  }

  @override
  String get storyGoalsBefore => 'Aportes nas metas no mês anterior';

  @override
  String storySummary(String month, String income, String expense) {
    return 'Em $month, entraram $income e saíram $expense.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Você guardou $savings: $rate % do que entrou.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Saíram $deficit a mais do que entrou. Aqui tem algo que talvez valha a pena olhar.';
  }

  @override
  String get storyBalanced => 'Saiu o mesmo que entrou.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Seu maior gasto foi $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Você aportou $amount nas suas metas.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Entraram $difference a mais do que em $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Entraram $difference a menos do que em $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Entrou o mesmo que em $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Você guardou $difference a mais do que em $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Você guardou $difference a menos do que em $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Você guardou o mesmo que em $month.';
  }

  @override
  String get settingsPersonalization => 'Personalização';

  @override
  String get settingsCategories => 'Categorias';

  @override
  String get settingsBiometric => 'Rosto ou digital';

  @override
  String get settingsPassword => 'Senha';

  @override
  String get settingsProfile => 'Perfil';

  @override
  String get settingsSaveFailed =>
      'Não conseguimos salvar a alteração. Tente novamente';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Do celular';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Escuro';

  @override
  String get settingsAccent => 'Cor de destaque';

  @override
  String get settingsPrivateMode => 'Abrir com os valores ocultos';

  @override
  String get settingsPrivateModeHint =>
      'Mostramos \"•••\" até você tocar no olho';

  @override
  String get settingsWeekStart => 'A semana começa no';

  @override
  String get settingsWeekMonday => 'Segunda-feira';

  @override
  String get settingsWeekSunday => 'Domingo';

  @override
  String get settingsWeekStartHint =>
      'Define em que dia sua semana começa. É usado em calendários e resumos semanais.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageHint =>
      'Muda na hora. Em \"Sistema\", usamos o idioma do celular.';

  @override
  String get settingsLanguageOnly =>
      'Por enquanto o MoneyMap está só em espanhol.';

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
  String get profileLastName => 'Sobrenome';

  @override
  String get profileDisplayName => 'Como você quer ser chamado?';

  @override
  String get profileEmail => 'E-mail';

  @override
  String get profileCountry => 'País';

  @override
  String get profileCity => 'Cidade';

  @override
  String get profileOccupation => 'Ocupação';

  @override
  String get profileRequired => 'Este dado é obrigatório';

  @override
  String get profileSave => 'Salvar';

  @override
  String get occupationStudent => 'Estudante';

  @override
  String get occupationEmployee => 'Empregado';

  @override
  String get occupationSelfEmployed => 'Autônomo';

  @override
  String get occupationEntrepreneur => 'Empreendedor';

  @override
  String get occupationUnemployed => 'Desempregado';

  @override
  String get occupationRetired => 'Aposentado';

  @override
  String get occupationOther => 'Outra';

  @override
  String get categoriesNew => 'Nova categoria';

  @override
  String get categoriesEdit => 'Editar categoria';

  @override
  String get categoriesExpenses => 'Despesas';

  @override
  String get categoriesIncomes => 'Receitas';

  @override
  String get categoriesExpense => 'Despesa';

  @override
  String get categoriesIncome => 'Receita';

  @override
  String get categoriesName => 'Nome';

  @override
  String get categoriesIcon => 'Ícone';

  @override
  String get categoriesColor => 'Cor';

  @override
  String get categoriesDelete => 'Excluir categoria';

  @override
  String categoriesDeleteTitle(String name) {
    return 'Excluir $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Suas transações não se perdem: ficam como \"Sem categoria\".';

  @override
  String get categoriesErrorNameTaken =>
      'Você já tem uma categoria com esse nome';

  @override
  String get categoriesErrorTypeInUse =>
      'Ela já tem transações: não pode passar de despesa para receita nem o contrário';

  @override
  String get categoriesErrorInUse =>
      'Uma despesa ou receita fixa usa esta categoria. Troque a categoria dela e tente novamente';

  @override
  String get settingsDeleteAccount => 'Excluir conta';

  @override
  String get deleteAccountTitle => 'Excluir conta';

  @override
  String get deleteAccountLead =>
      'Sua conta e todos os seus dados (contas, transações, metas e configurações) serão excluídos em 30 dias.';

  @override
  String get deleteAccountCancelHint =>
      'Se você entrar de novo antes dessa data, a exclusão é cancelada.';

  @override
  String get deleteAccountSessions =>
      'A sessão é encerrada em todos os seus dispositivos.';

  @override
  String get deleteAccountPasswordLabel => 'Confirme com sua senha';

  @override
  String get deleteAccountConfirm => 'Excluir minha conta';

  @override
  String get deleteAccountOr => 'ou confirme com';

  @override
  String get deleteAccountGoogleSemantics => 'Confirmar com Google';

  @override
  String get deleteAccountAppleSemantics => 'Confirmar com Apple';

  @override
  String get deleteAccountWrongPassword => 'A senha não confere';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Sua conta será excluída em $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Se mudar de ideia, entre antes dessa data e a exclusão é cancelada.';

  @override
  String get deleteAccountDoneOk => 'Entendi';

  @override
  String get forecastTitle => 'Forecast';

  @override
  String get forecastHorizons => 'Horizonte';

  @override
  String forecastDays(int days) {
    return '$days d';
  }

  @override
  String forecastDaysLong(int days) {
    return '$days dias';
  }

  @override
  String get forecastToday => 'Hoje';

  @override
  String forecastOnDate(String date) {
    return 'Em $date você terá';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs hoje';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Saldo projetado: hoje $today, $d30 em 30 dias, $d60 em 60 e $d90 em 90';
  }

  @override
  String get forecastAssumptionsTitle => 'DE ONDE VEM';

  @override
  String get forecastEvery30 => 'A CADA 30 DIAS';

  @override
  String get forecastRowBalance => 'Você tem hoje';

  @override
  String get forecastRowBalanceSub => 'Saldo das suas contas';

  @override
  String get forecastRowIncome => 'Receitas fixas';

  @override
  String get forecastRowIncomeSub => 'As que vencem nos próximos 30 dias';

  @override
  String get forecastRowExpenses => 'Pagamentos fixos';

  @override
  String get forecastRowExpensesSub => 'Os que vencem nos próximos 30 dias';

  @override
  String get forecastRowGoals => 'Metas';

  @override
  String get forecastRowGoalsSub => 'O que você separa a cada mês';

  @override
  String get forecastRowVariable => 'Dia a dia';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Média dos seus últimos $count meses',
      one: 'Média do seu último mês',
      zero: 'O mês até agora, projetado para 30 dias',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Estimativa com suas médias · não é uma recomendação';

  @override
  String forecastGoesNegative(String date) {
    return 'Nesse ritmo, seu saldo ficaria negativo por volta de $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Você ainda tem pouco histórico: a estimativa melhora com mais transações.';

  @override
  String get forecastNoAccounts =>
      'Adicione uma conta para ver como vai ficar o seu saldo.';

  @override
  String mapForecastTitle(String date) {
    return 'Em 30 dias · $date';
  }

  @override
  String get mapForecastToday => 'Você tem hoje';

  @override
  String get mapForecastIncome => 'Vai entrar';

  @override
  String get mapForecastExpenses => 'Pagamentos fixos';

  @override
  String get mapForecastOpen => 'Abrir Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Período';

  @override
  String get whatIfPeriodMonth => 'Mês';

  @override
  String get whatIfPeriodSemiMonthly => 'Quinzena';

  @override
  String get whatIfPeriodWeekly => 'Semana';

  @override
  String get whatIfCurrency => 'Moeda';

  @override
  String get whatIfSource => 'De onde sai?';

  @override
  String get whatIfAllAccounts => 'Todas as contas';

  @override
  String get whatIfTotal => 'Total do período';

  @override
  String whatIfRange(String start, String end) {
    return 'De $start a $end';
  }

  @override
  String get whatIfGeneral => 'Como você está no geral';

  @override
  String whatIfToday(String amount) {
    return 'Hoje $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs real';
  }

  @override
  String get whatIfReset => 'Restaurar';

  @override
  String get whatIfExpensesTitle => 'Despesas';

  @override
  String get whatIfIncomeTitle => 'Receitas';

  @override
  String get whatIfOtherExpenses => 'Outras despesas';

  @override
  String get whatIfOtherIncome => 'Outras receitas';

  @override
  String get whatIfNoCategory => 'Sem categoria';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você chega em $count meses',
      one: 'Você chega em 1 mês',
      zero: 'Você já chegou',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Nunca';

  @override
  String get whatIfNothingSaved =>
      'Nada é salvo: é uma estimativa, não um conselho.';

  @override
  String whatIfAmountOf(String name) {
    return 'Valor de $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'O que muda';

  @override
  String get whatIfKindIncome => 'Receita';

  @override
  String get whatIfKindExpense => 'Despesa fixa';

  @override
  String get whatIfKindGoal => 'Aporte na meta';

  @override
  String get whatIfKindSavings => 'Economia';

  @override
  String get whatIfIncomeUp => 'Aumenta';

  @override
  String get whatIfIncomeDown => 'Diminui';

  @override
  String get whatIfExpenseAdd => 'Adicionar';

  @override
  String get whatIfExpenseRemove => 'Remover';

  @override
  String get whatIfAmountMonthly => 'Quanto por mês?';

  @override
  String get whatIfAmountGoal => 'Novo aporte por mês';

  @override
  String get whatIfAmountSavings => 'Nova economia do período';

  @override
  String get whatIfGoalPick => 'Meta';

  @override
  String get whatIfNoGoals => 'Você não tem metas ativas nesta moeda';

  @override
  String whatIfChangeNumber(int number) {
    return 'Mudança $number';
  }

  @override
  String get whatIfSecond => 'Segunda mudança';

  @override
  String get whatIfRemove => 'Remover esta mudança';

  @override
  String get whatIfSimulate => 'Simular';

  @override
  String get whatIfEmpty =>
      'Escolha o que muda e toque em Simular para ver seu Safe to Spend, seu saldo e suas metas antes e depois. Nada é salvo.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'O Safe to Spend passa de $before para $after';
  }

  @override
  String get whatIfBefore => 'Antes';

  @override
  String get whatIfAfter => 'Com as mudanças';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo em 30, 60 e 90 dias. Antes: $before. Com as mudanças: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Suas metas';

  @override
  String whatIfGoalSame(String month) {
    return '$month · igual';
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
      other: 'Atrasa $count meses',
      one: 'Atrasa 1 mês',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adianta $count meses',
      one: 'Adianta 1 mês',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Com essas mudanças, seu saldo ficaria negativo por volta de $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Premissas: período de $start a $end e economia de $before por mês ($after com as mudanças). É uma estimativa, não um conselho.';
  }

  @override
  String get whatIfErrorGoal =>
      'Essa meta não está mais disponível: escolha outra';

  @override
  String get menuTitle => 'Todas as telas';

  @override
  String get menuOpen => 'Todas as telas';

  @override
  String get menuSectionToday => 'Seu dinheiro hoje';

  @override
  String get menuSectionMoney => 'Contas e transações';

  @override
  String get menuSectionPlans => 'Metas e cenários';

  @override
  String get menuSectionAccount => 'Sua conta';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nova conta';

  @override
  String get menuIncome => 'Receitas fixas';

  @override
  String get menuFixedExpenses => 'Despesas fixas';

  @override
  String get menuSoon => 'Em breve';

  @override
  String menuSoonSemantics(String name) {
    return '$name, em breve';
  }

  @override
  String get movementsSearch => 'Buscar';

  @override
  String get movementsFilters => 'Filtros';

  @override
  String get movementsClear => 'Limpar';

  @override
  String get movementsDates => 'Data';

  @override
  String get movementsDatesAll => 'Tudo';

  @override
  String get movementsThisMonth => 'Este mês';

  @override
  String get movementsLastMonth => 'Mês passado';

  @override
  String get movementsRange => 'Intervalo';

  @override
  String get movementsCategory => 'Categoria';

  @override
  String get movementsAccount => 'Conta';

  @override
  String get movementsAllCategories => 'Todas';

  @override
  String get movementsShow => 'Ver transações';

  @override
  String get movementsThisWeek => 'Esta semana';

  @override
  String get movementsLastWeek => 'Semana passada';

  @override
  String get movementsThisHalf => 'Esta quinzena';

  @override
  String get movementsLastHalf => 'Quinzena passada';

  @override
  String get movementsThisPeriod => 'Este período';

  @override
  String get movementsLastPeriod => 'Período anterior';

  @override
  String get budgetsTitle => 'Orçamentos';

  @override
  String get budgetsNew => 'Novo orçamento';

  @override
  String get budgetsNewTitle => 'Novo orçamento';

  @override
  String get budgetsEditTitle => 'Editar orçamento';

  @override
  String get budgetsEmpty =>
      'Você ainda não tem orçamentos. Defina um limite mensal para uma categoria e acompanhe o ritmo dos seus gastos.';

  @override
  String get budgetsNotFound => 'Não encontramos este orçamento.';

  @override
  String get budgetsCategory => 'Categoria';

  @override
  String get budgetsNoFreeCategory =>
      'Todas as suas categorias de despesa já têm orçamento nesta moeda.';

  @override
  String get budgetsErrorCategory => 'Escolha uma categoria de despesa';

  @override
  String get budgetsLimit => 'Limite mensal';

  @override
  String get budgetsRepeats => 'Repete todo mês';

  @override
  String get budgetsAlerts => 'Aviso em 80 % e 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'Não altera o seu Safe to Spend. O que você não gastar não passa para o mês seguinte.';

  @override
  String get budgetsCreate => 'Criar orçamento';

  @override
  String get budgetsSave => 'Salvar alterações';

  @override
  String get budgetsDelete => 'Excluir orçamento';

  @override
  String budgetsDeleteTitle(String category) {
    return 'Excluir o orçamento de $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Suas despesas não mudam; você só deixa de ver o limite e o ritmo.';

  @override
  String get budgetsErrorPlanLimit => 'Seu plano não permite mais orçamentos';

  @override
  String get budgetsErrorExists =>
      'Essa categoria já tem um orçamento nesta moeda';

  @override
  String get budgetsPaceOnTrack => 'No ritmo';

  @override
  String get budgetsPaceABitFast => 'Um pouco rápido';

  @override
  String get budgetsPaceTooFast => 'Rápido demais';

  @override
  String get budgetsOverspent => 'Passou do limite';

  @override
  String get budgetsPaceTooEarly =>
      'O ritmo aparece a partir do quarto dia do mês.';

  @override
  String get budgetsProjection => 'Fim do mês ≈';

  @override
  String get budgetsProjectionLead => 'Nesse ritmo, você fecharia o mês em';

  @override
  String get budgetsLeft => 'Restam';

  @override
  String get budgetsOverBy => 'Passou do limite em';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Mês: dia $day de $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Mês em $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Cada orçamento volta a zero no início do mês.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % usado; o mês está em $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Seu gasto e a projeção para o fim do mês, ao lado do ritmo ideal até o limite';

  @override
  String get budgetsChartSpent => 'Seu gasto';

  @override
  String get budgetsChartIdeal => 'Ritmo ideal';

  @override
  String get placeholderBudgetsTitle => 'Orçamentos';

  @override
  String goalsForecast(String name, String month) {
    return 'No ritmo atual, você alcança $name em $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Atrasada: no ritmo atual, você a alcança em $month.';
  }

  @override
  String get goalsForecastNone =>
      'Faça um aporte para estimar quando você vai alcançá-la.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'por semana',
      'semi_monthly': 'por quinzena',
      'other': 'por mês',
    });
    return 'Para chegar na sua data, aporte $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'Nesse ritmo, a data fica muito longe. Aporte mais para estimar.';

  @override
  String get goalsReached => 'Você conseguiu!';

  @override
  String get goalsEstimated => 'Estimada';

  @override
  String get goalsLeft => 'Faltam';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mês',
      zero: 'Este mês',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Transferir';

  @override
  String get transferFrom => 'De';

  @override
  String get transferTo => 'Para';

  @override
  String transferNoDestination(String currency) {
    return 'Você não tem outra conta em $currency';
  }

  @override
  String get transferNote =>
      'Só entre contas da mesma moeda. Não altera o seu Safe to Spend.';

  @override
  String get transferSave => 'Transferir';

  @override
  String get transferSaved => 'Transferência registrada';

  @override
  String get transferErrorCurrency =>
      'As duas contas precisam estar na mesma moeda';

  @override
  String get transferErrorAccount =>
      'Uma das contas não existe mais. Escolha outra.';

  @override
  String get recurringIncomeTitle => 'Receitas fixas';

  @override
  String get recurringExpenseTitle => 'Despesas fixas';

  @override
  String get recurringNewIncome => 'Nova receita fixa';

  @override
  String get recurringNewExpense => 'Nova despesa fixa';

  @override
  String get recurringEditTitle => 'Editar';

  @override
  String get recurringIncomeEmpty =>
      'Você ainda não tem receitas fixas. Adicione seu salário para o Safe to Spend saber quando ele entra.';

  @override
  String get recurringExpenseEmpty =>
      'Você ainda não tem despesas fixas. Adicione o aluguel, as contas da casa ou as assinaturas.';

  @override
  String get recurringWeekly => 'Toda semana';

  @override
  String get recurringBiweekly => 'A cada duas semanas';

  @override
  String get recurringMonthly => 'Todo mês';

  @override
  String get recurringYearly => 'Todo ano';

  @override
  String recurringNextDue(String date) {
    return 'Próximo: $date';
  }

  @override
  String get recurringMarkPaid => 'Marcar como pago';

  @override
  String get recurringMarkReceived => 'Marcar como recebido';

  @override
  String get recurringPayBody =>
      'É registrado hoje, com o valor, na conta que você escolher, e passa para o próximo vencimento.';

  @override
  String get recurringPayConfirm => 'Registrar';

  @override
  String get recurringPaid => 'Registrado';

  @override
  String get recurringSkip => 'Já paguei por fora';

  @override
  String get recurringSkipIncome => 'Já recebi por fora';

  @override
  String get recurringSkipped => 'Passou para o próximo vencimento';

  @override
  String get recurringDescription => 'O que é?';

  @override
  String get recurringIncomeHint => 'Salário';

  @override
  String get recurringExpenseHint => 'Aluguel';

  @override
  String get recurringAccount => 'Conta';

  @override
  String get recurringAmount => 'Valor';

  @override
  String get recurringFrequency => 'Repete';

  @override
  String get recurringStart => 'Primeiro vencimento';

  @override
  String get recurringErrorDescription => 'Diga o que é';

  @override
  String get recurringErrorCategory => 'Escolha uma categoria';

  @override
  String get recurringSafeToSpendNote =>
      'O Safe to Spend desconta este valor enquanto ele estiver pendente no período. A moeda é a da conta.';

  @override
  String get recurringCreate => 'Salvar';

  @override
  String get recurringDelete => 'Desativar';

  @override
  String recurringDeleteTitle(String name) {
    return 'Desativar $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Deixa de vencer. As transações que ele já registrou continuam.';

  @override
  String get recurringErrorPlanLimit =>
      'Seu plano não permite mais recorrentes';

  @override
  String get recurringNotFound => 'Não encontramos este recorrente.';

  @override
  String get moneySettingsTitle => 'Moeda e economia';

  @override
  String get moneySettingsMain => 'Moeda principal';

  @override
  String get moneySettingsMainHint =>
      'É a que o Map e os relatórios mostram primeiro. Você a escolhe entre Minhas moedas.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return 'Usar $code como moeda principal?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Seus valores não mudam: só muda a moeda que você vê primeiro.';

  @override
  String get moneySettingsChange => 'Trocar';

  @override
  String get moneySettingsMine => 'Minhas moedas';

  @override
  String get moneySettingsAdd => 'Adicionar moeda';

  @override
  String moneySettingsRemove(String code) {
    return 'Remover $code';
  }

  @override
  String get moneySettingsLockedMain => 'É a sua moeda principal';

  @override
  String get moneySettingsLockedAccounts => 'Tem contas ativas';

  @override
  String get moneySettingsSavings => 'Economia planejada';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'O que você separa a cada período, em $code. O Safe to Spend desconta esse valor; 0 se você não separa nada.';
  }

  @override
  String get moneySettingsSaved => 'Salvo';

  @override
  String get moneySettingsErrorInUse =>
      'Não dá para remover: é a principal ou tem contas ativas';

  @override
  String get noticesSettingsTitle => 'Notificações';

  @override
  String get noticeMoneyStory => 'Money Story mensal';

  @override
  String get noticeRecurring => 'Próximos pagamentos';

  @override
  String get noticeGoalMilestone => 'Marcos das metas';

  @override
  String get noticeGoalAchieved => 'Meta concluída';

  @override
  String get noticeBudgetThreshold => 'Orçamento em 80 %';

  @override
  String get noticeBudgetExceeded => 'Orçamento ultrapassado';

  @override
  String get noticeSecurity => 'Segurança da sua conta';

  @override
  String get noticeAlwaysOn => 'Sempre ativado';

  @override
  String get noticeSaveError =>
      'Não foi possível salvar a alteração. Tente novamente.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count não lidas',
      one: '1 não lida',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Tudo lido';

  @override
  String get inboxMarkRead => 'Marcar tudo como lido';

  @override
  String get inboxMarkError =>
      'Não foi possível marcar como lidas. Tente novamente.';

  @override
  String get inboxSettings => 'Configurar notificações';

  @override
  String get inboxEmpty =>
      'Você ainda não tem notificações. Aqui você vai ver suas metas, orçamentos e os próximos pagamentos.';

  @override
  String get inboxMore => 'Ver notificações anteriores';

  @override
  String get inboxUnreadLabel => 'Não lidas';

  @override
  String get inboxToday => 'Hoje';

  @override
  String get inboxYesterday => 'Ontem';

  @override
  String get voiceTitle => 'Registro por voz';

  @override
  String get voiceDictate => 'Ditar';

  @override
  String get voiceStop => 'Parar';

  @override
  String get voiceHint =>
      'Toque no microfone e diga sua despesa ou receita, por exemplo: “Almoço 35 no Visa”.';

  @override
  String get voiceListening => 'Ouvindo… toque para parar (até 60 segundos).';

  @override
  String get voiceProcessing => 'Entendendo o que você disse…';

  @override
  String get voiceCancel => 'Cancelar';

  @override
  String get voiceWriteLabel => 'Ou escreva';

  @override
  String get voiceWriteHint => 'Táxi 20 em dinheiro';

  @override
  String get voiceSend => 'Enviar';

  @override
  String get voicePrivacy =>
      'O áudio não é guardado · seus saldos não vão para a IA';

  @override
  String get voiceConfirmTitle => 'Revise e confirme';

  @override
  String get voiceCategory => 'Categoria';

  @override
  String get voiceAccount => 'Conta';

  @override
  String get voiceDate => 'Data';

  @override
  String get voiceToday => 'Hoje';

  @override
  String get voiceMissing => 'Falta';

  @override
  String get voiceMissingAmount => 'Falta o valor';

  @override
  String voiceNoAccountIn(String currency) {
    return 'Você não tem uma conta em $currency. Criar uma ou registrar em outra conta?';
  }

  @override
  String get voiceCreateAccount => 'Criar uma conta';

  @override
  String get voiceOtherAccount => 'Registrar em outra conta';

  @override
  String get voiceCorrect => 'Corrigir';

  @override
  String get voiceConfirm => 'Confirmar';

  @override
  String get voiceErrorMic =>
      'Para ditar, permita o microfone nas configurações do celular.';

  @override
  String get voiceErrorFailed =>
      'Não conseguimos entender o que você disse. Tente de novo ou escreva.';

  @override
  String get voiceErrorPlanLimit =>
      'Você já usou os ditados do seu plano este mês.';

  @override
  String get voiceErrorAudio =>
      'Não foi possível enviar o áudio. Grave de novo, com até 60 segundos.';

  @override
  String get voiceErrorQueue =>
      'O registro por voz não está disponível agora. Tente novamente daqui a pouco.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used de $limit ditados usados este mês';
  }

  @override
  String voiceListHint(int count) {
    return 'Sua frase tinha $count transações. Toque em uma para corrigi-la.';
  }

  @override
  String voiceConfirmAll(int count) {
    return 'Confirmar $count';
  }

  @override
  String voiceSavedAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transações registradas',
      one: 'Transação registrada',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plano';

  @override
  String get plansTitle => 'Planos';

  @override
  String get plansClose => 'Fechar';

  @override
  String get plansBilling => 'Como pagar';

  @override
  String get plansMonthly => 'Mensal';

  @override
  String get plansYearly => 'Anual';

  @override
  String get plansFree => 'Grátis';

  @override
  String get plansPerMonth => 'por mês';

  @override
  String get plansPerYear => 'por ano';

  @override
  String plansSaving(String pct) {
    return 'Economize $pct %';
  }

  @override
  String get plansUnlimited => 'Sem limite';

  @override
  String get plansCash => 'Dinheiro';

  @override
  String get plansIncluded => 'Incluído';

  @override
  String get plansNotIncluded => 'Não incluído';

  @override
  String get plansCurrent => 'Seu plano';

  @override
  String plansYourPlan(String name) {
    return 'Seu plano: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used de $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Você chegou ao limite do seu plano em: $features';
  }

  @override
  String get plansFeature => 'O que inclui';

  @override
  String plansChoose(String name) {
    return 'Escolher $name';
  }

  @override
  String get plansSoon =>
      'Em breve você vai poder pagar um plano pelo app. Por enquanto, todos usam o plano Grátis.';

  @override
  String get plansKeepFree => 'Continuar no Grátis';

  @override
  String get plansStatusTrial => 'Em teste';

  @override
  String get plansStatusGrace => 'Confira seu pagamento';

  @override
  String get plansStatusOnHold =>
      'Pagamento pendente: você está com os limites do plano Grátis';

  @override
  String categoriesMore(int count) {
    return 'Mais ($count)';
  }

  @override
  String get categoriesFewer => 'Menos';

  @override
  String get statusNotFoundCode => 'Erro 404';

  @override
  String get statusNotFoundTitle => 'Esta tela não existe';

  @override
  String get statusNotFoundBody =>
      'O link pode estar errado ou a tela pode ter mudado de lugar.';

  @override
  String get statusNotFoundHome => 'Ir para o Map';

  @override
  String get planLimitTitle => 'Você chegou ao limite do seu plano';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used de $limit. Mude de plano para ter mais.';
  }

  @override
  String get planLimitSeePlans => 'Ver planos';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Restam $left de $limit este mês';
  }

  @override
  String plansChanged(String name) {
    return 'Pronto: agora você está no plano $name';
  }

  @override
  String get plansNoCharge =>
      'Sem cobrança por enquanto: a mudança é imediata e você pode voltar quando quiser.';

  @override
  String plansChooseFree(String name) {
    return 'Voltar para $name';
  }

  @override
  String get plansChangeError =>
      'Não conseguimos mudar seu plano. Tente novamente.';

  @override
  String get plansDowngradeNote =>
      'Se você mudar para um plano menor, nada é excluído: o que você já tem continua, mas não poderá criar mais até ficar dentro do limite.';

  @override
  String get recurringCurrency => 'Moeda';

  @override
  String get recurringPayWith => 'Com qual conta você paga?';

  @override
  String get recurringPayPickAccount => 'Escolha com qual conta você paga';

  @override
  String get errorAccountInsufficient => 'A conta não tem saldo suficiente';

  @override
  String get goalsErrorNameTaken => 'Você já tem uma meta com esse nome';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notificações não lidas',
      one: '1 notificação não lida',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Vence em $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Você tem $count pagamentos para hoje',
      one: 'Você tem um pagamento para hoje',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint =>
      'Pague agora e escolha com qual conta: dinheiro ou cartão.';

  @override
  String get mapDuePay => 'Pagar';

  @override
  String get mapForecastVariable =>
      'Também desconta seus gastos do dia a dia, por mês:';

  @override
  String get voiceNotInPlanTitle =>
      'O registro por voz faz parte dos planos pagos';

  @override
  String get voiceNotInPlanBody =>
      'Com Premium, você dita suas despesas e receitas e o MoneyMap registra tudo para você.';

  @override
  String get categoriesErrorEmoji =>
      'O nome da categoria não leva emojis: o ícone já a identifica';

  @override
  String recurringOverdue(String date) {
    return 'Venceu em $date';
  }

  @override
  String get recurringDueToday => 'Vence hoje';

  @override
  String recurringDueOn(String date) {
    return 'Vence em $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Paga-se depois do de $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Você já tem um igual: mesmo nome, valor e frequência';

  @override
  String get onboardingCardBalanceRequired =>
      'Digite o saldo do cartão, mesmo que seja 0';

  @override
  String mapThisMonth(String month) {
    return '$month · este mês';
  }

  @override
  String get mapPastMonthNote =>
      'O que entrou, saiu e você guardou naquele mês. Safe to Spend e A pagar são só do mês atual.';

  @override
  String get mapPastMonthBalance => 'Saldo no fechamento';

  @override
  String mapPastMonthMovements(String month) {
    return 'Ver as transações de $month';
  }

  @override
  String get mapBackToNow => 'Voltar para este mês';

  @override
  String get receiptTitle => 'Comprovante';

  @override
  String get receiptAttach => 'Anexar foto do comprovante';

  @override
  String get receiptCamera => 'Tirar uma foto';

  @override
  String get receiptGallery => 'Escolher da galeria';

  @override
  String get receiptReplace => 'Trocar foto';

  @override
  String get receiptRemove => 'Remover';

  @override
  String get receiptAttached => 'Comprovante salvo';

  @override
  String get receiptRemoved => 'Comprovante removido';

  @override
  String get receiptLoadError =>
      'Não conseguimos carregar a foto. Toque para tentar de novo.';

  @override
  String get receiptErrorInvalid =>
      'A foto precisa ser JPEG, PNG ou WebP, de até 5 MB';

  @override
  String get receiptSemantics =>
      'Foto do comprovante. Toque para vê-la em tamanho real.';

  @override
  String get quickAddNeedBoth =>
      'Digite o valor e escolha uma categoria para salvar';

  @override
  String get quickAddNeedAmount => 'Digite o valor para salvar';

  @override
  String get quickAddNeedCategory => 'Escolha uma categoria para salvar';

  @override
  String get receiptAttachOptional => 'Anexar comprovante';

  @override
  String get receiptOptional => 'Opcional';

  @override
  String get receiptAttachedLabel => 'Comprovante anexado';

  @override
  String get receiptReminderTitle => 'Salvar sem comprovante?';

  @override
  String get receiptReminderBody =>
      'Recomendamos enviar a foto do cupom ou da nota fiscal: assim você tem o comprovante de cada despesa. Você pode anexá-la agora ou depois, pela despesa.';

  @override
  String get receiptReminderSkip => 'Salvar sem comprovante';

  @override
  String get receiptReminderAttach => 'Anexar comprovante';

  @override
  String get receiptReminderDontShow => 'Não mostrar de novo';

  @override
  String get agendaErrorNotFound =>
      'O evento não foi encontrado ou foi excluído.';

  @override
  String get agendaErrorValidation => 'Os dados do evento não são válidos.';

  @override
  String get agendaLoadError => 'Não foi possível carregar a atividade.';

  @override
  String get agendaFormLoadError => 'Não foi possível carregar o evento.';

  @override
  String get agendaEventNotFound => 'Evento não encontrado';

  @override
  String get agendaDetailTitle => 'Detalhes da atividade';

  @override
  String get agendaNewTitle => 'Nova atividade';

  @override
  String get agendaEditTitle => 'Editar atividade';

  @override
  String get agendaSettingsTitle => 'Configurações da agenda';

  @override
  String get agendaSync => 'Sincronização';

  @override
  String get agendaSettingsTooltip => 'Configurações';

  @override
  String get agendaFilters => 'Filtros';

  @override
  String get agendaCreate => 'Criar atividade';

  @override
  String get agendaSaveChanges => 'Salvar alterações';

  @override
  String get agendaSaving => 'Salvando...';

  @override
  String get agendaDelete => 'Excluir';

  @override
  String get agendaEdit => 'Editar';

  @override
  String get agendaCancel => 'Cancelar';

  @override
  String get agendaSeeAll => 'Ver todos';

  @override
  String get agendaApplyFilters => 'Aplicar filtros';

  @override
  String get agendaClearFilters => 'Limpar';

  @override
  String get agendaViewList => 'Lista';

  @override
  String get agendaViewCalendar => 'Calendário';

  @override
  String get agendaViewDay => 'Dia';

  @override
  String get agendaFilterAll => 'Todos';

  @override
  String get agendaFilterActivities => 'Atividades';

  @override
  String get agendaFilterPayments => 'Pagamentos';

  @override
  String get agendaBackToCalendar => 'Voltar ao calendário';

  @override
  String get agendaEmptyTitle => 'Nenhum evento agendado';

  @override
  String get agendaEmptyBody =>
      'Toque em \"+\" para criar uma nova atividade ou lembrete.';

  @override
  String get agendaPaymentsSection => 'Pagamentos fixos agendados';

  @override
  String get agendaToday => 'Hoje';

  @override
  String get agendaTomorrow => 'Amanhã';

  @override
  String agendaNextDue(String date) {
    return 'Próximo vencimento: $date';
  }

  @override
  String get agendaPayment => 'Pagamento';

  @override
  String get agendaUpcomingEvents => 'Próximos eventos';

  @override
  String get agendaNoUpcomingEvents => 'Nenhum evento próximo.';

  @override
  String get agendaFieldDate => 'Data';

  @override
  String get agendaFieldSchedule => 'Horário';

  @override
  String get agendaFieldRecurrence => 'Repetição';

  @override
  String get agendaFieldDescription => 'Descrição';

  @override
  String get agendaFieldFrom => 'De';

  @override
  String get agendaFieldUntil => 'Até';

  @override
  String get agendaTitleLabel => 'Título *';

  @override
  String get agendaTitleHint => 'Ex.: treinamento, reunião com cliente';

  @override
  String get agendaTitleRequired => 'O título é obrigatório';

  @override
  String get agendaTitleMaxLength => 'Máximo de 120 caracteres';

  @override
  String get agendaDescriptionLabel => 'Descrição (opcional)';

  @override
  String get agendaDescriptionHint => 'Adicione notas ou detalhes...';

  @override
  String get agendaActivityTypeLabel => 'Tipo de atividade';

  @override
  String get agendaRepeatLabel => 'Repetir (opcional)';

  @override
  String get agendaSchedulePayment => 'Agendar pagamento';

  @override
  String get agendaRecurrenceNone => 'Não repete';

  @override
  String get agendaRecurrenceWeekly => 'Toda semana';

  @override
  String get agendaRecurrenceMonthly => 'Todo mês';

  @override
  String get agendaRecurrenceYearly => 'Todo ano';

  @override
  String get agendaReminderNone => 'Sem lembrete';

  @override
  String get agendaReminderAtEvent => 'No momento do evento';

  @override
  String agendaReminderMinutes(int minutes) {
    return '$minutes minutos antes';
  }

  @override
  String get agendaReminderHour => '1 hora antes';

  @override
  String agendaReminderHours(int hours) {
    return '$hours horas antes';
  }

  @override
  String get agendaReminderDay => '1 dia antes';

  @override
  String get agendaSport => 'Esporte';

  @override
  String get agendaStudy => 'Estudo';

  @override
  String get agendaWork => 'Trabalho';

  @override
  String get agendaMeeting => 'Reunião';

  @override
  String get agendaAppointment => 'Compromisso';

  @override
  String get agendaPersonal => 'Pessoal';

  @override
  String get agendaOther => 'Outro';

  @override
  String get agendaDeleteTitle => 'Excluir esta atividade?';

  @override
  String agendaDeleteBody(String title) {
    return 'Esta ação não pode ser desfeita. Todas as ocorrências futuras de \"$title\" serão excluídas.';
  }

  @override
  String get agendaExternalCalendar => 'Calendário externo';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Em breve';

  @override
  String get agendaRemindersSection => 'Lembretes';

  @override
  String get agendaRemindersTitle => 'Lembretes de atividades';

  @override
  String get agendaRemindersLead =>
      'Receba avisos antes de suas atividades começarem';

  @override
  String get agendaLeadTime => 'Tempo de antecedência';

  @override
  String get agendaDefaultView => 'Visualização padrão';

  @override
  String get agendaViewListDay => 'Lista agrupada por dia';

  @override
  String get agendaViewCalendarMonth => 'Calendário mensal';

  @override
  String get agendaSyncConnect => 'Conecte seu calendário';

  @override
  String get agendaSyncBody =>
      'Sincronize seus eventos com calendários externos para ver suas atividades e finanças em um só lugar.';

  @override
  String get agendaSyncPhase2 => 'Integração em desenvolvimento (Fase 2)';

  @override
  String get agendaActivity => 'Atividade';

  @override
  String get agendaReminder => 'Lembrete';

  @override
  String get agendaCalendars => 'Calendários';

  @override
  String get agendaMyCalendar => 'Meu calendário';

  @override
  String get agendaErrorNetwork => 'Verifique sua conexão e tente novamente';
}
