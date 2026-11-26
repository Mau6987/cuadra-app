// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'MoneyMap';

  @override
  String get appTagline => 'Your money. Mapped.';

  @override
  String get commonBack => 'Volver';

  @override
  String get commonComingSoon => 'Disponible pronto';

  @override
  String get moneyHidden => '•••';

  @override
  String get moneyHiddenAmount => 'Monto oculto';

  @override
  String get demoBanner => 'DEMO';

  @override
  String get errorNetwork => 'Sin conexión';

  @override
  String get errorUnknown => 'Algo salió mal. Intenta de nuevo.';

  @override
  String get sessionExpired => 'Tu sesión terminó. Inicia sesión de nuevo';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerEmailTitle => 'Tu correo';

  @override
  String get registerEmailSubtitle => 'Te enviaremos un link para verificarlo';

  @override
  String get registerEmailInvalid => 'Revisa el correo, falta algo';

  @override
  String get registerEmailTaken => 'Este correo ya tiene una cuenta';

  @override
  String get registerEmailTakenTitle => 'Ya tienes cuenta';

  @override
  String get registerEmailTakenBody => 'Entra con tu contraseña';

  @override
  String get registerForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get registerSendLink => 'Enviar link';

  @override
  String get verifyEmailTitle => 'Revisa tu correo';

  @override
  String verifyEmailExpiresIn(int minutes) {
    return 'El link vence en $minutes min';
  }

  @override
  String get verifyEmailTapLink => 'Toca el link que te enviamos';

  @override
  String get verifyEmailContinue => 'Ya verifiqué · Continuar';

  @override
  String get verifyEmailResend => 'Reenviar link';

  @override
  String verifyEmailResendIn(String time) {
    return 'Reenviar en $time';
  }

  @override
  String get verifyEmailResent => 'Link reenviado';

  @override
  String get verifyEmailChange => 'Cambiar correo';

  @override
  String get verifyEmailNotSeenTitle => 'Aún no lo vemos';

  @override
  String get verifyEmailNotSeenBody => 'Abre el link desde tu correo';

  @override
  String get verifyEmailExpiredTitle => 'El link expiró';

  @override
  String get verifyEmailExpiredBody => 'Dura 5 minutos. Pide otro.';

  @override
  String get verifyEmailSendNew => 'Enviar nuevo link';

  @override
  String get verifyEmailVerifiedTitle => 'Correo verificado';

  @override
  String get verifyEmailVerifiedBody => 'Ya puedes crear tu cuenta';

  @override
  String get verifyEmailVerifiedContinue => 'Continuar';

  @override
  String get verifyEmailRestart => 'Vuelve a verificar tu correo';

  @override
  String get detailsTitle => 'Tus datos';

  @override
  String get resetEmailTitle => '¿Olvidaste tu contraseña?';

  @override
  String get resetEmailSubtitle =>
      'Escribe tu correo y te enviamos un código de 6 dígitos para crear una nueva';

  @override
  String get resetBackToLogin => 'Volver a iniciar sesión';

  @override
  String resetExpiresIn(int minutes) {
    return 'Si tu correo tiene una cuenta, te enviaremos un código de 6 dígitos. Vence en $minutes min';
  }

  @override
  String get resetSendCode => 'Enviar código';

  @override
  String get resetCodeLabel => 'Código de 6 dígitos';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeInvalid =>
      'El código no coincide o ya venció. Pídelo de nuevo';

  @override
  String get resetVerifyCode => 'Verificar código';

  @override
  String get resetResendCode => 'Reenviar código';

  @override
  String get resetCodeResent => 'Código reenviado';

  @override
  String get resetDemoCode => 'Modo demo: el código es 123456';

  @override
  String get resetNewTitle => 'Crea tu nueva contraseña';

  @override
  String get resetNewSubtitle =>
      'Al guardarla, se cerrará tu sesión en los otros dispositivos';

  @override
  String get resetNewPasswordLabel => 'Nueva contraseña';

  @override
  String get resetSave => 'Guardar contraseña';

  @override
  String get resetDoneTitle => 'Contraseña actualizada';

  @override
  String get resetDoneBody => 'Ya puedes entrar con tu nueva contraseña';

  @override
  String get resetSignIn => 'Iniciar sesión';

  @override
  String detailsEmailVerified(String email) {
    return '$email verificado';
  }

  @override
  String get registerFirstNameLabel => 'Nombre';

  @override
  String get registerFirstNameHint => 'Ana';

  @override
  String get registerLastNameLabel => 'Apellido';

  @override
  String get registerLastNameHint => 'Rojas';

  @override
  String get registerEmailLabel => 'Correo';

  @override
  String get registerEmailHint => 'ana@correo.com';

  @override
  String get registerPasswordLabel => 'Contraseña';

  @override
  String get registerPasswordConfirmLabel => 'Confirmar contraseña';

  @override
  String get registerPasswordsMatch => 'Las contraseñas coinciden';

  @override
  String get registerPasswordsDontMatch => 'No coinciden';

  @override
  String get passwordShow => 'Mostrar contraseña';

  @override
  String get passwordHide => 'Ocultar contraseña';

  @override
  String get registerPasswordStrengthWeak => 'Contraseña débil';

  @override
  String get registerPasswordStrengthFair => 'Contraseña aceptable';

  @override
  String get registerPasswordStrengthGood => 'Contraseña segura';

  @override
  String get registerPasswordStrengthStrong => 'Contraseña muy segura';

  @override
  String registerPasswordStrengthSemantics(String label, int level, int total) {
    return '$label, $level de $total';
  }

  @override
  String get registerTermsPrefix => 'Acepto los ';

  @override
  String get registerTermsLink => 'Términos';

  @override
  String get registerTermsMiddle => ' y la ';

  @override
  String get registerPrivacyLink => 'Privacidad';

  @override
  String get registerSubmit => 'Crear cuenta';

  @override
  String get registerHaveAccount => '¿Ya tienes cuenta? ';

  @override
  String get registerSignIn => 'Entrar';

  @override
  String get registerErrorRequired => 'Este campo es obligatorio';

  @override
  String registerErrorPasswordShort(int min) {
    return 'Usa al menos $min caracteres';
  }

  @override
  String get registerErrorTermsOutdated =>
      'Los términos cambiaron. Actualiza la app para aceptarlos';

  @override
  String get registerErrorVerificationExpired =>
      'Tu verificación venció. Pide un link nuevo';

  @override
  String get registerErrorEmailNotVerified =>
      'Aún no vemos tu correo verificado';

  @override
  String get placeholderQuickAddTitle => 'Registrar';

  @override
  String get placeholderSettingsTitle => 'Ajustes';

  @override
  String get placeholderNoticesTitle => 'Avisos';

  @override
  String get placeholderAccountsTitle => 'Cuentas';

  @override
  String get placeholderMoneyFlowTitle => 'Money Flow';

  @override
  String get navMap => 'Map';

  @override
  String get navMovements => 'Movimientos';

  @override
  String get navGoals => 'Metas';

  @override
  String get navScenarios => 'Escenarios';

  @override
  String get navAgenda => 'Agenda';

  @override
  String get navQuickAdd => 'Registrar movimiento';

  @override
  String get navMain => 'Principal';

  @override
  String get mapProfile => 'Perfil y ajustes';

  @override
  String get mapNotices => 'Avisos';

  @override
  String get mapShowAmounts => 'Mostrar montos';

  @override
  String get mapHideAmounts => 'Ocultar montos';

  @override
  String get mapCurrencies => 'Moneda';

  @override
  String get mapSafeToSpend => 'SAFE TO SPEND';

  @override
  String get mapTotal => 'total';

  @override
  String get mapIncome => 'Ingresos';

  @override
  String get mapExpenses => 'Gastos';

  @override
  String get mapPayables => 'Por pagar';

  @override
  String get mapOpenBreakdown => 'Ver de dónde sale Safe to Spend';

  @override
  String mapStatusOnTrack(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Vas bien · quedan $days días',
      one: 'Vas bien · queda 1 día',
      zero: 'Vas bien · último día',
    );
    return '$_temp0';
  }

  @override
  String mapStatusDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quedan $days días',
      one: 'Queda 1 día',
      zero: 'Último día del periodo',
    );
    return '$_temp0';
  }

  @override
  String get mapMainCurrency => 'Moneda principal';

  @override
  String get mapEstimate => 'Estimación basada en tus datos';

  @override
  String get mapNegative =>
      'Tus obligaciones del periodo superan tu saldo disponible';

  @override
  String get mapError => 'No pudimos calcular tu Safe to Spend';

  @override
  String get mapRetry => 'Reintentar';

  @override
  String get mapEmptyTitle => 'Tu mapa está vacío';

  @override
  String get mapEmptyBody => 'Agrega tu ingreso para ver cuánto puedes gastar';

  @override
  String get mapNoAmount => '—';

  @override
  String get safeToSpendTitle => 'Safe to Spend';

  @override
  String get safeToSpendBack => 'Volver';

  @override
  String get safeToSpendBalance => 'Saldo actual';

  @override
  String get safeToSpendRecurring => 'Pagos fijos';

  @override
  String get safeToSpendPlannedSavings => 'Ahorro planificado';

  @override
  String get safeToSpendGoals => 'Aportes a metas';

  @override
  String get safeToSpendFree => 'Libre';

  @override
  String get safeToSpendEditSavings => 'Editar ahorro planificado';

  @override
  String get safeToSpendDefineSavings => 'Definir';

  @override
  String get safeToSpendChart =>
      'Saldo actual menos pagos fijos pendientes, ahorro planificado y aportes a metas: lo que queda libre';

  @override
  String safeToSpendPeriod(String start, String end) {
    return 'Periodo del $start al $end';
  }

  @override
  String get mapCash => 'Efectivo';

  @override
  String get mapCard => 'Tarjeta';

  @override
  String mapCardShort(String bank, String last4) {
    return '$bank •• $last4';
  }

  @override
  String mapAccountsMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count más',
      one: '+1 más',
    );
    return '$_temp0';
  }

  @override
  String get mapAccountsSeeAll => 'Ver todas las cuentas';

  @override
  String mapAccountCash(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAccountCard(String last4, String code) {
    return 'Tarjeta •• $last4 · $code';
  }

  @override
  String get mapSetupTitle => 'Completa tu mapa';

  @override
  String mapSetupProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get mapSetupIncome => 'Agrega tu ingreso';

  @override
  String get mapSetupFixedExpenses => 'Agrega gastos fijos';

  @override
  String get mapSetupFirstExpense => 'Registra tu primer gasto';

  @override
  String get mapSetupDone => 'Hecho';

  @override
  String get mapBudgetsTitle => 'Presupuestos';

  @override
  String get mapBudgetsEmpty =>
      'Ponle un límite al mes a una categoría y mira a qué ritmo gastas.';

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
  String get mapFlowNeeds => 'Necesidades';

  @override
  String get mapFlowLifestyle => 'Estilo de vida';

  @override
  String get mapFlowGoals => 'Metas';

  @override
  String get mapFlowAvailable => 'Disponible';

  @override
  String get mapAllCurrencies => 'Todas';

  @override
  String get mapAllNote => 'Cada moneda por separado, sin sumarlas';

  @override
  String mapAllTitle(String code, String name) {
    return '$code · $name';
  }

  @override
  String mapAllMainTitle(String code, String name) {
    return '$code · $name · principal';
  }

  @override
  String get mapNoAccounts => 'Agrega una cuenta para ver cuánto puedes gastar';

  @override
  String get loginLogoLabel => 'Logo de MoneyMap';

  @override
  String get loginEmailLabel => 'Correo';

  @override
  String get loginEmailHint => 'ana@correo.com';

  @override
  String get loginPasswordLabel => 'Contraseña';

  @override
  String get loginSubmit => 'Entrar';

  @override
  String get loginOrContinueWith => 'o continúa con';

  @override
  String get loginGoogle => 'Google';

  @override
  String get loginApple => 'Apple';

  @override
  String get loginGoogleSemantics => 'Continuar con Google';

  @override
  String get loginAppleSemantics => 'Continuar con Apple';

  @override
  String get loginErrorGoogleUnavailable =>
      'No se pudo abrir Google en este teléfono';

  @override
  String get loginErrorGoogle =>
      'Google no confirmó tu cuenta. Intenta de nuevo';

  @override
  String get loginErrorAppleUnavailable =>
      'No se pudo abrir Apple en este teléfono';

  @override
  String get loginErrorApple => 'Apple no confirmó tu cuenta. Intenta de nuevo';

  @override
  String get profileTitle => 'Completa tu perfil';

  @override
  String profileEmailFrom(String email, String provider) {
    return '$email · $provider';
  }

  @override
  String profileErrorExpired(String provider) {
    return 'Pasó mucho tiempo. Vuelve a entrar con $provider';
  }

  @override
  String get profileErrorEmailRequired =>
      'Escribe tu correo para crear la cuenta';

  @override
  String get loginNewHere => '¿Nuevo aquí? ';

  @override
  String get loginCreateAccount => 'Crear cuenta';

  @override
  String get loginErrorInvalidCredentials => 'Correo o contraseña incorrectos';

  @override
  String get loginErrorRateLimited =>
      'Demasiados intentos. Espera un momento e intenta de nuevo';

  @override
  String onboardingStep(int step, int total) {
    return 'Paso $step de $total';
  }

  @override
  String get onboardingLoadError => 'No pudimos cargar tus datos';

  @override
  String get onboardingRetry => 'Reintentar';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get onboardingErrorPlanLimit =>
      'Tu plan no permite otra tarjeta. Puedes agregarla después desde Planes';

  @override
  String get onboardingErrorCurrency =>
      'Esa moneda no está disponible. Elige otra';

  @override
  String get onboardingErrorCategory =>
      'No encontramos la categoría. Puedes agregarlo después';

  @override
  String get onboardingCountryTitle => '¿En qué país vives?';

  @override
  String get onboardingCountrySubtitle =>
      'Con tu país sugerimos tu moneda y tus bancos';

  @override
  String get onboardingCountrySearch => 'Buscar país';

  @override
  String get onboardingCountryEmpty => 'No encontramos ese país';

  @override
  String get onboardingSuggestedCurrency => 'Moneda sugerida';

  @override
  String onboardingBanksCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bancos',
      one: '1 banco',
      zero: 'Sin bancos',
    );
    return '$_temp0';
  }

  @override
  String get onboardingCurrencyTitle => 'Let\'s map your money.';

  @override
  String get onboardingCurrencySubtitle => 'Elige tu moneda base';

  @override
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  ) {
    return 'Sugerida para $country: $currency ($symbol)';
  }

  @override
  String get onboardingCurrencyChange => 'Cambiar';

  @override
  String get onboardingCurrencySuggestedBadge => 'SUGERIDA';

  @override
  String get onboardingCurrencyFreePlan => 'Con el plan Gratis usas 1 moneda.';

  @override
  String onboardingCurrencySeeAll(int count) {
    return 'Ver las $count monedas';
  }

  @override
  String get onboardingCurrencySeeLess => 'Ver menos';

  @override
  String get onboardingCurrencyNoConversion =>
      'Puedes tener cuentas en otras monedas. MoneyMap no convierte entre ellas';

  @override
  String get onboardingAccountsTitle => '¿Dónde está tu dinero?';

  @override
  String get onboardingAccountsSubtitle =>
      'Tu efectivo y las tarjetas que usas';

  @override
  String get onboardingCash => 'Efectivo';

  @override
  String onboardingCashLabel(String currency) {
    return 'Saldo de efectivo en $currency';
  }

  @override
  String get onboardingCards => 'Tus tarjetas';

  @override
  String get onboardingCardsFreeChip => 'Gratis · 1 tarjeta';

  @override
  String get onboardingBankSearch => 'Buscar banco o billetera';

  @override
  String get onboardingBankCustom => 'Personalizado';

  @override
  String get onboardingErrorAmount =>
      'Revisa el monto: tiene más decimales de los que usa la moneda';

  @override
  String get onboardingErrorValidation => 'Revisa los datos e intenta de nuevo';

  @override
  String get onboardingErrorIncomplete =>
      'Falta un paso: te llevamos a completarlo';

  @override
  String get onboardingBankOthers => 'Otros';

  @override
  String get onboardingBankAllTitle => 'Bancos y billeteras';

  @override
  String get onboardingCardSaved => 'Tarjeta agregada';

  @override
  String onboardingCardSavedSemantics(String bank, String last4) {
    return 'Tarjeta $bank terminada en $last4, agregada';
  }

  @override
  String get onboardingCardsFreeNote =>
      'Plan Gratis: 1 tarjeta de 1 entidad. Para más, mira los planes';

  @override
  String get onboardingCardBankName => 'Banco o billetera';

  @override
  String get onboardingCardLast4 => 'Últimos 4 dígitos';

  @override
  String get onboardingCardLast4Invalid => 'Son 4 números';

  @override
  String get onboardingCardLast4Required => 'Escribe los últimos 4 dígitos';

  @override
  String get onboardingCardBalance => 'Saldo actual';

  @override
  String get onboardingCardTitle => 'Tu tarjeta';

  @override
  String get onboardingCustomCardTitle => 'Tarjeta personalizada';

  @override
  String get onboardingCardEntity => 'Entidad';

  @override
  String get onboardingCardWriteManual => 'Escribir manual';

  @override
  String get onboardingCardFromCatalog => 'Elegir del catálogo';

  @override
  String get onboardingCardChange => 'Cambiar';

  @override
  String get onboardingCardDefaultBank => 'Mi banco';

  @override
  String get onboardingCardPreviewBalance => 'Saldo';

  @override
  String get onboardingCardSave => 'Guardar tarjeta';

  @override
  String get onboardingCashOnly => 'Solo efectivo por ahora';

  @override
  String get onboardingPeriodTitle => '¿Cada cuánto planificas?';

  @override
  String get onboardingPeriodSubtitle =>
      'Así calculamos cuánto te queda libre en cada periodo';

  @override
  String get onboardingPeriodWeekly => 'Semanal';

  @override
  String get onboardingPeriodWeeklyDetail => 'Cada lunes';

  @override
  String get onboardingPeriodSemiMonthly => 'Quincenal';

  @override
  String get onboardingPeriodSemiMonthlyDetail => 'Días 1 y 15';

  @override
  String get onboardingPeriodMonthly => 'Mensual';

  @override
  String get onboardingPeriodMonthlyDetail => 'Día 1 de cada mes';

  @override
  String get onboardingSkipIncomeAndExpenses => 'Omitir ingreso y gastos';

  @override
  String onboardingCardName(String bank) {
    return 'Tarjeta $bank';
  }

  @override
  String get onboardingTotalAvailable => 'Total disponible';

  @override
  String get onboardingIncomeTitle => '¿Cuánto recibes al mes?';

  @override
  String get onboardingOptional => 'Opcional. Puedes agregarlo después.';

  @override
  String onboardingIncomeLabel(String currency) {
    return 'Ingreso mensual en $currency';
  }

  @override
  String get onboardingIncomeMonthly => 'Cada mes';

  @override
  String get onboardingIncomeOther => 'Otro ingreso';

  @override
  String get onboardingIncomeFallback => 'Ingreso mensual';

  @override
  String get onboardingExpensesTitle => 'Tus gastos fijos del mes';

  @override
  String get onboardingExpensesSubtitle =>
      'Opcional. Puedes agregarlos después.';

  @override
  String get onboardingExpenseAdd => 'Agregar gasto fijo';

  @override
  String get onboardingExpenseName => 'Nombre del gasto';

  @override
  String onboardingExpenseAmountLabel(String name) {
    return 'Monto de $name';
  }

  @override
  String get onboardingExpenseFallback => 'Gasto fijo';

  @override
  String get onboardingCommittedMonth => 'Comprometido al mes';

  @override
  String get onboardingSeeMoneyMap => 'Ver mi MoneyMap';

  @override
  String get onboardingReadyTitle => 'Your MoneyMap is ready';

  @override
  String get onboardingSafeToSpend => 'Safe to Spend';

  @override
  String get onboardingIncome => 'Ingresos';

  @override
  String get onboardingCommitted => 'Comprometido';

  @override
  String get onboardingBalance => 'Saldo';

  @override
  String get onboardingGoalsLater => 'Metas después';

  @override
  String get onboardingBudgetsLater => 'Presupuestos después';

  @override
  String get onboardingFirstExpense => 'Registrar mi primer gasto';

  @override
  String get onboardingGoToMap => 'Ir al Map';

  @override
  String get onboardingAmountInvalid => 'Revisa el monto';

  @override
  String get onboardingAmountTooLarge => 'El monto es demasiado grande';

  @override
  String get onboardingAmountZero => 'Escribe un monto mayor a 0';

  @override
  String get onboardingCardNameRequired =>
      'Escribe el nombre del banco o billetera';

  @override
  String get onboardingExpenseNameRequired => 'Ponle un nombre al gasto';

  @override
  String get onboardingNameTooLong => 'Es demasiado largo';

  @override
  String get nameNeedsText =>
      'Escribe un nombre con letras o números, no solo símbolos o emojis';

  @override
  String get onboardingClearSearch => 'Borrar búsqueda';

  @override
  String get commonRetry => 'Reintentar';

  @override
  String get placeholderPlansTitle => 'Planes';

  @override
  String get accountsTitle => 'Cuentas';

  @override
  String get accountsNew => 'Nueva cuenta';

  @override
  String get accountsNewTitle => 'Nueva cuenta';

  @override
  String get accountsEditTitle => 'Editar cuenta';

  @override
  String get accountsEmpty =>
      'Todavía no tienes cuentas. Crea tu efectivo o tu tarjeta para empezar.';

  @override
  String get accountsNotFound => 'No encontramos esta cuenta.';

  @override
  String get accountsDefault => 'Por defecto';

  @override
  String get accountsTypeLabel => 'Tipo de cuenta';

  @override
  String get accountsTypeCash => 'Efectivo';

  @override
  String get accountsTypeCard => 'Tarjeta';

  @override
  String get accountsName => 'Nombre';

  @override
  String get accountsNameHintCash => 'Efectivo';

  @override
  String get accountsNameHintCard => 'Visa BNB';

  @override
  String get accountsBalance => 'Saldo actual';

  @override
  String get accountsCurrency => 'Moneda';

  @override
  String get accountsCurrencyHint =>
      'La moneda solo se corrige mientras la cuenta no tenga movimientos.';

  @override
  String get accountsCurrencySearch => 'Buscar por código o nombre';

  @override
  String get accountsCurrencyNoMatch => 'No hay monedas con ese nombre';

  @override
  String get accountsMyCurrencies => 'Mis monedas';

  @override
  String get accountsOtherCurrencies => 'Otras monedas';

  @override
  String get accountsMainCurrency => 'Moneda principal';

  @override
  String get accountsLast4 => 'Últimos 4';

  @override
  String get accountsBank => 'Entidad financiera';

  @override
  String get accountsBankHint => 'Elige tu banco';

  @override
  String get accountsSave => 'Guardar';

  @override
  String get accountsSeePlans => 'Ver planes';

  @override
  String get accountsCreateAnother => 'Crear otra cuenta';

  @override
  String get accountsErrorNameEmpty => 'Ponle un nombre a la cuenta';

  @override
  String get accountsErrorNameTooLong => 'Es demasiado largo';

  @override
  String get accountsErrorLast4 => 'Escribe los 4 últimos dígitos';

  @override
  String get accountsErrorBank => 'Elige la entidad financiera';

  @override
  String get accountsErrorAmount => 'Revisa el monto';

  @override
  String get accountsErrorPlanLimit => 'Tu plan no permite más tarjetas';

  @override
  String get accountsErrorNameTaken => 'Ya tienes una cuenta con ese nombre';

  @override
  String get accountsErrorCurrencyLocked =>
      'Esta cuenta ya tiene movimientos: su moneda no se cambia. Crea otra cuenta en esa moneda.';

  @override
  String get accountsErrorCurrencyUnavailable =>
      'Esa moneda ya no está disponible';

  @override
  String get accountsErrorValidation => 'Revisa los datos de la cuenta';

  @override
  String get quickAddTitle => 'Registrar';

  @override
  String get quickAddKind => 'Tipo de movimiento';

  @override
  String get quickAddExpense => 'Gasto';

  @override
  String get quickAddIncome => 'Ingreso';

  @override
  String quickAddAmountLabel(String amount) {
    return 'Monto: $amount';
  }

  @override
  String get quickAddCategory => 'Categoría';

  @override
  String get quickAddMoreCategories => 'Más';

  @override
  String get quickAddKeypad => 'Teclado numérico';

  @override
  String get quickAddComma => 'Coma decimal';

  @override
  String get quickAddDelete => 'Borrar';

  @override
  String get quickAddToday => 'Hoy';

  @override
  String get quickAddSave => 'Guardar';

  @override
  String get quickAddDescription => 'Descripción (opcional)';

  @override
  String get quickAddDescriptionHint => 'Ej.: Almuerzo con el equipo';

  @override
  String get descriptionTooLong =>
      'La descripción puede tener hasta 200 caracteres';

  @override
  String get quickAddSavedExpense => 'Gasto registrado';

  @override
  String get quickAddSavedIncome => 'Ingreso registrado';

  @override
  String get quickAddReceiptFailed =>
      'Gasto registrado, pero no pudimos subir el comprobante. Adjúntalo desde el gasto.';

  @override
  String get quickAddNoAccounts =>
      'Para registrar un movimiento, primero crea una cuenta.';

  @override
  String get quickAddErrorNetwork =>
      'Sin conexión. Tus datos siguen acá: toca Guardar para reintentar.';

  @override
  String get quickAddErrorCurrencyMismatch =>
      'Ese monto no va en la moneda de esta cuenta';

  @override
  String get movementsEmpty =>
      'Todavía no registraste movimientos. Toca + para el primero.';

  @override
  String get movementsNoMatch => 'No hay movimientos con este filtro.';

  @override
  String get movementsToday => 'Hoy';

  @override
  String get movementsYesterday => 'Ayer';

  @override
  String get movementsMore => 'Ver más';

  @override
  String get movementsLoading => 'Cargando…';

  @override
  String get movementsAll => 'Todo';

  @override
  String get movementsExpenses => 'Gastos';

  @override
  String get movementsIncomes => 'Ingresos';

  @override
  String get movementsTransfers => 'Transferencias';

  @override
  String get movementsGoals => 'Metas';

  @override
  String movementsGoalContribution(String goal) {
    return 'Aporte a $goal';
  }

  @override
  String movementsGoalWithdrawal(String goal) {
    return 'Retiro de $goal';
  }

  @override
  String get movementsGoalsEmpty =>
      'No hay aportes ni retiros de metas con estos filtros.';

  @override
  String get movementsAccountFilter => 'Filtrar por cuenta';

  @override
  String get movementsAllAccounts => 'Todas las cuentas';

  @override
  String get movementsTransfer => 'Transferencia';

  @override
  String get movementsNoCategory => 'Sin categoría';

  @override
  String get movementTitle => 'Movimiento';

  @override
  String get movementNotFound => 'No encontramos este movimiento.';

  @override
  String get movementAccount => 'Cuenta';

  @override
  String get movementOtherCurrency =>
      'Para usar otra moneda, borra este movimiento y regístralo en una cuenta de esa moneda.';

  @override
  String get movementDate => 'Fecha';

  @override
  String get movementDescription => 'Descripción';

  @override
  String get movementDescriptionText =>
      'La descripción necesita letras o números, no solo símbolos o emojis';

  @override
  String get movementAmount => 'Monto';

  @override
  String get movementSave => 'Guardar cambios';

  @override
  String get movementDelete => 'Borrar movimiento';

  @override
  String get movementDeleteTitle => '¿Borrar este movimiento?';

  @override
  String get movementDeleteBody => 'El monto vuelve al saldo de su cuenta.';

  @override
  String get movementDeleteCancel => 'Cancelar';

  @override
  String get movementDeleteConfirm => 'Borrar';

  @override
  String get moneyFlowTitle => 'Money Flow';

  @override
  String get moneyFlowIncome => 'Ingresos';

  @override
  String get moneyFlowNeeds => 'Necesidades';

  @override
  String get moneyFlowLifestyle => 'Estilo de vida';

  @override
  String get moneyFlowGoals => 'Metas';

  @override
  String get moneyFlowAvailable => 'Disponible';

  @override
  String get moneyFlowNoAccounts =>
      'Crea una cuenta para ver hacia dónde va tu dinero.';

  @override
  String get moneyFlowNoCategories => 'Sin gastos en este grupo en el periodo.';

  @override
  String get moneyFlowMonth => 'Mes';

  @override
  String get goalsNew => 'Nueva meta';

  @override
  String get goalsNewTitle => 'Nueva meta';

  @override
  String get goalsEditTitle => 'Editar meta';

  @override
  String get goalsEmpty =>
      'Todavía no tienes metas. Crea la primera para ver cómo avanza tu ahorro.';

  @override
  String get goalsNotFound => 'No encontramos esta meta.';

  @override
  String get goalsAchieved => 'Cumplida';

  @override
  String get goalsPaused => 'Pausada';

  @override
  String goalsProgress(int percent) {
    return 'Avance $percent por ciento';
  }

  @override
  String get goalsPriority => 'Prioridad';

  @override
  String get goalsPriority1 => 'Muy alta';

  @override
  String get goalsPriority2 => 'Alta';

  @override
  String get goalsPriority3 => 'Media';

  @override
  String get goalsPriority4 => 'Baja';

  @override
  String get goalsPriority5 => 'Muy baja';

  @override
  String get goalsName => 'Nombre';

  @override
  String get goalsNameHint => 'Fondo de emergencia';

  @override
  String get goalsTarget => 'Monto objetivo';

  @override
  String get goalsDate => 'Fecha objetivo';

  @override
  String get goalsNoDate => 'Sin fecha';

  @override
  String get goalsCreate => 'Crear meta';

  @override
  String get goalsSave => 'Guardar cambios';

  @override
  String get goalsErrorName => 'Ponle un nombre a la meta';

  @override
  String get goalsErrorPlanLimit => 'Tu plan no permite más metas activas';

  @override
  String get goalsOf => 'de';

  @override
  String get goalsContribute => 'Aportar';

  @override
  String goalsContributeTo(String name) {
    return 'Aportar a $name';
  }

  @override
  String get goalsWithdraw => 'Retirar';

  @override
  String goalsWithdrawFrom(String name) {
    return 'Retirar de $name';
  }

  @override
  String get goalsWithdrawAvailable => 'Tiene ahorrado';

  @override
  String get goalsWithdrawTo => '¿A qué cuenta vuelve?';

  @override
  String get goalsContributeFrom => '¿De qué cuenta sale?';

  @override
  String goalsNoAccountIn(String currency) {
    return 'No tienes una cuenta en $currency.';
  }

  @override
  String get goalsErrorInsufficient =>
      'No puedes sacar más de lo que tiene la meta';

  @override
  String get goalsErrorAccountBalance => 'La cuenta no tiene saldo suficiente';

  @override
  String get goalsContributeRemaining => 'Le falta';

  @override
  String get goalsContributeComplete => 'Completar meta';

  @override
  String get goalsErrorExceedsRemaining =>
      'La meta solo necesita lo que le falta: no puedes aportar más';

  @override
  String get goalsErrorClosed =>
      'Esta meta ya está cumplida o archivada: no recibe más aportes';

  @override
  String get goalsErrorCurrency =>
      'La cuenta tiene que ser de la moneda de la meta';

  @override
  String get goalsDelete => 'Borrar meta';

  @override
  String goalsDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get goalsDeleteBody => 'Se borran la meta y sus aportes.';

  @override
  String goalsDeleteSavedTitle(String amount) {
    return 'Esta meta tiene $amount ahorrados';
  }

  @override
  String get goalsDeleteSavedBody =>
      'Elegí a qué cuenta vuelve el saldo antes de borrarla.';

  @override
  String get goalsDeleteWithdrawAndDelete => 'Retirar y borrar';

  @override
  String goalsDeleteNoAccount(String currency) {
    return 'No tienes una cuenta en $currency. Crea una para devolver el saldo.';
  }

  @override
  String get goalsErrorHasSaved =>
      'Esta meta tiene saldo. Retíralo a una cuenta antes de borrarla.';

  @override
  String get loginBiometric => 'Rostro o huella';

  @override
  String get unlockOfferTitle =>
      '¿La próxima vez entras con tu rostro o tu huella?';

  @override
  String get unlockOfferBody =>
      'Tu teléfono verifica que eres tú. MoneyMap nunca ve ni guarda tu biometría.';

  @override
  String get unlockOfferEnableFace => 'Activar rostro';

  @override
  String get unlockOfferEnableFingerprint => 'Activar huella';

  @override
  String get unlockOfferLater => 'Ahora no';

  @override
  String unlockHello(String name) {
    return 'Hola, $name';
  }

  @override
  String get unlockHelloAlone => 'Hola';

  @override
  String get unlockPrivacy =>
      'Validado por tu teléfono · no guardamos biometría';

  @override
  String get unlockReason => 'Abre tu sesión de MoneyMap';

  @override
  String get unlockUseFace => 'Usar rostro';

  @override
  String get unlockUseFingerprint => 'Usar huella';

  @override
  String get unlockPassword => 'Contraseña';

  @override
  String get settingsLogout => 'Cerrar sesión';

  @override
  String get settingsLogoutTitle => '¿Cerrar sesión?';

  @override
  String get settingsLogoutBody =>
      'Para volver a entrar en este teléfono vas a necesitar tu contraseña. El desbloqueo con rostro o huella se apaga.';

  @override
  String get affordTitle => 'Can I Afford It?';

  @override
  String get affordAmount => '¿Cuánto cuesta?';

  @override
  String get affordCategory => 'Categoría';

  @override
  String get affordNoCategory => 'Sin categoría';

  @override
  String get affordAnalyze => 'Analizar';

  @override
  String get affordYesTitle => 'Sí te alcanza';

  @override
  String affordYesLeft(String amount) {
    return 'Te quedarían $amount después de todo';
  }

  @override
  String get affordNotYetTitle => 'Todavía no te alcanza';

  @override
  String affordNotYetMissing(String amount) {
    return 'Te faltan $amount';
  }

  @override
  String get affordAvailable => 'Disponible para esta compra';

  @override
  String get affordBalance => 'Saldo hoy';

  @override
  String get affordPending => 'Por pagar';

  @override
  String get affordPlannedSavings => 'Ahorro planificado';

  @override
  String get affordGoalContributions => 'Metas';

  @override
  String get affordSafeToSpend => 'Safe to Spend';

  @override
  String get affordIncomeInPeriod => 'Ingresos que faltan';

  @override
  String get affordVariableLeft => 'Gasto variable restante';

  @override
  String get affordBreakdownNote =>
      'Solo restamos el gasto variable de los días que quedan del periodo.';

  @override
  String affordGoalDelay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se atrasa $count meses',
      one: 'Se atrasa 1 mes',
      zero: 'Sin atraso',
    );
    return '$_temp0';
  }

  @override
  String get affordGoalNoPace => 'Sin ritmo de ahorro';

  @override
  String affordNotYetWhen(String month) {
    return 'Podrías comprarlo en $month';
  }

  @override
  String get affordCurveToday => 'Hoy';

  @override
  String get affordCurveSavings => 'Tu ahorro';

  @override
  String get affordCurvePrice => 'Precio';

  @override
  String get affordCurveNote =>
      'La curva empieza en lo disponible, no en el saldo: ya cuenta el sueldo que falta llegar.';

  @override
  String affordCurveSemantics(String surplus, String amount, String month) {
    return 'Tu ahorro sube $surplus al mes y llega a $amount en $month';
  }

  @override
  String get affordNotYetNoSurplus =>
      'Con tus ingresos y gastos actuales no se junta. Ajusta tus recurrentes o tu ahorro para ver una fecha.';

  @override
  String get affordGoalsInfo => 'Si lo pagaras con tus metas:';

  @override
  String get affordLimitedHistory =>
      'Todavía no hay meses completos de historial: el gasto variable se estima con lo que va del mes.';

  @override
  String get affordMonthly => 'Al mes';

  @override
  String affordPeriod(String start, String end) {
    return 'Del $start al $end';
  }

  @override
  String get affordMonthlyIncome => 'Ingresos';

  @override
  String get affordMonthlyExpenses => 'Gastos';

  @override
  String get affordMonthlyGoals => 'Metas';

  @override
  String get affordMonthlySavings => 'Ahorro';

  @override
  String get affordMonthlySurplus => 'Te sobran';

  @override
  String get affordEstimate => 'Es una estimación, no un consejo.';

  @override
  String get affordEmpty =>
      'Escribe el precio y toca Analizar para ver si te alcanza después de tus ingresos y gastos. No se guarda nada.';

  @override
  String get storyTitle => 'Money Story';

  @override
  String get storyEmpty => 'Tu primera Money Story llega cuando cierre el mes.';

  @override
  String get storyFirstMonth =>
      'Es tu primer mes en esta moneda: todavía no hay un mes anterior para comparar.';

  @override
  String get storyRate => 'ahorro';

  @override
  String storyRateLabel(String rate) {
    return 'Ahorraste el $rate de lo que entró';
  }

  @override
  String get storyIncome => 'Ganaste';

  @override
  String get storyExpense => 'Gastaste';

  @override
  String get storySavings => 'Ahorraste';

  @override
  String get storyDeficit => 'Saliste de más';

  @override
  String get storyMapEntry => 'Cómo te fue el mes pasado';

  @override
  String storyVersus(String month) {
    return 'Vs. $month';
  }

  @override
  String get storySavingsRow => 'Ahorro';

  @override
  String get storySame => '= igual';

  @override
  String storyTopBefore(String category) {
    return 'Mayor gasto en el mes anterior · $category';
  }

  @override
  String get storyGoalsBefore => 'Aportes a metas en el mes anterior';

  @override
  String storySummary(String month, String income, String expense) {
    return 'En $month entraron $income y salieron $expense.';
  }

  @override
  String storySaved(String savings, String rate) {
    return 'Ahorraste $savings: el $rate % de lo que entró.';
  }

  @override
  String storyOverspent(String deficit) {
    return 'Salieron $deficit más de lo que entró. Aquí hay algo que quizás quieras mirar.';
  }

  @override
  String get storyBalanced => 'Salió lo mismo que entró.';

  @override
  String storyTopCategory(String category, String amount) {
    return 'Tu mayor gasto fue $category: $amount.';
  }

  @override
  String storyGoalsContributed(String amount) {
    return 'Aportaste $amount a tus metas.';
  }

  @override
  String storyIncomeUp(String difference, String month) {
    return 'Entraron $difference más que en $month.';
  }

  @override
  String storyIncomeDown(String difference, String month) {
    return 'Entraron $difference menos que en $month.';
  }

  @override
  String storyIncomeSame(String month) {
    return 'Entró lo mismo que en $month.';
  }

  @override
  String storySavingsUp(String difference, String month) {
    return 'Ahorraste $difference más que en $month.';
  }

  @override
  String storySavingsDown(String difference, String month) {
    return 'Ahorraste $difference menos que en $month.';
  }

  @override
  String storySavingsSame(String month) {
    return 'Ahorraste lo mismo que en $month.';
  }

  @override
  String get settingsPersonalization => 'Personalización';

  @override
  String get settingsCategories => 'Categorías';

  @override
  String get settingsBiometric => 'Rostro o huella';

  @override
  String get settingsPassword => 'Contraseña';

  @override
  String get settingsProfile => 'Perfil';

  @override
  String get settingsSaveFailed =>
      'No pudimos guardar el cambio. Intenta de nuevo';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Del teléfono';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsAccent => 'Color de acento';

  @override
  String get settingsPrivateMode => 'Abrir con los montos ocultos';

  @override
  String get settingsPrivateModeHint =>
      'Se muestran \"•••\" hasta que toques el ojo';

  @override
  String get settingsWeekStart => 'La semana empieza el';

  @override
  String get settingsWeekMonday => 'Lunes';

  @override
  String get settingsWeekSunday => 'Domingo';

  @override
  String get settingsWeekStartHint =>
      'Define con qué día arranca tu semana. Se usa en calendarios y resúmenes semanales.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageHint =>
      'Se aplica al instante. Con \"Sistema\" se usa el idioma del teléfono.';

  @override
  String get settingsLanguageOnly => 'Por ahora MoneyMap está solo en español.';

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
  String get profileFirstName => 'Nombre';

  @override
  String get profileLastName => 'Apellido';

  @override
  String get profileDisplayName => '¿Cómo quieres que te llamemos?';

  @override
  String get profileEmail => 'Correo';

  @override
  String get profileCountry => 'País';

  @override
  String get profileCity => 'Ciudad';

  @override
  String get profileOccupation => 'Ocupación';

  @override
  String get profileRequired => 'Este dato es obligatorio';

  @override
  String get profileSave => 'Guardar';

  @override
  String get occupationStudent => 'Estudiante';

  @override
  String get occupationEmployee => 'Empleado';

  @override
  String get occupationSelfEmployed => 'Independiente';

  @override
  String get occupationEntrepreneur => 'Emprendedor';

  @override
  String get occupationUnemployed => 'Sin empleo';

  @override
  String get occupationRetired => 'Jubilado';

  @override
  String get occupationOther => 'Otra';

  @override
  String get categoriesNew => 'Nueva categoría';

  @override
  String get categoriesEdit => 'Editar categoría';

  @override
  String get categoriesExpenses => 'Gastos';

  @override
  String get categoriesIncomes => 'Ingresos';

  @override
  String get categoriesExpense => 'Gasto';

  @override
  String get categoriesIncome => 'Ingreso';

  @override
  String get categoriesName => 'Nombre';

  @override
  String get categoriesIcon => 'Ícono';

  @override
  String get categoriesColor => 'Color';

  @override
  String get categoriesDelete => 'Borrar categoría';

  @override
  String categoriesDeleteTitle(String name) {
    return '¿Borrar $name?';
  }

  @override
  String get categoriesDeleteBody =>
      'Sus movimientos no se pierden: quedan como \"Sin categoría\".';

  @override
  String get categoriesErrorNameTaken =>
      'Ya tienes una categoría con ese nombre';

  @override
  String get categoriesErrorTypeInUse =>
      'Ya tiene movimientos: no puede pasar de gasto a ingreso o al revés';

  @override
  String get categoriesErrorInUse =>
      'Un gasto o ingreso fijo la usa. Cámbialo de categoría y vuelve a intentar';

  @override
  String get settingsDeleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountTitle => 'Eliminar cuenta';

  @override
  String get deleteAccountLead =>
      'Tu cuenta y todos tus datos (cuentas, movimientos, metas y ajustes) se borran en 30 días.';

  @override
  String get deleteAccountCancelHint =>
      'Si vuelves a entrar antes de esa fecha, el borrado se cancela.';

  @override
  String get deleteAccountSessions =>
      'Se cierra la sesión en todos tus dispositivos.';

  @override
  String get deleteAccountPasswordLabel => 'Confirma con tu contraseña';

  @override
  String get deleteAccountConfirm => 'Eliminar mi cuenta';

  @override
  String get deleteAccountOr => 'o confirma con';

  @override
  String get deleteAccountGoogleSemantics => 'Confirmar con Google';

  @override
  String get deleteAccountAppleSemantics => 'Confirmar con Apple';

  @override
  String get deleteAccountWrongPassword => 'La contraseña no coincide';

  @override
  String deleteAccountDoneTitle(String date) {
    return 'Tu cuenta se borrará el $date';
  }

  @override
  String get deleteAccountDoneBody =>
      'Si cambias de idea, entra antes de esa fecha y se cancela.';

  @override
  String get deleteAccountDoneOk => 'Entendido';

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
    return '$days días';
  }

  @override
  String get forecastToday => 'Hoy';

  @override
  String forecastOnDate(String date) {
    return 'Al $date tendrás';
  }

  @override
  String forecastVsToday(String amount) {
    return '$amount vs hoy';
  }

  @override
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  ) {
    return 'Saldo proyectado: hoy $today, $d30 a 30 días, $d60 a 60 y $d90 a 90';
  }

  @override
  String get forecastAssumptionsTitle => 'DE DÓNDE SALE';

  @override
  String get forecastEvery30 => 'CADA 30 DÍAS';

  @override
  String get forecastRowBalance => 'Tienes hoy';

  @override
  String get forecastRowBalanceSub => 'Saldo de tus cuentas';

  @override
  String get forecastRowIncome => 'Ingresos fijos';

  @override
  String get forecastRowIncomeSub => 'Los que vencen en los próximos 30 días';

  @override
  String get forecastRowExpenses => 'Pagos fijos';

  @override
  String get forecastRowExpensesSub => 'Los que vencen en los próximos 30 días';

  @override
  String get forecastRowGoals => 'Metas';

  @override
  String get forecastRowGoalsSub => 'Lo que apartas cada mes';

  @override
  String get forecastRowVariable => 'Día a día';

  @override
  String forecastRowVariableSub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Promedio de tus últimos $count meses',
      one: 'Promedio de tu último mes',
      zero: 'Lo que va del mes, llevado a 30 días',
    );
    return '$_temp0';
  }

  @override
  String get forecastFootnote =>
      'Estimación con tus promedios · no es una recomendación';

  @override
  String forecastGoesNegative(String date) {
    return 'A este ritmo, tu saldo bajaría de cero cerca del $date.';
  }

  @override
  String get forecastLimitedHistory =>
      'Todavía tienes poco historial: la estimación mejora con más movimientos.';

  @override
  String get forecastNoAccounts =>
      'Agrega una cuenta para ver cómo va a estar tu saldo.';

  @override
  String mapForecastTitle(String date) {
    return 'En 30 días · $date';
  }

  @override
  String get mapForecastToday => 'Tienes hoy';

  @override
  String get mapForecastIncome => 'Te entra';

  @override
  String get mapForecastExpenses => 'Pagos fijos';

  @override
  String get mapForecastOpen => 'Abrir Forecast';

  @override
  String get whatIfTitle => 'What If?';

  @override
  String get whatIfPeriod => 'Periodo';

  @override
  String get whatIfPeriodMonth => 'Mes';

  @override
  String get whatIfPeriodSemiMonthly => 'Quincena';

  @override
  String get whatIfPeriodWeekly => 'Semana';

  @override
  String get whatIfCurrency => 'Moneda';

  @override
  String get whatIfSource => '¿De dónde sale?';

  @override
  String get whatIfAllAccounts => 'Todas las cuentas';

  @override
  String get whatIfTotal => 'Total del periodo';

  @override
  String whatIfRange(String start, String end) {
    return 'Del $start al $end';
  }

  @override
  String get whatIfGeneral => 'Cómo vas en general';

  @override
  String whatIfToday(String amount) {
    return 'Hoy $amount';
  }

  @override
  String whatIfVsReal(String amount) {
    return '$amount vs real';
  }

  @override
  String get whatIfReset => 'Restablecer';

  @override
  String get whatIfExpensesTitle => 'Gastos';

  @override
  String get whatIfIncomeTitle => 'Ingresos';

  @override
  String get whatIfOtherExpenses => 'Otros gastos';

  @override
  String get whatIfOtherIncome => 'Otros ingresos';

  @override
  String get whatIfNoCategory => 'Sin categoría';

  @override
  String whatIfGoalWhen(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Llegas en $count meses',
      one: 'Llegas en 1 mes',
      zero: 'Ya llegaste',
    );
    return '$_temp0';
  }

  @override
  String get whatIfGoalNever => 'Nunca';

  @override
  String get whatIfNothingSaved =>
      'No se guarda nada: es una estimación, no un consejo.';

  @override
  String whatIfAmountOf(String name) {
    return 'Monto de $name';
  }

  @override
  String whatIfSlider(String name, String amount) {
    return '$name: $amount';
  }

  @override
  String get whatIfKinds => 'Qué cambia';

  @override
  String get whatIfKindIncome => 'Ingreso';

  @override
  String get whatIfKindExpense => 'Gasto fijo';

  @override
  String get whatIfKindGoal => 'Aporte meta';

  @override
  String get whatIfKindSavings => 'Ahorro';

  @override
  String get whatIfIncomeUp => 'Sube';

  @override
  String get whatIfIncomeDown => 'Baja';

  @override
  String get whatIfExpenseAdd => 'Lo agrego';

  @override
  String get whatIfExpenseRemove => 'Lo quito';

  @override
  String get whatIfAmountMonthly => '¿Cuánto al mes?';

  @override
  String get whatIfAmountGoal => 'Aporte nuevo al mes';

  @override
  String get whatIfAmountSavings => 'Ahorro nuevo del periodo';

  @override
  String get whatIfGoalPick => 'Meta';

  @override
  String get whatIfNoGoals => 'No tienes metas activas en esta moneda';

  @override
  String whatIfChangeNumber(int number) {
    return 'Cambio $number';
  }

  @override
  String get whatIfSecond => 'Segundo cambio';

  @override
  String get whatIfRemove => 'Quitar este cambio';

  @override
  String get whatIfSimulate => 'Simular';

  @override
  String get whatIfEmpty =>
      'Elige qué cambia y toca Simular para ver tu Safe to Spend, tu saldo y tus metas antes y después. No se guarda nada.';

  @override
  String whatIfSafeSemantics(String before, String after) {
    return 'Safe to Spend pasa de $before a $after';
  }

  @override
  String get whatIfBefore => 'Antes';

  @override
  String get whatIfAfter => 'Con los cambios';

  @override
  String whatIfChartSemantics(String before, String after) {
    return 'Saldo a 30, 60 y 90 días. Antes: $before. Con los cambios: $after';
  }

  @override
  String get whatIfGoalsTitle => 'Tus metas';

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
      other: 'Se atrasa $count meses',
      one: 'Se atrasa 1 mes',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoalEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se adelanta $count meses',
      one: 'Se adelanta 1 mes',
    );
    return '$_temp0';
  }

  @override
  String whatIfGoesNegative(String date) {
    return 'Con estos cambios, tu saldo bajaría de cero cerca del $date.';
  }

  @override
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  ) {
    return 'Supuestos: periodo del $start al $end y un ahorro de $before al mes ($after con los cambios). Es una estimación, no un consejo.';
  }

  @override
  String get whatIfErrorGoal => 'Esa meta ya no está disponible: elige otra';

  @override
  String get menuTitle => 'Todas las pantallas';

  @override
  String get menuOpen => 'Todas las pantallas';

  @override
  String get menuSectionToday => 'Tu dinero hoy';

  @override
  String get menuSectionMoney => 'Cuentas y movimientos';

  @override
  String get menuSectionPlans => 'Metas y escenarios';

  @override
  String get menuSectionAccount => 'Tu cuenta';

  @override
  String get menuMoneyStory => 'Money Story';

  @override
  String get menuNewAccount => 'Nueva cuenta';

  @override
  String get menuIncome => 'Ingresos fijos';

  @override
  String get menuFixedExpenses => 'Gastos fijos';

  @override
  String get menuSoon => 'Pronto';

  @override
  String menuSoonSemantics(String name) {
    return '$name, disponible pronto';
  }

  @override
  String get movementsSearch => 'Buscar';

  @override
  String get movementsFilters => 'Filtros';

  @override
  String get movementsClear => 'Limpiar';

  @override
  String get movementsDates => 'Fecha';

  @override
  String get movementsDatesAll => 'Todo';

  @override
  String get movementsThisMonth => 'Este mes';

  @override
  String get movementsLastMonth => 'Mes pasado';

  @override
  String get movementsRange => 'Rango';

  @override
  String get movementsCategory => 'Categoría';

  @override
  String get movementsAccount => 'Cuenta';

  @override
  String get movementsAllCategories => 'Todas';

  @override
  String get movementsShow => 'Ver movimientos';

  @override
  String get movementsThisWeek => 'Esta semana';

  @override
  String get movementsLastWeek => 'Semana anterior';

  @override
  String get movementsThisHalf => 'Esta quincena';

  @override
  String get movementsLastHalf => 'Quincena anterior';

  @override
  String get movementsThisPeriod => 'Este periodo';

  @override
  String get movementsLastPeriod => 'Periodo anterior';

  @override
  String get budgetsTitle => 'Presupuestos';

  @override
  String get budgetsNew => 'Nuevo presupuesto';

  @override
  String get budgetsNewTitle => 'Nuevo presupuesto';

  @override
  String get budgetsEditTitle => 'Editar presupuesto';

  @override
  String get budgetsEmpty =>
      'Todavía no tienes presupuestos. Ponle un límite al mes a una categoría y mira a qué ritmo gastas.';

  @override
  String get budgetsNotFound => 'No encontramos este presupuesto.';

  @override
  String get budgetsCategory => 'Categoría';

  @override
  String get budgetsNoFreeCategory =>
      'Todas tus categorías de gasto ya tienen presupuesto en esta moneda.';

  @override
  String get budgetsErrorCategory => 'Elige una categoría de gasto';

  @override
  String get budgetsLimit => 'Límite mensual';

  @override
  String get budgetsRepeats => 'Se repite cada mes';

  @override
  String get budgetsAlerts => 'Aviso al 80 % y al 100 %';

  @override
  String get budgetsSafeToSpendNote =>
      'No cambia tu Safe to Spend. Lo que no gastes no se acumula para el mes siguiente.';

  @override
  String get budgetsCreate => 'Crear presupuesto';

  @override
  String get budgetsSave => 'Guardar cambios';

  @override
  String get budgetsDelete => 'Borrar presupuesto';

  @override
  String budgetsDeleteTitle(String category) {
    return '¿Borrar el presupuesto de $category?';
  }

  @override
  String get budgetsDeleteBody =>
      'Tus gastos no cambian; solo dejas de ver el límite y su ritmo.';

  @override
  String get budgetsErrorPlanLimit => 'Tu plan no permite más presupuestos';

  @override
  String get budgetsErrorExists =>
      'Esa categoría ya tiene un presupuesto en esta moneda';

  @override
  String get budgetsPaceOnTrack => 'En ritmo';

  @override
  String get budgetsPaceABitFast => 'Un poco rápido';

  @override
  String get budgetsPaceTooFast => 'Muy rápido';

  @override
  String get budgetsOverspent => 'Te pasaste';

  @override
  String get budgetsPaceTooEarly =>
      'El ritmo aparece desde el cuarto día del mes.';

  @override
  String get budgetsProjection => 'Cierre ≈';

  @override
  String get budgetsProjectionLead => 'A este ritmo cerrarías en';

  @override
  String get budgetsLeft => 'Te quedan';

  @override
  String get budgetsOverBy => 'Te pasaste por';

  @override
  String budgetsMonthDay(int day, int days, int percent) {
    return 'Mes: día $day de $days · $percent %';
  }

  @override
  String budgetsMonthAt(int percent) {
    return 'Mes al $percent %';
  }

  @override
  String get budgetsRepeatNote =>
      'Cada presupuesto vuelve a cero al empezar el mes.';

  @override
  String budgetsUsageSemantics(int used, int month) {
    return '$used % usado; el mes va al $month %';
  }

  @override
  String get budgetsChartSemantics =>
      'Tu gasto y su proyección al cierre del mes, junto al ritmo ideal hasta el límite';

  @override
  String get budgetsChartSpent => 'Tu gasto';

  @override
  String get budgetsChartIdeal => 'Ritmo ideal';

  @override
  String get placeholderBudgetsTitle => 'Presupuestos';

  @override
  String goalsForecast(String name, String month) {
    return 'Al ritmo actual, alcanzarás $name en $month.';
  }

  @override
  String goalsForecastLate(String month) {
    return 'Atrasada: al ritmo actual, la alcanzas en $month.';
  }

  @override
  String get goalsForecastNone =>
      'Haz un aporte para estimar cuándo la alcanzas.';

  @override
  String goalsSuggested(String amount, String period) {
    String _temp0 = intl.Intl.selectLogic(period, {
      'weekly': 'por semana',
      'semi_monthly': 'por quincena',
      'other': 'por mes',
    });
    return 'Para llegar a tu fecha, aporta $amount $_temp0.';
  }

  @override
  String get goalsForecastTooFar =>
      'Con este ritmo la fecha está muy lejos. Aporta más para estimar.';

  @override
  String get goalsReached => '¡La alcanzaste!';

  @override
  String get goalsEstimated => 'Estimada';

  @override
  String get goalsLeft => 'Faltan';

  @override
  String goalsMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses',
      one: '1 mes',
      zero: 'Este mes',
    );
    return '$_temp0';
  }

  @override
  String get transferTitle => 'Transferir';

  @override
  String get transferFrom => 'Desde';

  @override
  String get transferTo => 'Hacia';

  @override
  String transferNoDestination(String currency) {
    return 'No tienes otra cuenta en $currency';
  }

  @override
  String get transferNote =>
      'Solo entre cuentas de la misma moneda. No cambia tu Safe to Spend.';

  @override
  String get transferSave => 'Transferir';

  @override
  String get transferSaved => 'Transferencia registrada';

  @override
  String get transferErrorCurrency =>
      'Las dos cuentas tienen que estar en la misma moneda';

  @override
  String get transferErrorAccount =>
      'Una de las cuentas ya no existe. Elige otra.';

  @override
  String get recurringIncomeTitle => 'Ingresos fijos';

  @override
  String get recurringExpenseTitle => 'Gastos fijos';

  @override
  String get recurringNewIncome => 'Nuevo ingreso fijo';

  @override
  String get recurringNewExpense => 'Nuevo gasto fijo';

  @override
  String get recurringEditTitle => 'Editar';

  @override
  String get recurringIncomeEmpty =>
      'Todavía no tienes ingresos fijos. Agrega tu sueldo para que Safe to Spend sepa cuándo entra.';

  @override
  String get recurringExpenseEmpty =>
      'Todavía no tienes gastos fijos. Agrega el alquiler, los servicios o las suscripciones.';

  @override
  String get recurringWeekly => 'Cada semana';

  @override
  String get recurringBiweekly => 'Cada dos semanas';

  @override
  String get recurringMonthly => 'Cada mes';

  @override
  String get recurringYearly => 'Cada año';

  @override
  String recurringNextDue(String date) {
    return 'Próximo: $date';
  }

  @override
  String get recurringMarkPaid => 'Marcar como pagado';

  @override
  String get recurringMarkReceived => 'Marcar como recibido';

  @override
  String get recurringPayBody =>
      'Se registra hoy con su monto en la cuenta que elijas y pasa al siguiente vencimiento.';

  @override
  String get recurringPayConfirm => 'Registrar';

  @override
  String get recurringPaid => 'Registrado';

  @override
  String get recurringSkip => 'Ya lo pagué por fuera';

  @override
  String get recurringSkipIncome => 'Ya lo recibí por fuera';

  @override
  String get recurringSkipped => 'Pasó al siguiente vencimiento';

  @override
  String get recurringDescription => '¿Qué es?';

  @override
  String get recurringIncomeHint => 'Sueldo';

  @override
  String get recurringExpenseHint => 'Alquiler';

  @override
  String get recurringAccount => 'Cuenta';

  @override
  String get recurringAmount => 'Monto';

  @override
  String get recurringFrequency => 'Se repite';

  @override
  String get recurringStart => 'Primer vencimiento';

  @override
  String get recurringErrorDescription => 'Escribe qué es';

  @override
  String get recurringErrorCategory => 'Elige una categoría';

  @override
  String get recurringSafeToSpendNote =>
      'Safe to Spend lo descuenta mientras esté pendiente en el periodo. La moneda es la de la cuenta.';

  @override
  String get recurringCreate => 'Guardar';

  @override
  String get recurringDelete => 'Dar de baja';

  @override
  String recurringDeleteTitle(String name) {
    return '¿Dar de baja $name?';
  }

  @override
  String get recurringDeleteBody =>
      'Deja de vencer. Los movimientos que ya registró se quedan.';

  @override
  String get recurringErrorPlanLimit => 'Tu plan no permite más recurrentes';

  @override
  String get recurringNotFound => 'No encontramos este recurrente.';

  @override
  String get moneySettingsTitle => 'Moneda y ahorro';

  @override
  String get moneySettingsMain => 'Moneda principal';

  @override
  String get moneySettingsMainHint =>
      'Es la que el Map y los reportes muestran primero. Se elige entre Mis monedas.';

  @override
  String moneySettingsMainConfirmTitle(String code) {
    return '¿Usar $code como moneda principal?';
  }

  @override
  String get moneySettingsMainConfirmBody =>
      'Tus montos no cambian: solo cambia qué moneda ves primero.';

  @override
  String get moneySettingsChange => 'Cambiar';

  @override
  String get moneySettingsMine => 'Mis monedas';

  @override
  String get moneySettingsAdd => 'Agregar moneda';

  @override
  String moneySettingsRemove(String code) {
    return 'Quitar $code';
  }

  @override
  String get moneySettingsLockedMain => 'Es tu moneda principal';

  @override
  String get moneySettingsLockedAccounts => 'Tiene cuentas activas';

  @override
  String get moneySettingsSavings => 'Ahorro planificado';

  @override
  String moneySettingsSavingsHint(String code) {
    return 'Lo que apartas cada periodo, en $code. Safe to Spend lo descuenta; 0 si no apartas nada.';
  }

  @override
  String get moneySettingsSaved => 'Guardado';

  @override
  String get moneySettingsErrorInUse =>
      'No se puede quitar: es la principal o tiene cuentas activas';

  @override
  String get noticesSettingsTitle => 'Notificaciones';

  @override
  String get noticeMoneyStory => 'Money Story mensual';

  @override
  String get noticeRecurring => 'Pagos próximos';

  @override
  String get noticeGoalMilestone => 'Hitos de metas';

  @override
  String get noticeGoalAchieved => 'Meta cumplida';

  @override
  String get noticeBudgetThreshold => 'Presupuesto al 80 %';

  @override
  String get noticeBudgetExceeded => 'Presupuesto superado';

  @override
  String get noticeSecurity => 'Seguridad de tu cuenta';

  @override
  String get noticeAlwaysOn => 'Siempre activo';

  @override
  String get noticeSaveError =>
      'No se pudo guardar el cambio. Vuelve a intentar.';

  @override
  String inboxUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin leer',
      one: '1 sin leer',
    );
    return '$_temp0';
  }

  @override
  String get inboxAllRead => 'Todo leído';

  @override
  String get inboxMarkRead => 'Marcar todo como leído';

  @override
  String get inboxMarkError =>
      'No se pudieron marcar como leídos. Vuelve a intentar.';

  @override
  String get inboxSettings => 'Ajustes de avisos';

  @override
  String get inboxEmpty =>
      'Todavía no tienes avisos. Aquí verás tus metas, presupuestos y pagos que se acercan.';

  @override
  String get inboxMore => 'Ver avisos anteriores';

  @override
  String get inboxUnreadLabel => 'Sin leer';

  @override
  String get inboxToday => 'Hoy';

  @override
  String get inboxYesterday => 'Ayer';

  @override
  String get voiceTitle => 'Registro por voz';

  @override
  String get voiceDictate => 'Dictar';

  @override
  String get voiceStop => 'Detener';

  @override
  String get voiceHint =>
      'Toca el micrófono y di tu gasto o ingreso, por ejemplo: «Almuerzo 35 con la Visa».';

  @override
  String get voiceListening =>
      'Escuchando… toca para detener (hasta 60 segundos).';

  @override
  String get voiceProcessing => 'Entendiendo lo que dijiste…';

  @override
  String get voiceCancel => 'Cancelar';

  @override
  String get voiceWriteLabel => 'O escríbelo';

  @override
  String get voiceWriteHint => 'Taxi 20 en efectivo';

  @override
  String get voiceSend => 'Enviar';

  @override
  String get voicePrivacy =>
      'El audio no se guarda · a la IA no van tus saldos';

  @override
  String get voiceConfirmTitle => 'Revisa y confirma';

  @override
  String get voiceCategory => 'Categoría';

  @override
  String get voiceAccount => 'Cuenta';

  @override
  String get voiceDate => 'Fecha';

  @override
  String get voiceToday => 'Hoy';

  @override
  String get voiceMissing => 'Falta';

  @override
  String get voiceMissingAmount => 'Falta el monto';

  @override
  String voiceNoAccountIn(String currency) {
    return 'No tienes una cuenta en $currency. ¿Crear una o registrarlo en otra cuenta?';
  }

  @override
  String get voiceCreateAccount => 'Crear una cuenta';

  @override
  String get voiceOtherAccount => 'Registrarlo en otra cuenta';

  @override
  String get voiceCorrect => 'Corregir';

  @override
  String get voiceConfirm => 'Confirmar';

  @override
  String get voiceErrorMic =>
      'Para dictar, permite el micrófono en los ajustes del teléfono.';

  @override
  String get voiceErrorFailed =>
      'No pudimos entender el dictado. Prueba de nuevo o escríbelo.';

  @override
  String get voiceErrorPlanLimit =>
      'Ya usaste los dictados de tu plan este mes.';

  @override
  String get voiceErrorAudio =>
      'No se pudo enviar el audio. Graba de nuevo, hasta 60 segundos.';

  @override
  String get voiceErrorQueue =>
      'El servicio de dictado no está disponible. Prueba de nuevo en un rato.';

  @override
  String voiceQuota(int used, int limit) {
    return '$used / $limit';
  }

  @override
  String voiceQuotaLabel(int used, int limit) {
    return '$used de $limit dictados usados este mes';
  }

  @override
  String voiceListHint(int count) {
    return 'Tu frase tenía $count movimientos. Toca uno para corregirlo.';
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
      other: '$count movimientos registrados',
      one: 'Movimiento registrado',
    );
    return '$_temp0';
  }

  @override
  String get settingsPlan => 'Plan';

  @override
  String get plansTitle => 'Planes';

  @override
  String get plansClose => 'Cerrar';

  @override
  String get plansBilling => 'Cómo pagar';

  @override
  String get plansMonthly => 'Mensual';

  @override
  String get plansYearly => 'Anual';

  @override
  String get plansFree => 'Gratis';

  @override
  String get plansPerMonth => 'al mes';

  @override
  String get plansPerYear => 'al año';

  @override
  String plansSaving(String pct) {
    return 'Ahorras $pct %';
  }

  @override
  String get plansUnlimited => 'Sin límite';

  @override
  String get plansCash => 'Efectivo';

  @override
  String get plansIncluded => 'Incluido';

  @override
  String get plansNotIncluded => 'No incluido';

  @override
  String get plansCurrent => 'Tu plan';

  @override
  String plansYourPlan(String name) {
    return 'Tu plan: $name';
  }

  @override
  String plansUsage(int used, int limit) {
    return '$used de $limit';
  }

  @override
  String plansLimitReached(String features) {
    return 'Llegaste al límite de tu plan en: $features';
  }

  @override
  String get plansFeature => 'Qué incluye';

  @override
  String plansChoose(String name) {
    return 'Elegir $name';
  }

  @override
  String get plansSoon =>
      'Pronto vas a poder pagar un plan desde la app. Por ahora todos usan el plan Gratis.';

  @override
  String get plansKeepFree => 'Seguir con Gratis';

  @override
  String get plansStatusTrial => 'En prueba';

  @override
  String get plansStatusGrace => 'Revisa tu pago';

  @override
  String get plansStatusOnHold =>
      'Pago pendiente: tienes los límites del plan Gratis';

  @override
  String categoriesMore(int count) {
    return 'Más ($count)';
  }

  @override
  String get categoriesFewer => 'Menos';

  @override
  String get statusNotFoundCode => 'Error 404';

  @override
  String get statusNotFoundTitle => 'Esta pantalla no existe';

  @override
  String get statusNotFoundBody =>
      'Puede que el enlace esté mal o que la pantalla se haya movido.';

  @override
  String get statusNotFoundHome => 'Ir al Map';

  @override
  String get planLimitTitle => 'Llegaste al límite de tu plan';

  @override
  String planLimitBody(String feature, int used, int limit) {
    return '$feature: $used de $limit. Cambia de plan para sumar más.';
  }

  @override
  String get planLimitSeePlans => 'Ver planes';

  @override
  String planLimitLeft(int left, int limit) {
    return 'Te quedan $left de $limit este mes';
  }

  @override
  String plansChanged(String name) {
    return 'Listo: ahora tienes el plan $name';
  }

  @override
  String get plansNoCharge =>
      'Sin cobro por ahora: el cambio es inmediato y puedes volver cuando quieras.';

  @override
  String plansChooseFree(String name) {
    return 'Volver a $name';
  }

  @override
  String get plansChangeError =>
      'No pudimos cambiar tu plan. Intenta de nuevo.';

  @override
  String get plansDowngradeNote =>
      'Si bajas de plan no se borra nada: lo que ya tienes queda, pero no podrás crear más hasta estar dentro del límite.';

  @override
  String get recurringCurrency => 'Moneda';

  @override
  String get recurringPayWith => '¿Con qué cuenta pagas?';

  @override
  String get recurringPayPickAccount => 'Elige con qué cuenta pagas';

  @override
  String get errorAccountInsufficient => 'La cuenta no tiene saldo suficiente';

  @override
  String get goalsErrorNameTaken => 'Ya tienes una meta con ese nombre';

  @override
  String mapNoticesUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count avisos sin leer',
      one: '1 aviso sin leer',
    );
    return '$_temp0';
  }

  @override
  String onboardingExpenseDue(String date) {
    return 'Vence el $date';
  }

  @override
  String mapDueTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tienes $count pagos para hoy',
      one: 'Tienes un pago para hoy',
    );
    return '$_temp0';
  }

  @override
  String get mapDueHint =>
      'Págalo ahora y elige con qué cuenta: efectivo o tarjeta.';

  @override
  String get mapDuePay => 'Pagar';

  @override
  String get mapForecastVariable =>
      'También descuenta tus gastos del día a día, al mes:';

  @override
  String get voiceNotInPlanTitle =>
      'El registro por voz es de los planes de pago';

  @override
  String get voiceNotInPlanBody =>
      'Con Premium dictas tus gastos e ingresos y MoneyMap los registra por ti.';

  @override
  String get categoriesErrorEmoji =>
      'El nombre de la categoría va sin emojis: el ícono ya la identifica';

  @override
  String recurringOverdue(String date) {
    return 'Vencido el $date';
  }

  @override
  String get recurringDueToday => 'Vence hoy';

  @override
  String recurringDueOn(String date) {
    return 'Vence el $date';
  }

  @override
  String recurringPaidAfter(String date) {
    return 'Se paga después del $date';
  }

  @override
  String get recurringErrorDuplicate =>
      'Ya tienes uno igual: mismo nombre, monto y frecuencia';

  @override
  String get onboardingCardBalanceRequired =>
      'Escribe el saldo de la tarjeta, aunque sea 0';

  @override
  String mapThisMonth(String month) {
    return '$month · este mes';
  }

  @override
  String get mapPastMonthNote =>
      'Lo que entró, salió y ahorraste ese mes. Safe to Spend y Por pagar son solo del mes actual.';

  @override
  String get mapPastMonthBalance => 'Saldo al cierre';

  @override
  String mapPastMonthMovements(String month) {
    return 'Ver los movimientos de $month';
  }

  @override
  String get mapBackToNow => 'Volver a este mes';

  @override
  String get receiptTitle => 'Comprobante';

  @override
  String get receiptAttach => 'Adjuntar foto del comprobante';

  @override
  String get receiptCamera => 'Sacar una foto';

  @override
  String get receiptGallery => 'Elegir de la galería';

  @override
  String get receiptReplace => 'Cambiar foto';

  @override
  String get receiptRemove => 'Quitar';

  @override
  String get receiptAttached => 'Comprobante guardado';

  @override
  String get receiptRemoved => 'Comprobante quitado';

  @override
  String get receiptLoadError =>
      'No pudimos cargar la foto. Toca para reintentar.';

  @override
  String get receiptErrorInvalid =>
      'La foto tiene que ser JPEG, PNG o WebP, de hasta 5 MB';

  @override
  String get receiptSemantics =>
      'Foto del comprobante. Toca para verla en grande.';

  @override
  String get quickAddNeedBoth =>
      'Escribe el monto y elige una categoría para guardar';

  @override
  String get quickAddNeedAmount => 'Escribe el monto para guardar';

  @override
  String get quickAddNeedCategory => 'Elige una categoría para guardar';

  @override
  String get receiptAttachOptional => 'Adjuntar comprobante';

  @override
  String get receiptOptional => 'Opcional';

  @override
  String get receiptAttachedLabel => 'Comprobante adjunto';

  @override
  String get receiptReminderTitle => '¿Guardar sin comprobante?';

  @override
  String get receiptReminderBody =>
      'Te recomendamos subir la foto del ticket o la factura: así tienes el respaldo de cada gasto. Puedes adjuntarla ahora o después, desde el gasto.';

  @override
  String get receiptReminderSkip => 'Guardar sin comprobante';

  @override
  String get receiptReminderAttach => 'Adjuntar comprobante';

  @override
  String get receiptReminderDontShow => 'No volver a mostrar';

  @override
  String get agendaErrorNotFound =>
      'El evento no fue encontrado o fue eliminado.';

  @override
  String get agendaErrorValidation => 'Los datos del evento no son válidos.';

  @override
  String get agendaLoadError => 'No se pudo cargar la actividad.';

  @override
  String get agendaFormLoadError => 'No se pudo cargar el evento.';

  @override
  String get agendaEventNotFound => 'Evento no encontrado';

  @override
  String get agendaDetailTitle => 'Detalle de Actividad';

  @override
  String get agendaNewTitle => 'Nueva Actividad';

  @override
  String get agendaEditTitle => 'Editar Actividad';

  @override
  String get agendaSettingsTitle => 'Configuración de Agenda';

  @override
  String get agendaSync => 'Sincronización';

  @override
  String get agendaSettingsTooltip => 'Configuración';

  @override
  String get agendaFilters => 'Filtros';

  @override
  String get agendaCreate => 'Crear Actividad';

  @override
  String get agendaSaveChanges => 'Guardar cambios';

  @override
  String get agendaSaving => 'Guardando...';

  @override
  String get agendaDelete => 'Eliminar';

  @override
  String get agendaEdit => 'Editar';

  @override
  String get agendaCancel => 'Cancelar';

  @override
  String get agendaSeeAll => 'Ver todos';

  @override
  String get agendaApplyFilters => 'Aplicar filtros';

  @override
  String get agendaClearFilters => 'Limpiar';

  @override
  String get agendaViewList => 'Lista';

  @override
  String get agendaViewCalendar => 'Calendario';

  @override
  String get agendaViewDay => 'Día';

  @override
  String get agendaFilterAll => 'Todo';

  @override
  String get agendaFilterActivities => 'Actividades';

  @override
  String get agendaFilterPayments => 'Pagos';

  @override
  String get agendaBackToCalendar => 'Volver al calendario';

  @override
  String get agendaEmptyTitle => 'No hay eventos programados';

  @override
  String get agendaEmptyBody =>
      'Toca \"+\" para crear una nueva actividad o recordatorio.';

  @override
  String get agendaPaymentsSection => 'Pagos fijos programados';

  @override
  String get agendaToday => 'Hoy';

  @override
  String get agendaTomorrow => 'Mañana';

  @override
  String agendaNextDue(String date) {
    return 'Próximo vencimiento: $date';
  }

  @override
  String get agendaPayment => 'Pago';

  @override
  String get agendaUpcomingEvents => 'Próximos eventos';

  @override
  String get agendaNoUpcomingEvents => 'No hay próximos eventos.';

  @override
  String get agendaFieldDate => 'Fecha';

  @override
  String get agendaFieldSchedule => 'Horario';

  @override
  String get agendaFieldRecurrence => 'Repetición';

  @override
  String get agendaFieldDescription => 'Descripción';

  @override
  String get agendaFieldFrom => 'Desde';

  @override
  String get agendaFieldUntil => 'Hasta';

  @override
  String get agendaTitleLabel => 'Título *';

  @override
  String get agendaTitleHint => 'Ej. Entrenamiento, Reunión con cliente';

  @override
  String get agendaTitleRequired => 'El título es obligatorio';

  @override
  String get agendaTitleMaxLength => 'Máximo 120 caracteres';

  @override
  String get agendaDescriptionLabel => 'Descripción (opcional)';

  @override
  String get agendaDescriptionHint => 'Agrega notas o detalles...';

  @override
  String get agendaActivityTypeLabel => 'Tipo de actividad';

  @override
  String get agendaRepeatLabel => 'Repetir (opcional)';

  @override
  String get agendaSchedulePayment => 'Programar pago';

  @override
  String get agendaRecurrenceNone => 'No se repite';

  @override
  String get agendaRecurrenceWeekly => 'Cada semana';

  @override
  String get agendaRecurrenceMonthly => 'Cada mes';

  @override
  String get agendaRecurrenceYearly => 'Cada año';

  @override
  String get agendaReminderNone => 'Sin recordatorio';

  @override
  String get agendaReminderAtEvent => 'Al momento del evento';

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
  String get agendaReminderDay => '1 día antes';

  @override
  String get agendaSport => 'Deporte';

  @override
  String get agendaStudy => 'Estudio';

  @override
  String get agendaWork => 'Trabajo';

  @override
  String get agendaMeeting => 'Reunión';

  @override
  String get agendaAppointment => 'Cita';

  @override
  String get agendaPersonal => 'Personal';

  @override
  String get agendaOther => 'Más';

  @override
  String get agendaDeleteTitle => '¿Eliminar esta actividad?';

  @override
  String agendaDeleteBody(String title) {
    return 'Esta acción no se puede deshacer. Se eliminarán todas las ocurrencias futuras de \"$title\".';
  }

  @override
  String get agendaExternalCalendar => 'Calendario externo';

  @override
  String get agendaGoogleCalendar => 'Google Calendar';

  @override
  String get agendaComingSoon => 'Próximamente';

  @override
  String get agendaRemindersSection => 'Recordatorios';

  @override
  String get agendaRemindersTitle => 'Recordatorios de actividades';

  @override
  String get agendaRemindersLead =>
      'Recibe avisos antes de que comiencen tus actividades';

  @override
  String get agendaLeadTime => 'Tiempo de anticipación';

  @override
  String get agendaDefaultView => 'Vista por defecto';

  @override
  String get agendaViewListDay => 'Lista agrupada por día';

  @override
  String get agendaViewCalendarMonth => 'Calendario mensual';

  @override
  String get agendaSyncConnect => 'Conecta tu calendario';

  @override
  String get agendaSyncBody =>
      'Sincroniza tus eventos con calendarios externos para ver tus actividades y finanzas en un solo lugar.';

  @override
  String get agendaSyncPhase2 => 'Integración en desarrollo (Fase 2)';

  @override
  String get agendaActivity => 'Actividad';

  @override
  String get agendaReminder => 'Recordatorio';

  @override
  String get agendaCalendars => 'Calendarios';

  @override
  String get agendaMyCalendar => 'Mi calendario';

  @override
  String get agendaErrorNetwork => 'Revisá tu conexión e intentá de nuevo';
}
