import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('sv'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'MoneyMap'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In es, this message translates to:
  /// **'Your money. Mapped.'**
  String get appTagline;

  /// No description provided for @commonBack.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get commonBack;

  /// No description provided for @commonComingSoon.
  ///
  /// In es, this message translates to:
  /// **'Disponible pronto'**
  String get commonComingSoon;

  /// No description provided for @moneyHidden.
  ///
  /// In es, this message translates to:
  /// **'•••'**
  String get moneyHidden;

  /// No description provided for @moneyHiddenAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto oculto'**
  String get moneyHiddenAmount;

  /// No description provided for @demoBanner.
  ///
  /// In es, this message translates to:
  /// **'DEMO'**
  String get demoBanner;

  /// No description provided for @errorNetwork.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión'**
  String get errorNetwork;

  /// No description provided for @errorUnknown.
  ///
  /// In es, this message translates to:
  /// **'Algo salió mal. Intenta de nuevo.'**
  String get errorUnknown;

  /// No description provided for @sessionExpired.
  ///
  /// In es, this message translates to:
  /// **'Tu sesión terminó. Inicia sesión de nuevo'**
  String get sessionExpired;

  /// No description provided for @registerTitle.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get registerTitle;

  /// No description provided for @registerEmailTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu correo'**
  String get registerEmailTitle;

  /// No description provided for @registerEmailSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Te enviaremos un link para verificarlo'**
  String get registerEmailSubtitle;

  /// No description provided for @registerEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Revisa el correo, falta algo'**
  String get registerEmailInvalid;

  /// No description provided for @registerEmailTaken.
  ///
  /// In es, this message translates to:
  /// **'Este correo ya tiene una cuenta'**
  String get registerEmailTaken;

  /// No description provided for @registerEmailTakenTitle.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes cuenta'**
  String get registerEmailTakenTitle;

  /// No description provided for @registerEmailTakenBody.
  ///
  /// In es, this message translates to:
  /// **'Entra con tu contraseña'**
  String get registerEmailTakenBody;

  /// No description provided for @registerForgotPassword.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get registerForgotPassword;

  /// No description provided for @registerSendLink.
  ///
  /// In es, this message translates to:
  /// **'Enviar link'**
  String get registerSendLink;

  /// No description provided for @verifyEmailTitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu correo'**
  String get verifyEmailTitle;

  /// No description provided for @verifyEmailExpiresIn.
  ///
  /// In es, this message translates to:
  /// **'El link vence en {minutes} min'**
  String verifyEmailExpiresIn(int minutes);

  /// No description provided for @verifyEmailTapLink.
  ///
  /// In es, this message translates to:
  /// **'Toca el link que te enviamos'**
  String get verifyEmailTapLink;

  /// No description provided for @verifyEmailContinue.
  ///
  /// In es, this message translates to:
  /// **'Ya verifiqué · Continuar'**
  String get verifyEmailContinue;

  /// No description provided for @verifyEmailResend.
  ///
  /// In es, this message translates to:
  /// **'Reenviar link'**
  String get verifyEmailResend;

  /// No description provided for @verifyEmailResendIn.
  ///
  /// In es, this message translates to:
  /// **'Reenviar en {time}'**
  String verifyEmailResendIn(String time);

  /// No description provided for @verifyEmailResent.
  ///
  /// In es, this message translates to:
  /// **'Link reenviado'**
  String get verifyEmailResent;

  /// No description provided for @verifyEmailChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar correo'**
  String get verifyEmailChange;

  /// No description provided for @verifyEmailNotSeenTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no lo vemos'**
  String get verifyEmailNotSeenTitle;

  /// No description provided for @verifyEmailNotSeenBody.
  ///
  /// In es, this message translates to:
  /// **'Abre el link desde tu correo'**
  String get verifyEmailNotSeenBody;

  /// No description provided for @verifyEmailExpiredTitle.
  ///
  /// In es, this message translates to:
  /// **'El link expiró'**
  String get verifyEmailExpiredTitle;

  /// No description provided for @verifyEmailExpiredBody.
  ///
  /// In es, this message translates to:
  /// **'Dura 5 minutos. Pide otro.'**
  String get verifyEmailExpiredBody;

  /// No description provided for @verifyEmailSendNew.
  ///
  /// In es, this message translates to:
  /// **'Enviar nuevo link'**
  String get verifyEmailSendNew;

  /// No description provided for @verifyEmailVerifiedTitle.
  ///
  /// In es, this message translates to:
  /// **'Correo verificado'**
  String get verifyEmailVerifiedTitle;

  /// No description provided for @verifyEmailVerifiedBody.
  ///
  /// In es, this message translates to:
  /// **'Ya puedes crear tu cuenta'**
  String get verifyEmailVerifiedBody;

  /// No description provided for @verifyEmailVerifiedContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get verifyEmailVerifiedContinue;

  /// No description provided for @verifyEmailRestart.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a verificar tu correo'**
  String get verifyEmailRestart;

  /// No description provided for @detailsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus datos'**
  String get detailsTitle;

  /// No description provided for @resetEmailTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Olvidaste tu contraseña?'**
  String get resetEmailTitle;

  /// No description provided for @resetEmailSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu correo y te enviamos un código de 6 dígitos para crear una nueva'**
  String get resetEmailSubtitle;

  /// No description provided for @resetBackToLogin.
  ///
  /// In es, this message translates to:
  /// **'Volver a iniciar sesión'**
  String get resetBackToLogin;

  /// No description provided for @resetExpiresIn.
  ///
  /// In es, this message translates to:
  /// **'Si tu correo tiene una cuenta, te enviaremos un código de 6 dígitos. Vence en {minutes} min'**
  String resetExpiresIn(int minutes);

  /// No description provided for @resetSendCode.
  ///
  /// In es, this message translates to:
  /// **'Enviar código'**
  String get resetSendCode;

  /// No description provided for @resetCodeLabel.
  ///
  /// In es, this message translates to:
  /// **'Código de 6 dígitos'**
  String get resetCodeLabel;

  /// No description provided for @resetCodeHint.
  ///
  /// In es, this message translates to:
  /// **'123456'**
  String get resetCodeHint;

  /// No description provided for @resetCodeInvalid.
  ///
  /// In es, this message translates to:
  /// **'El código no coincide o ya venció. Pídelo de nuevo'**
  String get resetCodeInvalid;

  /// No description provided for @resetVerifyCode.
  ///
  /// In es, this message translates to:
  /// **'Verificar código'**
  String get resetVerifyCode;

  /// No description provided for @resetResendCode.
  ///
  /// In es, this message translates to:
  /// **'Reenviar código'**
  String get resetResendCode;

  /// No description provided for @resetCodeResent.
  ///
  /// In es, this message translates to:
  /// **'Código reenviado'**
  String get resetCodeResent;

  /// No description provided for @resetDemoCode.
  ///
  /// In es, this message translates to:
  /// **'Modo demo: el código es 123456'**
  String get resetDemoCode;

  /// No description provided for @resetNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Crea tu nueva contraseña'**
  String get resetNewTitle;

  /// No description provided for @resetNewSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Al guardarla, se cerrará tu sesión en los otros dispositivos'**
  String get resetNewSubtitle;

  /// No description provided for @resetNewPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Nueva contraseña'**
  String get resetNewPasswordLabel;

  /// No description provided for @resetSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar contraseña'**
  String get resetSave;

  /// No description provided for @resetDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Contraseña actualizada'**
  String get resetDoneTitle;

  /// No description provided for @resetDoneBody.
  ///
  /// In es, this message translates to:
  /// **'Ya puedes entrar con tu nueva contraseña'**
  String get resetDoneBody;

  /// No description provided for @resetSignIn.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get resetSignIn;

  /// No description provided for @detailsEmailVerified.
  ///
  /// In es, this message translates to:
  /// **'{email} verificado'**
  String detailsEmailVerified(String email);

  /// No description provided for @registerFirstNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get registerFirstNameLabel;

  /// No description provided for @registerFirstNameHint.
  ///
  /// In es, this message translates to:
  /// **'Ana'**
  String get registerFirstNameHint;

  /// No description provided for @registerLastNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get registerLastNameLabel;

  /// No description provided for @registerLastNameHint.
  ///
  /// In es, this message translates to:
  /// **'Rojas'**
  String get registerLastNameHint;

  /// No description provided for @registerEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get registerEmailLabel;

  /// No description provided for @registerEmailHint.
  ///
  /// In es, this message translates to:
  /// **'ana@correo.com'**
  String get registerEmailHint;

  /// No description provided for @registerPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get registerPasswordLabel;

  /// No description provided for @registerPasswordConfirmLabel.
  ///
  /// In es, this message translates to:
  /// **'Confirmar contraseña'**
  String get registerPasswordConfirmLabel;

  /// No description provided for @registerPasswordsMatch.
  ///
  /// In es, this message translates to:
  /// **'Las contraseñas coinciden'**
  String get registerPasswordsMatch;

  /// No description provided for @registerPasswordsDontMatch.
  ///
  /// In es, this message translates to:
  /// **'No coinciden'**
  String get registerPasswordsDontMatch;

  /// No description provided for @passwordShow.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get passwordShow;

  /// No description provided for @passwordHide.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get passwordHide;

  /// No description provided for @registerPasswordStrengthWeak.
  ///
  /// In es, this message translates to:
  /// **'Contraseña débil'**
  String get registerPasswordStrengthWeak;

  /// No description provided for @registerPasswordStrengthFair.
  ///
  /// In es, this message translates to:
  /// **'Contraseña aceptable'**
  String get registerPasswordStrengthFair;

  /// No description provided for @registerPasswordStrengthGood.
  ///
  /// In es, this message translates to:
  /// **'Contraseña segura'**
  String get registerPasswordStrengthGood;

  /// No description provided for @registerPasswordStrengthStrong.
  ///
  /// In es, this message translates to:
  /// **'Contraseña muy segura'**
  String get registerPasswordStrengthStrong;

  /// No description provided for @registerPasswordStrengthSemantics.
  ///
  /// In es, this message translates to:
  /// **'{label}, {level} de {total}'**
  String registerPasswordStrengthSemantics(String label, int level, int total);

  /// No description provided for @registerTermsPrefix.
  ///
  /// In es, this message translates to:
  /// **'Acepto los '**
  String get registerTermsPrefix;

  /// No description provided for @registerTermsLink.
  ///
  /// In es, this message translates to:
  /// **'Términos'**
  String get registerTermsLink;

  /// No description provided for @registerTermsMiddle.
  ///
  /// In es, this message translates to:
  /// **' y la '**
  String get registerTermsMiddle;

  /// No description provided for @registerPrivacyLink.
  ///
  /// In es, this message translates to:
  /// **'Privacidad'**
  String get registerPrivacyLink;

  /// No description provided for @registerSubmit.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get registerSubmit;

  /// No description provided for @registerHaveAccount.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? '**
  String get registerHaveAccount;

  /// No description provided for @registerSignIn.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get registerSignIn;

  /// No description provided for @registerErrorRequired.
  ///
  /// In es, this message translates to:
  /// **'Este campo es obligatorio'**
  String get registerErrorRequired;

  /// No description provided for @registerErrorPasswordShort.
  ///
  /// In es, this message translates to:
  /// **'Usa al menos {min} caracteres'**
  String registerErrorPasswordShort(int min);

  /// No description provided for @registerErrorTermsOutdated.
  ///
  /// In es, this message translates to:
  /// **'Los términos cambiaron. Actualiza la app para aceptarlos'**
  String get registerErrorTermsOutdated;

  /// No description provided for @registerErrorVerificationExpired.
  ///
  /// In es, this message translates to:
  /// **'Tu verificación venció. Pide un link nuevo'**
  String get registerErrorVerificationExpired;

  /// No description provided for @registerErrorEmailNotVerified.
  ///
  /// In es, this message translates to:
  /// **'Aún no vemos tu correo verificado'**
  String get registerErrorEmailNotVerified;

  /// No description provided for @placeholderQuickAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get placeholderQuickAddTitle;

  /// No description provided for @placeholderSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get placeholderSettingsTitle;

  /// No description provided for @placeholderNoticesTitle.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get placeholderNoticesTitle;

  /// No description provided for @placeholderAccountsTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuentas'**
  String get placeholderAccountsTitle;

  /// No description provided for @placeholderMoneyFlowTitle.
  ///
  /// In es, this message translates to:
  /// **'Money Flow'**
  String get placeholderMoneyFlowTitle;

  /// No description provided for @navMap.
  ///
  /// In es, this message translates to:
  /// **'Map'**
  String get navMap;

  /// No description provided for @navMovements.
  ///
  /// In es, this message translates to:
  /// **'Movimientos'**
  String get navMovements;

  /// No description provided for @navGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get navGoals;

  /// No description provided for @navScenarios.
  ///
  /// In es, this message translates to:
  /// **'Escenarios'**
  String get navScenarios;

  /// No description provided for @navAgenda.
  ///
  /// In es, this message translates to:
  /// **'Agenda'**
  String get navAgenda;

  /// No description provided for @navQuickAdd.
  ///
  /// In es, this message translates to:
  /// **'Registrar movimiento'**
  String get navQuickAdd;

  /// No description provided for @navMain.
  ///
  /// In es, this message translates to:
  /// **'Principal'**
  String get navMain;

  /// No description provided for @mapProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil y ajustes'**
  String get mapProfile;

  /// No description provided for @mapNotices.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get mapNotices;

  /// No description provided for @mapShowAmounts.
  ///
  /// In es, this message translates to:
  /// **'Mostrar montos'**
  String get mapShowAmounts;

  /// No description provided for @mapHideAmounts.
  ///
  /// In es, this message translates to:
  /// **'Ocultar montos'**
  String get mapHideAmounts;

  /// No description provided for @mapCurrencies.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get mapCurrencies;

  /// No description provided for @mapSafeToSpend.
  ///
  /// In es, this message translates to:
  /// **'SAFE TO SPEND'**
  String get mapSafeToSpend;

  /// No description provided for @mapTotal.
  ///
  /// In es, this message translates to:
  /// **'total'**
  String get mapTotal;

  /// No description provided for @mapIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get mapIncome;

  /// No description provided for @mapExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get mapExpenses;

  /// No description provided for @mapPayables.
  ///
  /// In es, this message translates to:
  /// **'Por pagar'**
  String get mapPayables;

  /// No description provided for @mapOpenBreakdown.
  ///
  /// In es, this message translates to:
  /// **'Ver de dónde sale Safe to Spend'**
  String get mapOpenBreakdown;

  /// No description provided for @mapStatusOnTrack.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Vas bien · último día} =1{Vas bien · queda 1 día} other{Vas bien · quedan {days} días}}'**
  String mapStatusOnTrack(int days);

  /// No description provided for @mapStatusDaysLeft.
  ///
  /// In es, this message translates to:
  /// **'{days, plural, =0{Último día del periodo} =1{Queda 1 día} other{Quedan {days} días}}'**
  String mapStatusDaysLeft(int days);

  /// No description provided for @mapMainCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda principal'**
  String get mapMainCurrency;

  /// No description provided for @mapEstimate.
  ///
  /// In es, this message translates to:
  /// **'Estimación basada en tus datos'**
  String get mapEstimate;

  /// No description provided for @mapNegative.
  ///
  /// In es, this message translates to:
  /// **'Tus obligaciones del periodo superan tu saldo disponible'**
  String get mapNegative;

  /// No description provided for @mapError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos calcular tu Safe to Spend'**
  String get mapError;

  /// No description provided for @mapRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get mapRetry;

  /// No description provided for @mapEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu mapa está vacío'**
  String get mapEmptyTitle;

  /// No description provided for @mapEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'Agrega tu ingreso para ver cuánto puedes gastar'**
  String get mapEmptyBody;

  /// No description provided for @mapNoAmount.
  ///
  /// In es, this message translates to:
  /// **'—'**
  String get mapNoAmount;

  /// No description provided for @safeToSpendTitle.
  ///
  /// In es, this message translates to:
  /// **'Safe to Spend'**
  String get safeToSpendTitle;

  /// No description provided for @safeToSpendBack.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get safeToSpendBack;

  /// No description provided for @safeToSpendBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo actual'**
  String get safeToSpendBalance;

  /// No description provided for @safeToSpendRecurring.
  ///
  /// In es, this message translates to:
  /// **'Pagos fijos'**
  String get safeToSpendRecurring;

  /// No description provided for @safeToSpendPlannedSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro planificado'**
  String get safeToSpendPlannedSavings;

  /// No description provided for @safeToSpendGoals.
  ///
  /// In es, this message translates to:
  /// **'Aportes a metas'**
  String get safeToSpendGoals;

  /// No description provided for @safeToSpendFree.
  ///
  /// In es, this message translates to:
  /// **'Libre'**
  String get safeToSpendFree;

  /// No description provided for @safeToSpendEditSavings.
  ///
  /// In es, this message translates to:
  /// **'Editar ahorro planificado'**
  String get safeToSpendEditSavings;

  /// No description provided for @safeToSpendDefineSavings.
  ///
  /// In es, this message translates to:
  /// **'Definir'**
  String get safeToSpendDefineSavings;

  /// No description provided for @safeToSpendChart.
  ///
  /// In es, this message translates to:
  /// **'Saldo actual menos pagos fijos pendientes, ahorro planificado y aportes a metas: lo que queda libre'**
  String get safeToSpendChart;

  /// No description provided for @safeToSpendPeriod.
  ///
  /// In es, this message translates to:
  /// **'Periodo del {start} al {end}'**
  String safeToSpendPeriod(String start, String end);

  /// No description provided for @mapCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get mapCash;

  /// No description provided for @mapCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get mapCard;

  /// No description provided for @mapCardShort.
  ///
  /// In es, this message translates to:
  /// **'{bank} •• {last4}'**
  String mapCardShort(String bank, String last4);

  /// No description provided for @mapAccountsMore.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{+1 más} other{+{count} más}}'**
  String mapAccountsMore(int count);

  /// No description provided for @mapAccountsSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todas las cuentas'**
  String get mapAccountsSeeAll;

  /// No description provided for @mapAccountCash.
  ///
  /// In es, this message translates to:
  /// **'{code} · {name}'**
  String mapAccountCash(String code, String name);

  /// No description provided for @mapAccountCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta •• {last4} · {code}'**
  String mapAccountCard(String last4, String code);

  /// No description provided for @mapSetupTitle.
  ///
  /// In es, this message translates to:
  /// **'Completa tu mapa'**
  String get mapSetupTitle;

  /// No description provided for @mapSetupProgress.
  ///
  /// In es, this message translates to:
  /// **'{done} de {total}'**
  String mapSetupProgress(int done, int total);

  /// No description provided for @mapSetupIncome.
  ///
  /// In es, this message translates to:
  /// **'Agrega tu ingreso'**
  String get mapSetupIncome;

  /// No description provided for @mapSetupFixedExpenses.
  ///
  /// In es, this message translates to:
  /// **'Agrega gastos fijos'**
  String get mapSetupFixedExpenses;

  /// No description provided for @mapSetupFirstExpense.
  ///
  /// In es, this message translates to:
  /// **'Registra tu primer gasto'**
  String get mapSetupFirstExpense;

  /// No description provided for @mapSetupDone.
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get mapSetupDone;

  /// No description provided for @mapBudgetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Presupuestos'**
  String get mapBudgetsTitle;

  /// No description provided for @mapBudgetsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Ponle un límite al mes a una categoría y mira a qué ritmo gastas.'**
  String get mapBudgetsEmpty;

  /// No description provided for @mapPercent.
  ///
  /// In es, this message translates to:
  /// **'{value} %'**
  String mapPercent(int value);

  /// No description provided for @mapBudgetSemantics.
  ///
  /// In es, this message translates to:
  /// **'{category}: {value} % usado'**
  String mapBudgetSemantics(String category, int value);

  /// No description provided for @mapFlowTitle.
  ///
  /// In es, this message translates to:
  /// **'Money Flow'**
  String get mapFlowTitle;

  /// No description provided for @mapFlowNeeds.
  ///
  /// In es, this message translates to:
  /// **'Necesidades'**
  String get mapFlowNeeds;

  /// No description provided for @mapFlowLifestyle.
  ///
  /// In es, this message translates to:
  /// **'Estilo de vida'**
  String get mapFlowLifestyle;

  /// No description provided for @mapFlowGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get mapFlowGoals;

  /// No description provided for @mapFlowAvailable.
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get mapFlowAvailable;

  /// No description provided for @mapAllCurrencies.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get mapAllCurrencies;

  /// No description provided for @mapAllNote.
  ///
  /// In es, this message translates to:
  /// **'Cada moneda por separado, sin sumarlas'**
  String get mapAllNote;

  /// No description provided for @mapAllTitle.
  ///
  /// In es, this message translates to:
  /// **'{code} · {name}'**
  String mapAllTitle(String code, String name);

  /// No description provided for @mapAllMainTitle.
  ///
  /// In es, this message translates to:
  /// **'{code} · {name} · principal'**
  String mapAllMainTitle(String code, String name);

  /// No description provided for @mapNoAccounts.
  ///
  /// In es, this message translates to:
  /// **'Agrega una cuenta para ver cuánto puedes gastar'**
  String get mapNoAccounts;

  /// No description provided for @loginLogoLabel.
  ///
  /// In es, this message translates to:
  /// **'Logo de MoneyMap'**
  String get loginLogoLabel;

  /// No description provided for @loginEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get loginEmailLabel;

  /// No description provided for @loginEmailHint.
  ///
  /// In es, this message translates to:
  /// **'ana@correo.com'**
  String get loginEmailHint;

  /// No description provided for @loginPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get loginPasswordLabel;

  /// No description provided for @loginSubmit.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get loginSubmit;

  /// No description provided for @loginOrContinueWith.
  ///
  /// In es, this message translates to:
  /// **'o continúa con'**
  String get loginOrContinueWith;

  /// No description provided for @loginGoogle.
  ///
  /// In es, this message translates to:
  /// **'Google'**
  String get loginGoogle;

  /// No description provided for @loginApple.
  ///
  /// In es, this message translates to:
  /// **'Apple'**
  String get loginApple;

  /// No description provided for @loginGoogleSemantics.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Google'**
  String get loginGoogleSemantics;

  /// No description provided for @loginAppleSemantics.
  ///
  /// In es, this message translates to:
  /// **'Continuar con Apple'**
  String get loginAppleSemantics;

  /// No description provided for @loginErrorGoogleUnavailable.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir Google en este teléfono'**
  String get loginErrorGoogleUnavailable;

  /// No description provided for @loginErrorGoogle.
  ///
  /// In es, this message translates to:
  /// **'Google no confirmó tu cuenta. Intenta de nuevo'**
  String get loginErrorGoogle;

  /// No description provided for @loginErrorAppleUnavailable.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir Apple en este teléfono'**
  String get loginErrorAppleUnavailable;

  /// No description provided for @loginErrorApple.
  ///
  /// In es, this message translates to:
  /// **'Apple no confirmó tu cuenta. Intenta de nuevo'**
  String get loginErrorApple;

  /// No description provided for @profileTitle.
  ///
  /// In es, this message translates to:
  /// **'Completa tu perfil'**
  String get profileTitle;

  /// No description provided for @profileEmailFrom.
  ///
  /// In es, this message translates to:
  /// **'{email} · {provider}'**
  String profileEmailFrom(String email, String provider);

  /// No description provided for @profileErrorExpired.
  ///
  /// In es, this message translates to:
  /// **'Pasó mucho tiempo. Vuelve a entrar con {provider}'**
  String profileErrorExpired(String provider);

  /// No description provided for @profileErrorEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu correo para crear la cuenta'**
  String get profileErrorEmailRequired;

  /// No description provided for @loginNewHere.
  ///
  /// In es, this message translates to:
  /// **'¿Nuevo aquí? '**
  String get loginNewHere;

  /// No description provided for @loginCreateAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get loginCreateAccount;

  /// No description provided for @loginErrorInvalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos'**
  String get loginErrorInvalidCredentials;

  /// No description provided for @loginErrorRateLimited.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera un momento e intenta de nuevo'**
  String get loginErrorRateLimited;

  /// No description provided for @onboardingStep.
  ///
  /// In es, this message translates to:
  /// **'Paso {step} de {total}'**
  String onboardingStep(int step, int total);

  /// No description provided for @onboardingLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar tus datos'**
  String get onboardingLoadError;

  /// No description provided for @onboardingRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get onboardingRetry;

  /// No description provided for @onboardingContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get onboardingContinue;

  /// No description provided for @onboardingErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Tu plan no permite otra tarjeta. Puedes agregarla después desde Planes'**
  String get onboardingErrorPlanLimit;

  /// No description provided for @onboardingErrorCurrency.
  ///
  /// In es, this message translates to:
  /// **'Esa moneda no está disponible. Elige otra'**
  String get onboardingErrorCurrency;

  /// No description provided for @onboardingErrorCategory.
  ///
  /// In es, this message translates to:
  /// **'No encontramos la categoría. Puedes agregarlo después'**
  String get onboardingErrorCategory;

  /// No description provided for @onboardingCountryTitle.
  ///
  /// In es, this message translates to:
  /// **'¿En qué país vives?'**
  String get onboardingCountryTitle;

  /// No description provided for @onboardingCountrySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Con tu país sugerimos tu moneda y tus bancos'**
  String get onboardingCountrySubtitle;

  /// No description provided for @onboardingCountrySearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar país'**
  String get onboardingCountrySearch;

  /// No description provided for @onboardingCountryEmpty.
  ///
  /// In es, this message translates to:
  /// **'No encontramos ese país'**
  String get onboardingCountryEmpty;

  /// No description provided for @onboardingSuggestedCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda sugerida'**
  String get onboardingSuggestedCurrency;

  /// No description provided for @onboardingBanksCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin bancos} =1{1 banco} other{{count} bancos}}'**
  String onboardingBanksCount(int count);

  /// No description provided for @onboardingCurrencyTitle.
  ///
  /// In es, this message translates to:
  /// **'Let\'s map your money.'**
  String get onboardingCurrencyTitle;

  /// No description provided for @onboardingCurrencySubtitle.
  ///
  /// In es, this message translates to:
  /// **'Elige tu moneda base'**
  String get onboardingCurrencySubtitle;

  /// No description provided for @onboardingCurrencySuggestion.
  ///
  /// In es, this message translates to:
  /// **'Sugerida para {country}: {currency} ({symbol})'**
  String onboardingCurrencySuggestion(
    String country,
    String currency,
    String symbol,
  );

  /// No description provided for @onboardingCurrencyChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get onboardingCurrencyChange;

  /// No description provided for @onboardingCurrencySuggestedBadge.
  ///
  /// In es, this message translates to:
  /// **'SUGERIDA'**
  String get onboardingCurrencySuggestedBadge;

  /// No description provided for @onboardingCurrencyFreePlan.
  ///
  /// In es, this message translates to:
  /// **'Con el plan Gratis usas 1 moneda.'**
  String get onboardingCurrencyFreePlan;

  /// No description provided for @onboardingCurrencySeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver las {count} monedas'**
  String onboardingCurrencySeeAll(int count);

  /// No description provided for @onboardingCurrencySeeLess.
  ///
  /// In es, this message translates to:
  /// **'Ver menos'**
  String get onboardingCurrencySeeLess;

  /// No description provided for @onboardingCurrencyNoConversion.
  ///
  /// In es, this message translates to:
  /// **'Puedes tener cuentas en otras monedas. MoneyMap no convierte entre ellas'**
  String get onboardingCurrencyNoConversion;

  /// No description provided for @onboardingAccountsTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde está tu dinero?'**
  String get onboardingAccountsTitle;

  /// No description provided for @onboardingAccountsSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu efectivo y las tarjetas que usas'**
  String get onboardingAccountsSubtitle;

  /// No description provided for @onboardingCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get onboardingCash;

  /// No description provided for @onboardingCashLabel.
  ///
  /// In es, this message translates to:
  /// **'Saldo de efectivo en {currency}'**
  String onboardingCashLabel(String currency);

  /// No description provided for @onboardingCards.
  ///
  /// In es, this message translates to:
  /// **'Tus tarjetas'**
  String get onboardingCards;

  /// No description provided for @onboardingCardsFreeChip.
  ///
  /// In es, this message translates to:
  /// **'Gratis · 1 tarjeta'**
  String get onboardingCardsFreeChip;

  /// No description provided for @onboardingBankSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar banco o billetera'**
  String get onboardingBankSearch;

  /// No description provided for @onboardingBankCustom.
  ///
  /// In es, this message translates to:
  /// **'Personalizado'**
  String get onboardingBankCustom;

  /// No description provided for @onboardingErrorAmount.
  ///
  /// In es, this message translates to:
  /// **'Revisa el monto: tiene más decimales de los que usa la moneda'**
  String get onboardingErrorAmount;

  /// No description provided for @onboardingErrorValidation.
  ///
  /// In es, this message translates to:
  /// **'Revisa los datos e intenta de nuevo'**
  String get onboardingErrorValidation;

  /// No description provided for @onboardingErrorIncomplete.
  ///
  /// In es, this message translates to:
  /// **'Falta un paso: te llevamos a completarlo'**
  String get onboardingErrorIncomplete;

  /// No description provided for @onboardingBankOthers.
  ///
  /// In es, this message translates to:
  /// **'Otros'**
  String get onboardingBankOthers;

  /// No description provided for @onboardingBankAllTitle.
  ///
  /// In es, this message translates to:
  /// **'Bancos y billeteras'**
  String get onboardingBankAllTitle;

  /// No description provided for @onboardingCardSaved.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta agregada'**
  String get onboardingCardSaved;

  /// No description provided for @onboardingCardSavedSemantics.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta {bank} terminada en {last4}, agregada'**
  String onboardingCardSavedSemantics(String bank, String last4);

  /// No description provided for @onboardingCardsFreeNote.
  ///
  /// In es, this message translates to:
  /// **'Plan Gratis: 1 tarjeta de 1 entidad. Para más, mira los planes'**
  String get onboardingCardsFreeNote;

  /// No description provided for @onboardingCardBankName.
  ///
  /// In es, this message translates to:
  /// **'Banco o billetera'**
  String get onboardingCardBankName;

  /// No description provided for @onboardingCardLast4.
  ///
  /// In es, this message translates to:
  /// **'Últimos 4 dígitos'**
  String get onboardingCardLast4;

  /// No description provided for @onboardingCardLast4Invalid.
  ///
  /// In es, this message translates to:
  /// **'Son 4 números'**
  String get onboardingCardLast4Invalid;

  /// No description provided for @onboardingCardLast4Required.
  ///
  /// In es, this message translates to:
  /// **'Escribe los últimos 4 dígitos'**
  String get onboardingCardLast4Required;

  /// No description provided for @onboardingCardBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo actual'**
  String get onboardingCardBalance;

  /// No description provided for @onboardingCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu tarjeta'**
  String get onboardingCardTitle;

  /// No description provided for @onboardingCustomCardTitle.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta personalizada'**
  String get onboardingCustomCardTitle;

  /// No description provided for @onboardingCardEntity.
  ///
  /// In es, this message translates to:
  /// **'Entidad'**
  String get onboardingCardEntity;

  /// No description provided for @onboardingCardWriteManual.
  ///
  /// In es, this message translates to:
  /// **'Escribir manual'**
  String get onboardingCardWriteManual;

  /// No description provided for @onboardingCardFromCatalog.
  ///
  /// In es, this message translates to:
  /// **'Elegir del catálogo'**
  String get onboardingCardFromCatalog;

  /// No description provided for @onboardingCardChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get onboardingCardChange;

  /// No description provided for @onboardingCardDefaultBank.
  ///
  /// In es, this message translates to:
  /// **'Mi banco'**
  String get onboardingCardDefaultBank;

  /// No description provided for @onboardingCardPreviewBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo'**
  String get onboardingCardPreviewBalance;

  /// No description provided for @onboardingCardSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar tarjeta'**
  String get onboardingCardSave;

  /// No description provided for @onboardingCashOnly.
  ///
  /// In es, this message translates to:
  /// **'Solo efectivo por ahora'**
  String get onboardingCashOnly;

  /// No description provided for @onboardingPeriodTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cada cuánto planificas?'**
  String get onboardingPeriodTitle;

  /// No description provided for @onboardingPeriodSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Así calculamos cuánto te queda libre en cada periodo'**
  String get onboardingPeriodSubtitle;

  /// No description provided for @onboardingPeriodWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semanal'**
  String get onboardingPeriodWeekly;

  /// No description provided for @onboardingPeriodWeeklyDetail.
  ///
  /// In es, this message translates to:
  /// **'Cada lunes'**
  String get onboardingPeriodWeeklyDetail;

  /// No description provided for @onboardingPeriodSemiMonthly.
  ///
  /// In es, this message translates to:
  /// **'Quincenal'**
  String get onboardingPeriodSemiMonthly;

  /// No description provided for @onboardingPeriodSemiMonthlyDetail.
  ///
  /// In es, this message translates to:
  /// **'Días 1 y 15'**
  String get onboardingPeriodSemiMonthlyDetail;

  /// No description provided for @onboardingPeriodMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get onboardingPeriodMonthly;

  /// No description provided for @onboardingPeriodMonthlyDetail.
  ///
  /// In es, this message translates to:
  /// **'Día 1 de cada mes'**
  String get onboardingPeriodMonthlyDetail;

  /// No description provided for @onboardingSkipIncomeAndExpenses.
  ///
  /// In es, this message translates to:
  /// **'Omitir ingreso y gastos'**
  String get onboardingSkipIncomeAndExpenses;

  /// No description provided for @onboardingCardName.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta {bank}'**
  String onboardingCardName(String bank);

  /// No description provided for @onboardingTotalAvailable.
  ///
  /// In es, this message translates to:
  /// **'Total disponible'**
  String get onboardingTotalAvailable;

  /// No description provided for @onboardingIncomeTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto recibes al mes?'**
  String get onboardingIncomeTitle;

  /// No description provided for @onboardingOptional.
  ///
  /// In es, this message translates to:
  /// **'Opcional. Puedes agregarlo después.'**
  String get onboardingOptional;

  /// No description provided for @onboardingIncomeLabel.
  ///
  /// In es, this message translates to:
  /// **'Ingreso mensual en {currency}'**
  String onboardingIncomeLabel(String currency);

  /// No description provided for @onboardingIncomeMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cada mes'**
  String get onboardingIncomeMonthly;

  /// No description provided for @onboardingIncomeOther.
  ///
  /// In es, this message translates to:
  /// **'Otro ingreso'**
  String get onboardingIncomeOther;

  /// No description provided for @onboardingIncomeFallback.
  ///
  /// In es, this message translates to:
  /// **'Ingreso mensual'**
  String get onboardingIncomeFallback;

  /// No description provided for @onboardingExpensesTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus gastos fijos del mes'**
  String get onboardingExpensesTitle;

  /// No description provided for @onboardingExpensesSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Opcional. Puedes agregarlos después.'**
  String get onboardingExpensesSubtitle;

  /// No description provided for @onboardingExpenseAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar gasto fijo'**
  String get onboardingExpenseAdd;

  /// No description provided for @onboardingExpenseName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del gasto'**
  String get onboardingExpenseName;

  /// No description provided for @onboardingExpenseAmountLabel.
  ///
  /// In es, this message translates to:
  /// **'Monto de {name}'**
  String onboardingExpenseAmountLabel(String name);

  /// No description provided for @onboardingExpenseFallback.
  ///
  /// In es, this message translates to:
  /// **'Gasto fijo'**
  String get onboardingExpenseFallback;

  /// No description provided for @onboardingCommittedMonth.
  ///
  /// In es, this message translates to:
  /// **'Comprometido al mes'**
  String get onboardingCommittedMonth;

  /// No description provided for @onboardingSeeMoneyMap.
  ///
  /// In es, this message translates to:
  /// **'Ver mi MoneyMap'**
  String get onboardingSeeMoneyMap;

  /// No description provided for @onboardingReadyTitle.
  ///
  /// In es, this message translates to:
  /// **'Your MoneyMap is ready'**
  String get onboardingReadyTitle;

  /// No description provided for @onboardingSafeToSpend.
  ///
  /// In es, this message translates to:
  /// **'Safe to Spend'**
  String get onboardingSafeToSpend;

  /// No description provided for @onboardingIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get onboardingIncome;

  /// No description provided for @onboardingCommitted.
  ///
  /// In es, this message translates to:
  /// **'Comprometido'**
  String get onboardingCommitted;

  /// No description provided for @onboardingBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo'**
  String get onboardingBalance;

  /// No description provided for @onboardingGoalsLater.
  ///
  /// In es, this message translates to:
  /// **'Metas después'**
  String get onboardingGoalsLater;

  /// No description provided for @onboardingBudgetsLater.
  ///
  /// In es, this message translates to:
  /// **'Presupuestos después'**
  String get onboardingBudgetsLater;

  /// No description provided for @onboardingFirstExpense.
  ///
  /// In es, this message translates to:
  /// **'Registrar mi primer gasto'**
  String get onboardingFirstExpense;

  /// No description provided for @onboardingGoToMap.
  ///
  /// In es, this message translates to:
  /// **'Ir al Map'**
  String get onboardingGoToMap;

  /// No description provided for @onboardingAmountInvalid.
  ///
  /// In es, this message translates to:
  /// **'Revisa el monto'**
  String get onboardingAmountInvalid;

  /// No description provided for @onboardingAmountTooLarge.
  ///
  /// In es, this message translates to:
  /// **'El monto es demasiado grande'**
  String get onboardingAmountTooLarge;

  /// No description provided for @onboardingAmountZero.
  ///
  /// In es, this message translates to:
  /// **'Escribe un monto mayor a 0'**
  String get onboardingAmountZero;

  /// No description provided for @onboardingCardNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el nombre del banco o billetera'**
  String get onboardingCardNameRequired;

  /// No description provided for @onboardingExpenseNameRequired.
  ///
  /// In es, this message translates to:
  /// **'Ponle un nombre al gasto'**
  String get onboardingExpenseNameRequired;

  /// No description provided for @onboardingNameTooLong.
  ///
  /// In es, this message translates to:
  /// **'Es demasiado largo'**
  String get onboardingNameTooLong;

  /// No description provided for @nameNeedsText.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre con letras o números, no solo símbolos o emojis'**
  String get nameNeedsText;

  /// No description provided for @onboardingClearSearch.
  ///
  /// In es, this message translates to:
  /// **'Borrar búsqueda'**
  String get onboardingClearSearch;

  /// No description provided for @commonRetry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get commonRetry;

  /// No description provided for @placeholderPlansTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes'**
  String get placeholderPlansTitle;

  /// No description provided for @accountsTitle.
  ///
  /// In es, this message translates to:
  /// **'Cuentas'**
  String get accountsTitle;

  /// No description provided for @accountsNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva cuenta'**
  String get accountsNew;

  /// No description provided for @accountsNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva cuenta'**
  String get accountsNewTitle;

  /// No description provided for @accountsEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar cuenta'**
  String get accountsEditTitle;

  /// No description provided for @accountsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes cuentas. Crea tu efectivo o tu tarjeta para empezar.'**
  String get accountsEmpty;

  /// No description provided for @accountsNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos esta cuenta.'**
  String get accountsNotFound;

  /// No description provided for @accountsDefault.
  ///
  /// In es, this message translates to:
  /// **'Por defecto'**
  String get accountsDefault;

  /// No description provided for @accountsTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de cuenta'**
  String get accountsTypeLabel;

  /// No description provided for @accountsTypeCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get accountsTypeCash;

  /// No description provided for @accountsTypeCard.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get accountsTypeCard;

  /// No description provided for @accountsName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get accountsName;

  /// No description provided for @accountsNameHintCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get accountsNameHintCash;

  /// No description provided for @accountsNameHintCard.
  ///
  /// In es, this message translates to:
  /// **'Visa BNB'**
  String get accountsNameHintCard;

  /// No description provided for @accountsBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo actual'**
  String get accountsBalance;

  /// No description provided for @accountsCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get accountsCurrency;

  /// No description provided for @accountsCurrencyHint.
  ///
  /// In es, this message translates to:
  /// **'La moneda solo se corrige mientras la cuenta no tenga movimientos.'**
  String get accountsCurrencyHint;

  /// No description provided for @accountsCurrencySearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar por código o nombre'**
  String get accountsCurrencySearch;

  /// No description provided for @accountsCurrencyNoMatch.
  ///
  /// In es, this message translates to:
  /// **'No hay monedas con ese nombre'**
  String get accountsCurrencyNoMatch;

  /// No description provided for @accountsMyCurrencies.
  ///
  /// In es, this message translates to:
  /// **'Mis monedas'**
  String get accountsMyCurrencies;

  /// No description provided for @accountsOtherCurrencies.
  ///
  /// In es, this message translates to:
  /// **'Otras monedas'**
  String get accountsOtherCurrencies;

  /// No description provided for @accountsMainCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda principal'**
  String get accountsMainCurrency;

  /// No description provided for @accountsLast4.
  ///
  /// In es, this message translates to:
  /// **'Últimos 4'**
  String get accountsLast4;

  /// No description provided for @accountsBank.
  ///
  /// In es, this message translates to:
  /// **'Entidad financiera'**
  String get accountsBank;

  /// No description provided for @accountsBankHint.
  ///
  /// In es, this message translates to:
  /// **'Elige tu banco'**
  String get accountsBankHint;

  /// No description provided for @accountsSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get accountsSave;

  /// No description provided for @accountsSeePlans.
  ///
  /// In es, this message translates to:
  /// **'Ver planes'**
  String get accountsSeePlans;

  /// No description provided for @accountsCreateAnother.
  ///
  /// In es, this message translates to:
  /// **'Crear otra cuenta'**
  String get accountsCreateAnother;

  /// No description provided for @accountsErrorNameEmpty.
  ///
  /// In es, this message translates to:
  /// **'Ponle un nombre a la cuenta'**
  String get accountsErrorNameEmpty;

  /// No description provided for @accountsErrorNameTooLong.
  ///
  /// In es, this message translates to:
  /// **'Es demasiado largo'**
  String get accountsErrorNameTooLong;

  /// No description provided for @accountsErrorLast4.
  ///
  /// In es, this message translates to:
  /// **'Escribe los 4 últimos dígitos'**
  String get accountsErrorLast4;

  /// No description provided for @accountsErrorBank.
  ///
  /// In es, this message translates to:
  /// **'Elige la entidad financiera'**
  String get accountsErrorBank;

  /// No description provided for @accountsErrorAmount.
  ///
  /// In es, this message translates to:
  /// **'Revisa el monto'**
  String get accountsErrorAmount;

  /// No description provided for @accountsErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Tu plan no permite más tarjetas'**
  String get accountsErrorPlanLimit;

  /// No description provided for @accountsErrorNameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una cuenta con ese nombre'**
  String get accountsErrorNameTaken;

  /// No description provided for @accountsErrorCurrencyLocked.
  ///
  /// In es, this message translates to:
  /// **'Esta cuenta ya tiene movimientos: su moneda no se cambia. Crea otra cuenta en esa moneda.'**
  String get accountsErrorCurrencyLocked;

  /// No description provided for @accountsErrorCurrencyUnavailable.
  ///
  /// In es, this message translates to:
  /// **'Esa moneda ya no está disponible'**
  String get accountsErrorCurrencyUnavailable;

  /// No description provided for @accountsErrorValidation.
  ///
  /// In es, this message translates to:
  /// **'Revisa los datos de la cuenta'**
  String get accountsErrorValidation;

  /// No description provided for @quickAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get quickAddTitle;

  /// No description provided for @quickAddKind.
  ///
  /// In es, this message translates to:
  /// **'Tipo de movimiento'**
  String get quickAddKind;

  /// No description provided for @quickAddExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get quickAddExpense;

  /// No description provided for @quickAddIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get quickAddIncome;

  /// No description provided for @quickAddAmountLabel.
  ///
  /// In es, this message translates to:
  /// **'Monto: {amount}'**
  String quickAddAmountLabel(String amount);

  /// No description provided for @quickAddCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get quickAddCategory;

  /// No description provided for @quickAddMoreCategories.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get quickAddMoreCategories;

  /// No description provided for @quickAddKeypad.
  ///
  /// In es, this message translates to:
  /// **'Teclado numérico'**
  String get quickAddKeypad;

  /// No description provided for @quickAddComma.
  ///
  /// In es, this message translates to:
  /// **'Coma decimal'**
  String get quickAddComma;

  /// No description provided for @quickAddDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get quickAddDelete;

  /// No description provided for @quickAddToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get quickAddToday;

  /// No description provided for @quickAddSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get quickAddSave;

  /// No description provided for @quickAddDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get quickAddDescription;

  /// No description provided for @quickAddDescriptionHint.
  ///
  /// In es, this message translates to:
  /// **'Ej.: Almuerzo con el equipo'**
  String get quickAddDescriptionHint;

  /// No description provided for @descriptionTooLong.
  ///
  /// In es, this message translates to:
  /// **'La descripción puede tener hasta 200 caracteres'**
  String get descriptionTooLong;

  /// No description provided for @quickAddSavedExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto registrado'**
  String get quickAddSavedExpense;

  /// No description provided for @quickAddSavedIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso registrado'**
  String get quickAddSavedIncome;

  /// No description provided for @quickAddReceiptFailed.
  ///
  /// In es, this message translates to:
  /// **'Gasto registrado, pero no pudimos subir el comprobante. Adjúntalo desde el gasto.'**
  String get quickAddReceiptFailed;

  /// No description provided for @quickAddNoAccounts.
  ///
  /// In es, this message translates to:
  /// **'Para registrar un movimiento, primero crea una cuenta.'**
  String get quickAddNoAccounts;

  /// No description provided for @quickAddErrorNetwork.
  ///
  /// In es, this message translates to:
  /// **'Sin conexión. Tus datos siguen acá: toca Guardar para reintentar.'**
  String get quickAddErrorNetwork;

  /// No description provided for @quickAddErrorCurrencyMismatch.
  ///
  /// In es, this message translates to:
  /// **'Ese monto no va en la moneda de esta cuenta'**
  String get quickAddErrorCurrencyMismatch;

  /// No description provided for @movementsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no registraste movimientos. Toca + para el primero.'**
  String get movementsEmpty;

  /// No description provided for @movementsNoMatch.
  ///
  /// In es, this message translates to:
  /// **'No hay movimientos con este filtro.'**
  String get movementsNoMatch;

  /// No description provided for @movementsToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get movementsToday;

  /// No description provided for @movementsYesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get movementsYesterday;

  /// No description provided for @movementsMore.
  ///
  /// In es, this message translates to:
  /// **'Ver más'**
  String get movementsMore;

  /// No description provided for @movementsLoading.
  ///
  /// In es, this message translates to:
  /// **'Cargando…'**
  String get movementsLoading;

  /// No description provided for @movementsAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get movementsAll;

  /// No description provided for @movementsExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get movementsExpenses;

  /// No description provided for @movementsIncomes.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get movementsIncomes;

  /// No description provided for @movementsTransfers.
  ///
  /// In es, this message translates to:
  /// **'Transferencias'**
  String get movementsTransfers;

  /// No description provided for @movementsGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get movementsGoals;

  /// No description provided for @movementsGoalContribution.
  ///
  /// In es, this message translates to:
  /// **'Aporte a {goal}'**
  String movementsGoalContribution(String goal);

  /// No description provided for @movementsGoalWithdrawal.
  ///
  /// In es, this message translates to:
  /// **'Retiro de {goal}'**
  String movementsGoalWithdrawal(String goal);

  /// No description provided for @movementsGoalsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay aportes ni retiros de metas con estos filtros.'**
  String get movementsGoalsEmpty;

  /// No description provided for @movementsAccountFilter.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por cuenta'**
  String get movementsAccountFilter;

  /// No description provided for @movementsAllAccounts.
  ///
  /// In es, this message translates to:
  /// **'Todas las cuentas'**
  String get movementsAllAccounts;

  /// No description provided for @movementsTransfer.
  ///
  /// In es, this message translates to:
  /// **'Transferencia'**
  String get movementsTransfer;

  /// No description provided for @movementsNoCategory.
  ///
  /// In es, this message translates to:
  /// **'Sin categoría'**
  String get movementsNoCategory;

  /// No description provided for @movementTitle.
  ///
  /// In es, this message translates to:
  /// **'Movimiento'**
  String get movementTitle;

  /// No description provided for @movementNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos este movimiento.'**
  String get movementNotFound;

  /// No description provided for @movementAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get movementAccount;

  /// No description provided for @movementOtherCurrency.
  ///
  /// In es, this message translates to:
  /// **'Para usar otra moneda, borra este movimiento y regístralo en una cuenta de esa moneda.'**
  String get movementOtherCurrency;

  /// No description provided for @movementDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get movementDate;

  /// No description provided for @movementDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get movementDescription;

  /// BUG-004: error when the description of a movement has no letters or digits
  ///
  /// In es, this message translates to:
  /// **'La descripción necesita letras o números, no solo símbolos o emojis'**
  String get movementDescriptionText;

  /// No description provided for @movementAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get movementAmount;

  /// No description provided for @movementSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get movementSave;

  /// No description provided for @movementDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar movimiento'**
  String get movementDelete;

  /// No description provided for @movementDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar este movimiento?'**
  String get movementDeleteTitle;

  /// No description provided for @movementDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'El monto vuelve al saldo de su cuenta.'**
  String get movementDeleteBody;

  /// No description provided for @movementDeleteCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get movementDeleteCancel;

  /// No description provided for @movementDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get movementDeleteConfirm;

  /// No description provided for @moneyFlowTitle.
  ///
  /// In es, this message translates to:
  /// **'Money Flow'**
  String get moneyFlowTitle;

  /// No description provided for @moneyFlowIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get moneyFlowIncome;

  /// No description provided for @moneyFlowNeeds.
  ///
  /// In es, this message translates to:
  /// **'Necesidades'**
  String get moneyFlowNeeds;

  /// No description provided for @moneyFlowLifestyle.
  ///
  /// In es, this message translates to:
  /// **'Estilo de vida'**
  String get moneyFlowLifestyle;

  /// No description provided for @moneyFlowGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get moneyFlowGoals;

  /// No description provided for @moneyFlowAvailable.
  ///
  /// In es, this message translates to:
  /// **'Disponible'**
  String get moneyFlowAvailable;

  /// No description provided for @moneyFlowNoAccounts.
  ///
  /// In es, this message translates to:
  /// **'Crea una cuenta para ver hacia dónde va tu dinero.'**
  String get moneyFlowNoAccounts;

  /// No description provided for @moneyFlowNoCategories.
  ///
  /// In es, this message translates to:
  /// **'Sin gastos en este grupo en el periodo.'**
  String get moneyFlowNoCategories;

  /// No description provided for @moneyFlowMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get moneyFlowMonth;

  /// No description provided for @goalsNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva meta'**
  String get goalsNew;

  /// No description provided for @goalsNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva meta'**
  String get goalsNewTitle;

  /// No description provided for @goalsEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar meta'**
  String get goalsEditTitle;

  /// No description provided for @goalsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes metas. Crea la primera para ver cómo avanza tu ahorro.'**
  String get goalsEmpty;

  /// No description provided for @goalsNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos esta meta.'**
  String get goalsNotFound;

  /// No description provided for @goalsAchieved.
  ///
  /// In es, this message translates to:
  /// **'Cumplida'**
  String get goalsAchieved;

  /// No description provided for @goalsPaused.
  ///
  /// In es, this message translates to:
  /// **'Pausada'**
  String get goalsPaused;

  /// No description provided for @goalsProgress.
  ///
  /// In es, this message translates to:
  /// **'Avance {percent} por ciento'**
  String goalsProgress(int percent);

  /// No description provided for @goalsPriority.
  ///
  /// In es, this message translates to:
  /// **'Prioridad'**
  String get goalsPriority;

  /// No description provided for @goalsPriority1.
  ///
  /// In es, this message translates to:
  /// **'Muy alta'**
  String get goalsPriority1;

  /// No description provided for @goalsPriority2.
  ///
  /// In es, this message translates to:
  /// **'Alta'**
  String get goalsPriority2;

  /// No description provided for @goalsPriority3.
  ///
  /// In es, this message translates to:
  /// **'Media'**
  String get goalsPriority3;

  /// No description provided for @goalsPriority4.
  ///
  /// In es, this message translates to:
  /// **'Baja'**
  String get goalsPriority4;

  /// No description provided for @goalsPriority5.
  ///
  /// In es, this message translates to:
  /// **'Muy baja'**
  String get goalsPriority5;

  /// No description provided for @goalsName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get goalsName;

  /// No description provided for @goalsNameHint.
  ///
  /// In es, this message translates to:
  /// **'Fondo de emergencia'**
  String get goalsNameHint;

  /// No description provided for @goalsTarget.
  ///
  /// In es, this message translates to:
  /// **'Monto objetivo'**
  String get goalsTarget;

  /// No description provided for @goalsDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha objetivo'**
  String get goalsDate;

  /// No description provided for @goalsNoDate.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha'**
  String get goalsNoDate;

  /// No description provided for @goalsCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear meta'**
  String get goalsCreate;

  /// No description provided for @goalsSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get goalsSave;

  /// No description provided for @goalsErrorName.
  ///
  /// In es, this message translates to:
  /// **'Ponle un nombre a la meta'**
  String get goalsErrorName;

  /// No description provided for @goalsErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Tu plan no permite más metas activas'**
  String get goalsErrorPlanLimit;

  /// No description provided for @goalsOf.
  ///
  /// In es, this message translates to:
  /// **'de'**
  String get goalsOf;

  /// No description provided for @goalsContribute.
  ///
  /// In es, this message translates to:
  /// **'Aportar'**
  String get goalsContribute;

  /// No description provided for @goalsContributeTo.
  ///
  /// In es, this message translates to:
  /// **'Aportar a {name}'**
  String goalsContributeTo(String name);

  /// No description provided for @goalsWithdraw.
  ///
  /// In es, this message translates to:
  /// **'Retirar'**
  String get goalsWithdraw;

  /// No description provided for @goalsWithdrawFrom.
  ///
  /// In es, this message translates to:
  /// **'Retirar de {name}'**
  String goalsWithdrawFrom(String name);

  /// No description provided for @goalsWithdrawAvailable.
  ///
  /// In es, this message translates to:
  /// **'Tiene ahorrado'**
  String get goalsWithdrawAvailable;

  /// No description provided for @goalsWithdrawTo.
  ///
  /// In es, this message translates to:
  /// **'¿A qué cuenta vuelve?'**
  String get goalsWithdrawTo;

  /// No description provided for @goalsContributeFrom.
  ///
  /// In es, this message translates to:
  /// **'¿De qué cuenta sale?'**
  String get goalsContributeFrom;

  /// No description provided for @goalsNoAccountIn.
  ///
  /// In es, this message translates to:
  /// **'No tienes una cuenta en {currency}.'**
  String goalsNoAccountIn(String currency);

  /// No description provided for @goalsErrorInsufficient.
  ///
  /// In es, this message translates to:
  /// **'No puedes sacar más de lo que tiene la meta'**
  String get goalsErrorInsufficient;

  /// No description provided for @goalsErrorAccountBalance.
  ///
  /// In es, this message translates to:
  /// **'La cuenta no tiene saldo suficiente'**
  String get goalsErrorAccountBalance;

  /// No description provided for @goalsContributeRemaining.
  ///
  /// In es, this message translates to:
  /// **'Le falta'**
  String get goalsContributeRemaining;

  /// No description provided for @goalsContributeComplete.
  ///
  /// In es, this message translates to:
  /// **'Completar meta'**
  String get goalsContributeComplete;

  /// No description provided for @goalsErrorExceedsRemaining.
  ///
  /// In es, this message translates to:
  /// **'La meta solo necesita lo que le falta: no puedes aportar más'**
  String get goalsErrorExceedsRemaining;

  /// No description provided for @goalsErrorClosed.
  ///
  /// In es, this message translates to:
  /// **'Esta meta ya está cumplida o archivada: no recibe más aportes'**
  String get goalsErrorClosed;

  /// No description provided for @goalsErrorCurrency.
  ///
  /// In es, this message translates to:
  /// **'La cuenta tiene que ser de la moneda de la meta'**
  String get goalsErrorCurrency;

  /// No description provided for @goalsDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar meta'**
  String get goalsDelete;

  /// No description provided for @goalsDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar {name}?'**
  String goalsDeleteTitle(String name);

  /// No description provided for @goalsDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Se borran la meta y sus aportes.'**
  String get goalsDeleteBody;

  /// No description provided for @goalsDeleteSavedTitle.
  ///
  /// In es, this message translates to:
  /// **'Esta meta tiene {amount} ahorrados'**
  String goalsDeleteSavedTitle(String amount);

  /// No description provided for @goalsDeleteSavedBody.
  ///
  /// In es, this message translates to:
  /// **'Elegí a qué cuenta vuelve el saldo antes de borrarla.'**
  String get goalsDeleteSavedBody;

  /// No description provided for @goalsDeleteWithdrawAndDelete.
  ///
  /// In es, this message translates to:
  /// **'Retirar y borrar'**
  String get goalsDeleteWithdrawAndDelete;

  /// No description provided for @goalsDeleteNoAccount.
  ///
  /// In es, this message translates to:
  /// **'No tienes una cuenta en {currency}. Crea una para devolver el saldo.'**
  String goalsDeleteNoAccount(String currency);

  /// No description provided for @goalsErrorHasSaved.
  ///
  /// In es, this message translates to:
  /// **'Esta meta tiene saldo. Retíralo a una cuenta antes de borrarla.'**
  String get goalsErrorHasSaved;

  /// No description provided for @loginBiometric.
  ///
  /// In es, this message translates to:
  /// **'Rostro o huella'**
  String get loginBiometric;

  /// No description provided for @unlockOfferTitle.
  ///
  /// In es, this message translates to:
  /// **'¿La próxima vez entras con tu rostro o tu huella?'**
  String get unlockOfferTitle;

  /// No description provided for @unlockOfferBody.
  ///
  /// In es, this message translates to:
  /// **'Tu teléfono verifica que eres tú. MoneyMap nunca ve ni guarda tu biometría.'**
  String get unlockOfferBody;

  /// No description provided for @unlockOfferEnableFace.
  ///
  /// In es, this message translates to:
  /// **'Activar rostro'**
  String get unlockOfferEnableFace;

  /// No description provided for @unlockOfferEnableFingerprint.
  ///
  /// In es, this message translates to:
  /// **'Activar huella'**
  String get unlockOfferEnableFingerprint;

  /// No description provided for @unlockOfferLater.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get unlockOfferLater;

  /// No description provided for @unlockHello.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String unlockHello(String name);

  /// No description provided for @unlockHelloAlone.
  ///
  /// In es, this message translates to:
  /// **'Hola'**
  String get unlockHelloAlone;

  /// No description provided for @unlockPrivacy.
  ///
  /// In es, this message translates to:
  /// **'Validado por tu teléfono · no guardamos biometría'**
  String get unlockPrivacy;

  /// No description provided for @unlockReason.
  ///
  /// In es, this message translates to:
  /// **'Abre tu sesión de MoneyMap'**
  String get unlockReason;

  /// No description provided for @unlockUseFace.
  ///
  /// In es, this message translates to:
  /// **'Usar rostro'**
  String get unlockUseFace;

  /// No description provided for @unlockUseFingerprint.
  ///
  /// In es, this message translates to:
  /// **'Usar huella'**
  String get unlockUseFingerprint;

  /// No description provided for @unlockPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get unlockPassword;

  /// No description provided for @settingsLogout.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get settingsLogout;

  /// No description provided for @settingsLogoutTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Cerrar sesión?'**
  String get settingsLogoutTitle;

  /// No description provided for @settingsLogoutBody.
  ///
  /// In es, this message translates to:
  /// **'Para volver a entrar en este teléfono vas a necesitar tu contraseña. El desbloqueo con rostro o huella se apaga.'**
  String get settingsLogoutBody;

  /// No description provided for @affordTitle.
  ///
  /// In es, this message translates to:
  /// **'Can I Afford It?'**
  String get affordTitle;

  /// No description provided for @affordAmount.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto cuesta?'**
  String get affordAmount;

  /// No description provided for @affordCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get affordCategory;

  /// No description provided for @affordNoCategory.
  ///
  /// In es, this message translates to:
  /// **'Sin categoría'**
  String get affordNoCategory;

  /// No description provided for @affordAnalyze.
  ///
  /// In es, this message translates to:
  /// **'Analizar'**
  String get affordAnalyze;

  /// No description provided for @affordYesTitle.
  ///
  /// In es, this message translates to:
  /// **'Sí te alcanza'**
  String get affordYesTitle;

  /// No description provided for @affordYesLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedarían {amount} después de todo'**
  String affordYesLeft(String amount);

  /// No description provided for @affordNotYetTitle.
  ///
  /// In es, this message translates to:
  /// **'Todavía no te alcanza'**
  String get affordNotYetTitle;

  /// No description provided for @affordNotYetMissing.
  ///
  /// In es, this message translates to:
  /// **'Te faltan {amount}'**
  String affordNotYetMissing(String amount);

  /// No description provided for @affordAvailable.
  ///
  /// In es, this message translates to:
  /// **'Disponible para esta compra'**
  String get affordAvailable;

  /// No description provided for @affordBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo hoy'**
  String get affordBalance;

  /// No description provided for @affordPending.
  ///
  /// In es, this message translates to:
  /// **'Por pagar'**
  String get affordPending;

  /// No description provided for @affordPlannedSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro planificado'**
  String get affordPlannedSavings;

  /// No description provided for @affordGoalContributions.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get affordGoalContributions;

  /// No description provided for @affordSafeToSpend.
  ///
  /// In es, this message translates to:
  /// **'Safe to Spend'**
  String get affordSafeToSpend;

  /// No description provided for @affordIncomeInPeriod.
  ///
  /// In es, this message translates to:
  /// **'Ingresos que faltan'**
  String get affordIncomeInPeriod;

  /// No description provided for @affordVariableLeft.
  ///
  /// In es, this message translates to:
  /// **'Gasto variable restante'**
  String get affordVariableLeft;

  /// No description provided for @affordBreakdownNote.
  ///
  /// In es, this message translates to:
  /// **'Solo restamos el gasto variable de los días que quedan del periodo.'**
  String get affordBreakdownNote;

  /// No description provided for @affordGoalDelay.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin atraso} =1{Se atrasa 1 mes} other{Se atrasa {count} meses}}'**
  String affordGoalDelay(int count);

  /// No description provided for @affordGoalNoPace.
  ///
  /// In es, this message translates to:
  /// **'Sin ritmo de ahorro'**
  String get affordGoalNoPace;

  /// No description provided for @affordNotYetWhen.
  ///
  /// In es, this message translates to:
  /// **'Podrías comprarlo en {month}'**
  String affordNotYetWhen(String month);

  /// No description provided for @affordCurveToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get affordCurveToday;

  /// No description provided for @affordCurveSavings.
  ///
  /// In es, this message translates to:
  /// **'Tu ahorro'**
  String get affordCurveSavings;

  /// No description provided for @affordCurvePrice.
  ///
  /// In es, this message translates to:
  /// **'Precio'**
  String get affordCurvePrice;

  /// No description provided for @affordCurveNote.
  ///
  /// In es, this message translates to:
  /// **'La curva empieza en lo disponible, no en el saldo: ya cuenta el sueldo que falta llegar.'**
  String get affordCurveNote;

  /// No description provided for @affordCurveSemantics.
  ///
  /// In es, this message translates to:
  /// **'Tu ahorro sube {surplus} al mes y llega a {amount} en {month}'**
  String affordCurveSemantics(String surplus, String amount, String month);

  /// No description provided for @affordNotYetNoSurplus.
  ///
  /// In es, this message translates to:
  /// **'Con tus ingresos y gastos actuales no se junta. Ajusta tus recurrentes o tu ahorro para ver una fecha.'**
  String get affordNotYetNoSurplus;

  /// No description provided for @affordGoalsInfo.
  ///
  /// In es, this message translates to:
  /// **'Si lo pagaras con tus metas:'**
  String get affordGoalsInfo;

  /// No description provided for @affordLimitedHistory.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay meses completos de historial: el gasto variable se estima con lo que va del mes.'**
  String get affordLimitedHistory;

  /// No description provided for @affordMonthly.
  ///
  /// In es, this message translates to:
  /// **'Al mes'**
  String get affordMonthly;

  /// No description provided for @affordPeriod.
  ///
  /// In es, this message translates to:
  /// **'Del {start} al {end}'**
  String affordPeriod(String start, String end);

  /// No description provided for @affordMonthlyIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get affordMonthlyIncome;

  /// No description provided for @affordMonthlyExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get affordMonthlyExpenses;

  /// No description provided for @affordMonthlyGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get affordMonthlyGoals;

  /// No description provided for @affordMonthlySavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro'**
  String get affordMonthlySavings;

  /// No description provided for @affordMonthlySurplus.
  ///
  /// In es, this message translates to:
  /// **'Te sobran'**
  String get affordMonthlySurplus;

  /// No description provided for @affordEstimate.
  ///
  /// In es, this message translates to:
  /// **'Es una estimación, no un consejo.'**
  String get affordEstimate;

  /// No description provided for @affordEmpty.
  ///
  /// In es, this message translates to:
  /// **'Escribe el precio y toca Analizar para ver si te alcanza después de tus ingresos y gastos. No se guarda nada.'**
  String get affordEmpty;

  /// No description provided for @storyTitle.
  ///
  /// In es, this message translates to:
  /// **'Money Story'**
  String get storyTitle;

  /// No description provided for @storyEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tu primera Money Story llega cuando cierre el mes.'**
  String get storyEmpty;

  /// No description provided for @storyFirstMonth.
  ///
  /// In es, this message translates to:
  /// **'Es tu primer mes en esta moneda: todavía no hay un mes anterior para comparar.'**
  String get storyFirstMonth;

  /// No description provided for @storyRate.
  ///
  /// In es, this message translates to:
  /// **'ahorro'**
  String get storyRate;

  /// No description provided for @storyRateLabel.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste el {rate} de lo que entró'**
  String storyRateLabel(String rate);

  /// No description provided for @storyIncome.
  ///
  /// In es, this message translates to:
  /// **'Ganaste'**
  String get storyIncome;

  /// No description provided for @storyExpense.
  ///
  /// In es, this message translates to:
  /// **'Gastaste'**
  String get storyExpense;

  /// No description provided for @storySavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste'**
  String get storySavings;

  /// No description provided for @storyDeficit.
  ///
  /// In es, this message translates to:
  /// **'Saliste de más'**
  String get storyDeficit;

  /// No description provided for @storyMapEntry.
  ///
  /// In es, this message translates to:
  /// **'Cómo te fue el mes pasado'**
  String get storyMapEntry;

  /// No description provided for @storyVersus.
  ///
  /// In es, this message translates to:
  /// **'Vs. {month}'**
  String storyVersus(String month);

  /// No description provided for @storySavingsRow.
  ///
  /// In es, this message translates to:
  /// **'Ahorro'**
  String get storySavingsRow;

  /// No description provided for @storySame.
  ///
  /// In es, this message translates to:
  /// **'= igual'**
  String get storySame;

  /// No description provided for @storyTopBefore.
  ///
  /// In es, this message translates to:
  /// **'Mayor gasto en el mes anterior · {category}'**
  String storyTopBefore(String category);

  /// No description provided for @storyGoalsBefore.
  ///
  /// In es, this message translates to:
  /// **'Aportes a metas en el mes anterior'**
  String get storyGoalsBefore;

  /// No description provided for @storySummary.
  ///
  /// In es, this message translates to:
  /// **'En {month} entraron {income} y salieron {expense}.'**
  String storySummary(String month, String income, String expense);

  /// No description provided for @storySaved.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste {savings}: el {rate} % de lo que entró.'**
  String storySaved(String savings, String rate);

  /// No description provided for @storyOverspent.
  ///
  /// In es, this message translates to:
  /// **'Salieron {deficit} más de lo que entró. Aquí hay algo que quizás quieras mirar.'**
  String storyOverspent(String deficit);

  /// No description provided for @storyBalanced.
  ///
  /// In es, this message translates to:
  /// **'Salió lo mismo que entró.'**
  String get storyBalanced;

  /// No description provided for @storyTopCategory.
  ///
  /// In es, this message translates to:
  /// **'Tu mayor gasto fue {category}: {amount}.'**
  String storyTopCategory(String category, String amount);

  /// No description provided for @storyGoalsContributed.
  ///
  /// In es, this message translates to:
  /// **'Aportaste {amount} a tus metas.'**
  String storyGoalsContributed(String amount);

  /// No description provided for @storyIncomeUp.
  ///
  /// In es, this message translates to:
  /// **'Entraron {difference} más que en {month}.'**
  String storyIncomeUp(String difference, String month);

  /// No description provided for @storyIncomeDown.
  ///
  /// In es, this message translates to:
  /// **'Entraron {difference} menos que en {month}.'**
  String storyIncomeDown(String difference, String month);

  /// No description provided for @storyIncomeSame.
  ///
  /// In es, this message translates to:
  /// **'Entró lo mismo que en {month}.'**
  String storyIncomeSame(String month);

  /// No description provided for @storySavingsUp.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste {difference} más que en {month}.'**
  String storySavingsUp(String difference, String month);

  /// No description provided for @storySavingsDown.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste {difference} menos que en {month}.'**
  String storySavingsDown(String difference, String month);

  /// No description provided for @storySavingsSame.
  ///
  /// In es, this message translates to:
  /// **'Ahorraste lo mismo que en {month}.'**
  String storySavingsSame(String month);

  /// No description provided for @settingsPersonalization.
  ///
  /// In es, this message translates to:
  /// **'Personalización'**
  String get settingsPersonalization;

  /// No description provided for @settingsCategories.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get settingsCategories;

  /// No description provided for @settingsBiometric.
  ///
  /// In es, this message translates to:
  /// **'Rostro o huella'**
  String get settingsBiometric;

  /// No description provided for @settingsPassword.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get settingsPassword;

  /// No description provided for @settingsProfile.
  ///
  /// In es, this message translates to:
  /// **'Perfil'**
  String get settingsProfile;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In es, this message translates to:
  /// **'No pudimos guardar el cambio. Intenta de nuevo'**
  String get settingsSaveFailed;

  /// No description provided for @settingsTheme.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get settingsTheme;

  /// No description provided for @settingsThemeSystem.
  ///
  /// In es, this message translates to:
  /// **'Del teléfono'**
  String get settingsThemeSystem;

  /// No description provided for @settingsThemeLight.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get settingsThemeLight;

  /// No description provided for @settingsThemeDark.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get settingsThemeDark;

  /// No description provided for @settingsAccent.
  ///
  /// In es, this message translates to:
  /// **'Color de acento'**
  String get settingsAccent;

  /// No description provided for @settingsPrivateMode.
  ///
  /// In es, this message translates to:
  /// **'Abrir con los montos ocultos'**
  String get settingsPrivateMode;

  /// No description provided for @settingsPrivateModeHint.
  ///
  /// In es, this message translates to:
  /// **'Se muestran \"•••\" hasta que toques el ojo'**
  String get settingsPrivateModeHint;

  /// No description provided for @settingsWeekStart.
  ///
  /// In es, this message translates to:
  /// **'La semana empieza el'**
  String get settingsWeekStart;

  /// No description provided for @settingsWeekMonday.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get settingsWeekMonday;

  /// No description provided for @settingsWeekSunday.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get settingsWeekSunday;

  /// No description provided for @settingsWeekStartHint.
  ///
  /// In es, this message translates to:
  /// **'Define con qué día arranca tu semana. Se usa en calendarios y resúmenes semanales.'**
  String get settingsWeekStartHint;

  /// No description provided for @settingsLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// No description provided for @settingsLanguageHint.
  ///
  /// In es, this message translates to:
  /// **'Se aplica al instante. Con \"Sistema\" se usa el idioma del teléfono.'**
  String get settingsLanguageHint;

  /// No description provided for @settingsLanguageOnly.
  ///
  /// In es, this message translates to:
  /// **'Por ahora MoneyMap está solo en español.'**
  String get settingsLanguageOnly;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get settingsLanguageSystem;

  /// No description provided for @settingsLanguageSpanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get settingsLanguageSpanish;

  /// No description provided for @settingsLanguageEnglish.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get settingsLanguageEnglish;

  /// No description provided for @settingsLanguagePortuguese.
  ///
  /// In es, this message translates to:
  /// **'Português'**
  String get settingsLanguagePortuguese;

  /// No description provided for @settingsLanguageFrench.
  ///
  /// In es, this message translates to:
  /// **'Français'**
  String get settingsLanguageFrench;

  /// No description provided for @settingsLanguageItalian.
  ///
  /// In es, this message translates to:
  /// **'Italiano'**
  String get settingsLanguageItalian;

  /// No description provided for @settingsLanguageGerman.
  ///
  /// In es, this message translates to:
  /// **'Deutsch'**
  String get settingsLanguageGerman;

  /// No description provided for @settingsLanguageDutch.
  ///
  /// In es, this message translates to:
  /// **'Nederlands'**
  String get settingsLanguageDutch;

  /// No description provided for @settingsLanguagePolish.
  ///
  /// In es, this message translates to:
  /// **'Polski'**
  String get settingsLanguagePolish;

  /// No description provided for @settingsLanguageSwedish.
  ///
  /// In es, this message translates to:
  /// **'Svenska'**
  String get settingsLanguageSwedish;

  /// No description provided for @settingsLanguageRomanian.
  ///
  /// In es, this message translates to:
  /// **'Română'**
  String get settingsLanguageRomanian;

  /// No description provided for @profileFirstName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get profileFirstName;

  /// No description provided for @profileLastName.
  ///
  /// In es, this message translates to:
  /// **'Apellido'**
  String get profileLastName;

  /// No description provided for @profileDisplayName.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo quieres que te llamemos?'**
  String get profileDisplayName;

  /// No description provided for @profileEmail.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get profileEmail;

  /// No description provided for @profileCountry.
  ///
  /// In es, this message translates to:
  /// **'País'**
  String get profileCountry;

  /// No description provided for @profileCity.
  ///
  /// In es, this message translates to:
  /// **'Ciudad'**
  String get profileCity;

  /// No description provided for @profileOccupation.
  ///
  /// In es, this message translates to:
  /// **'Ocupación'**
  String get profileOccupation;

  /// No description provided for @profileRequired.
  ///
  /// In es, this message translates to:
  /// **'Este dato es obligatorio'**
  String get profileRequired;

  /// No description provided for @profileSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get profileSave;

  /// No description provided for @occupationStudent.
  ///
  /// In es, this message translates to:
  /// **'Estudiante'**
  String get occupationStudent;

  /// No description provided for @occupationEmployee.
  ///
  /// In es, this message translates to:
  /// **'Empleado'**
  String get occupationEmployee;

  /// No description provided for @occupationSelfEmployed.
  ///
  /// In es, this message translates to:
  /// **'Independiente'**
  String get occupationSelfEmployed;

  /// No description provided for @occupationEntrepreneur.
  ///
  /// In es, this message translates to:
  /// **'Emprendedor'**
  String get occupationEntrepreneur;

  /// No description provided for @occupationUnemployed.
  ///
  /// In es, this message translates to:
  /// **'Sin empleo'**
  String get occupationUnemployed;

  /// No description provided for @occupationRetired.
  ///
  /// In es, this message translates to:
  /// **'Jubilado'**
  String get occupationRetired;

  /// No description provided for @occupationOther.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get occupationOther;

  /// No description provided for @categoriesNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get categoriesNew;

  /// No description provided for @categoriesEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar categoría'**
  String get categoriesEdit;

  /// No description provided for @categoriesExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get categoriesExpenses;

  /// No description provided for @categoriesIncomes.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get categoriesIncomes;

  /// No description provided for @categoriesExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get categoriesExpense;

  /// No description provided for @categoriesIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get categoriesIncome;

  /// No description provided for @categoriesName.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get categoriesName;

  /// No description provided for @categoriesIcon.
  ///
  /// In es, this message translates to:
  /// **'Ícono'**
  String get categoriesIcon;

  /// No description provided for @categoriesColor.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get categoriesColor;

  /// No description provided for @categoriesDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar categoría'**
  String get categoriesDelete;

  /// No description provided for @categoriesDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar {name}?'**
  String categoriesDeleteTitle(String name);

  /// No description provided for @categoriesDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Sus movimientos no se pierden: quedan como \"Sin categoría\".'**
  String get categoriesDeleteBody;

  /// No description provided for @categoriesErrorNameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una categoría con ese nombre'**
  String get categoriesErrorNameTaken;

  /// No description provided for @categoriesErrorTypeInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya tiene movimientos: no puede pasar de gasto a ingreso o al revés'**
  String get categoriesErrorTypeInUse;

  /// No description provided for @categoriesErrorInUse.
  ///
  /// In es, this message translates to:
  /// **'Un gasto o ingreso fijo la usa. Cámbialo de categoría y vuelve a intentar'**
  String get categoriesErrorInUse;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In es, this message translates to:
  /// **'Eliminar cuenta'**
  String get settingsDeleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar cuenta'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountLead.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta y todos tus datos (cuentas, movimientos, metas y ajustes) se borran en 30 días.'**
  String get deleteAccountLead;

  /// No description provided for @deleteAccountCancelHint.
  ///
  /// In es, this message translates to:
  /// **'Si vuelves a entrar antes de esa fecha, el borrado se cancela.'**
  String get deleteAccountCancelHint;

  /// No description provided for @deleteAccountSessions.
  ///
  /// In es, this message translates to:
  /// **'Se cierra la sesión en todos tus dispositivos.'**
  String get deleteAccountSessions;

  /// No description provided for @deleteAccountPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Confirma con tu contraseña'**
  String get deleteAccountPasswordLabel;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In es, this message translates to:
  /// **'Eliminar mi cuenta'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountOr.
  ///
  /// In es, this message translates to:
  /// **'o confirma con'**
  String get deleteAccountOr;

  /// No description provided for @deleteAccountGoogleSemantics.
  ///
  /// In es, this message translates to:
  /// **'Confirmar con Google'**
  String get deleteAccountGoogleSemantics;

  /// No description provided for @deleteAccountAppleSemantics.
  ///
  /// In es, this message translates to:
  /// **'Confirmar con Apple'**
  String get deleteAccountAppleSemantics;

  /// No description provided for @deleteAccountWrongPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña no coincide'**
  String get deleteAccountWrongPassword;

  /// No description provided for @deleteAccountDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta se borrará el {date}'**
  String deleteAccountDoneTitle(String date);

  /// No description provided for @deleteAccountDoneBody.
  ///
  /// In es, this message translates to:
  /// **'Si cambias de idea, entra antes de esa fecha y se cancela.'**
  String get deleteAccountDoneBody;

  /// No description provided for @deleteAccountDoneOk.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get deleteAccountDoneOk;

  /// No description provided for @forecastTitle.
  ///
  /// In es, this message translates to:
  /// **'Forecast'**
  String get forecastTitle;

  /// No description provided for @forecastHorizons.
  ///
  /// In es, this message translates to:
  /// **'Horizonte'**
  String get forecastHorizons;

  /// No description provided for @forecastDays.
  ///
  /// In es, this message translates to:
  /// **'{days} d'**
  String forecastDays(int days);

  /// No description provided for @forecastDaysLong.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String forecastDaysLong(int days);

  /// No description provided for @forecastToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get forecastToday;

  /// No description provided for @forecastOnDate.
  ///
  /// In es, this message translates to:
  /// **'Al {date} tendrás'**
  String forecastOnDate(String date);

  /// No description provided for @forecastVsToday.
  ///
  /// In es, this message translates to:
  /// **'{amount} vs hoy'**
  String forecastVsToday(String amount);

  /// No description provided for @forecastChartSemantics.
  ///
  /// In es, this message translates to:
  /// **'Saldo proyectado: hoy {today}, {d30} a 30 días, {d60} a 60 y {d90} a 90'**
  String forecastChartSemantics(
    String today,
    String d30,
    String d60,
    String d90,
  );

  /// No description provided for @forecastAssumptionsTitle.
  ///
  /// In es, this message translates to:
  /// **'DE DÓNDE SALE'**
  String get forecastAssumptionsTitle;

  /// No description provided for @forecastEvery30.
  ///
  /// In es, this message translates to:
  /// **'CADA 30 DÍAS'**
  String get forecastEvery30;

  /// No description provided for @forecastRowBalance.
  ///
  /// In es, this message translates to:
  /// **'Tienes hoy'**
  String get forecastRowBalance;

  /// No description provided for @forecastRowBalanceSub.
  ///
  /// In es, this message translates to:
  /// **'Saldo de tus cuentas'**
  String get forecastRowBalanceSub;

  /// No description provided for @forecastRowIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos fijos'**
  String get forecastRowIncome;

  /// No description provided for @forecastRowIncomeSub.
  ///
  /// In es, this message translates to:
  /// **'Los que vencen en los próximos 30 días'**
  String get forecastRowIncomeSub;

  /// No description provided for @forecastRowExpenses.
  ///
  /// In es, this message translates to:
  /// **'Pagos fijos'**
  String get forecastRowExpenses;

  /// No description provided for @forecastRowExpensesSub.
  ///
  /// In es, this message translates to:
  /// **'Los que vencen en los próximos 30 días'**
  String get forecastRowExpensesSub;

  /// No description provided for @forecastRowGoals.
  ///
  /// In es, this message translates to:
  /// **'Metas'**
  String get forecastRowGoals;

  /// No description provided for @forecastRowGoalsSub.
  ///
  /// In es, this message translates to:
  /// **'Lo que apartas cada mes'**
  String get forecastRowGoalsSub;

  /// No description provided for @forecastRowVariable.
  ///
  /// In es, this message translates to:
  /// **'Día a día'**
  String get forecastRowVariable;

  /// No description provided for @forecastRowVariableSub.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Lo que va del mes, llevado a 30 días} =1{Promedio de tu último mes} other{Promedio de tus últimos {count} meses}}'**
  String forecastRowVariableSub(int count);

  /// No description provided for @forecastFootnote.
  ///
  /// In es, this message translates to:
  /// **'Estimación con tus promedios · no es una recomendación'**
  String get forecastFootnote;

  /// No description provided for @forecastGoesNegative.
  ///
  /// In es, this message translates to:
  /// **'A este ritmo, tu saldo bajaría de cero cerca del {date}.'**
  String forecastGoesNegative(String date);

  /// No description provided for @forecastLimitedHistory.
  ///
  /// In es, this message translates to:
  /// **'Todavía tienes poco historial: la estimación mejora con más movimientos.'**
  String get forecastLimitedHistory;

  /// No description provided for @forecastNoAccounts.
  ///
  /// In es, this message translates to:
  /// **'Agrega una cuenta para ver cómo va a estar tu saldo.'**
  String get forecastNoAccounts;

  /// No description provided for @mapForecastTitle.
  ///
  /// In es, this message translates to:
  /// **'En 30 días · {date}'**
  String mapForecastTitle(String date);

  /// No description provided for @mapForecastToday.
  ///
  /// In es, this message translates to:
  /// **'Tienes hoy'**
  String get mapForecastToday;

  /// No description provided for @mapForecastIncome.
  ///
  /// In es, this message translates to:
  /// **'Te entra'**
  String get mapForecastIncome;

  /// No description provided for @mapForecastExpenses.
  ///
  /// In es, this message translates to:
  /// **'Pagos fijos'**
  String get mapForecastExpenses;

  /// No description provided for @mapForecastOpen.
  ///
  /// In es, this message translates to:
  /// **'Abrir Forecast'**
  String get mapForecastOpen;

  /// No description provided for @whatIfTitle.
  ///
  /// In es, this message translates to:
  /// **'What If?'**
  String get whatIfTitle;

  /// No description provided for @whatIfPeriod.
  ///
  /// In es, this message translates to:
  /// **'Periodo'**
  String get whatIfPeriod;

  /// No description provided for @whatIfPeriodMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get whatIfPeriodMonth;

  /// No description provided for @whatIfPeriodSemiMonthly.
  ///
  /// In es, this message translates to:
  /// **'Quincena'**
  String get whatIfPeriodSemiMonthly;

  /// No description provided for @whatIfPeriodWeekly.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get whatIfPeriodWeekly;

  /// No description provided for @whatIfCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get whatIfCurrency;

  /// No description provided for @whatIfSource.
  ///
  /// In es, this message translates to:
  /// **'¿De dónde sale?'**
  String get whatIfSource;

  /// No description provided for @whatIfAllAccounts.
  ///
  /// In es, this message translates to:
  /// **'Todas las cuentas'**
  String get whatIfAllAccounts;

  /// No description provided for @whatIfTotal.
  ///
  /// In es, this message translates to:
  /// **'Total del periodo'**
  String get whatIfTotal;

  /// No description provided for @whatIfRange.
  ///
  /// In es, this message translates to:
  /// **'Del {start} al {end}'**
  String whatIfRange(String start, String end);

  /// No description provided for @whatIfGeneral.
  ///
  /// In es, this message translates to:
  /// **'Cómo vas en general'**
  String get whatIfGeneral;

  /// No description provided for @whatIfToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy {amount}'**
  String whatIfToday(String amount);

  /// No description provided for @whatIfVsReal.
  ///
  /// In es, this message translates to:
  /// **'{amount} vs real'**
  String whatIfVsReal(String amount);

  /// No description provided for @whatIfReset.
  ///
  /// In es, this message translates to:
  /// **'Restablecer'**
  String get whatIfReset;

  /// No description provided for @whatIfExpensesTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get whatIfExpensesTitle;

  /// No description provided for @whatIfIncomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get whatIfIncomeTitle;

  /// No description provided for @whatIfOtherExpenses.
  ///
  /// In es, this message translates to:
  /// **'Otros gastos'**
  String get whatIfOtherExpenses;

  /// No description provided for @whatIfOtherIncome.
  ///
  /// In es, this message translates to:
  /// **'Otros ingresos'**
  String get whatIfOtherIncome;

  /// No description provided for @whatIfNoCategory.
  ///
  /// In es, this message translates to:
  /// **'Sin categoría'**
  String get whatIfNoCategory;

  /// No description provided for @whatIfGoalWhen.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Ya llegaste} =1{Llegas en 1 mes} other{Llegas en {count} meses}}'**
  String whatIfGoalWhen(int count);

  /// No description provided for @whatIfGoalNever.
  ///
  /// In es, this message translates to:
  /// **'Nunca'**
  String get whatIfGoalNever;

  /// No description provided for @whatIfNothingSaved.
  ///
  /// In es, this message translates to:
  /// **'No se guarda nada: es una estimación, no un consejo.'**
  String get whatIfNothingSaved;

  /// No description provided for @whatIfAmountOf.
  ///
  /// In es, this message translates to:
  /// **'Monto de {name}'**
  String whatIfAmountOf(String name);

  /// No description provided for @whatIfSlider.
  ///
  /// In es, this message translates to:
  /// **'{name}: {amount}'**
  String whatIfSlider(String name, String amount);

  /// No description provided for @whatIfKinds.
  ///
  /// In es, this message translates to:
  /// **'Qué cambia'**
  String get whatIfKinds;

  /// No description provided for @whatIfKindIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get whatIfKindIncome;

  /// No description provided for @whatIfKindExpense.
  ///
  /// In es, this message translates to:
  /// **'Gasto fijo'**
  String get whatIfKindExpense;

  /// No description provided for @whatIfKindGoal.
  ///
  /// In es, this message translates to:
  /// **'Aporte meta'**
  String get whatIfKindGoal;

  /// No description provided for @whatIfKindSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro'**
  String get whatIfKindSavings;

  /// No description provided for @whatIfIncomeUp.
  ///
  /// In es, this message translates to:
  /// **'Sube'**
  String get whatIfIncomeUp;

  /// No description provided for @whatIfIncomeDown.
  ///
  /// In es, this message translates to:
  /// **'Baja'**
  String get whatIfIncomeDown;

  /// No description provided for @whatIfExpenseAdd.
  ///
  /// In es, this message translates to:
  /// **'Lo agrego'**
  String get whatIfExpenseAdd;

  /// No description provided for @whatIfExpenseRemove.
  ///
  /// In es, this message translates to:
  /// **'Lo quito'**
  String get whatIfExpenseRemove;

  /// No description provided for @whatIfAmountMonthly.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto al mes?'**
  String get whatIfAmountMonthly;

  /// No description provided for @whatIfAmountGoal.
  ///
  /// In es, this message translates to:
  /// **'Aporte nuevo al mes'**
  String get whatIfAmountGoal;

  /// No description provided for @whatIfAmountSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro nuevo del periodo'**
  String get whatIfAmountSavings;

  /// No description provided for @whatIfGoalPick.
  ///
  /// In es, this message translates to:
  /// **'Meta'**
  String get whatIfGoalPick;

  /// No description provided for @whatIfNoGoals.
  ///
  /// In es, this message translates to:
  /// **'No tienes metas activas en esta moneda'**
  String get whatIfNoGoals;

  /// No description provided for @whatIfChangeNumber.
  ///
  /// In es, this message translates to:
  /// **'Cambio {number}'**
  String whatIfChangeNumber(int number);

  /// No description provided for @whatIfSecond.
  ///
  /// In es, this message translates to:
  /// **'Segundo cambio'**
  String get whatIfSecond;

  /// No description provided for @whatIfRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar este cambio'**
  String get whatIfRemove;

  /// No description provided for @whatIfSimulate.
  ///
  /// In es, this message translates to:
  /// **'Simular'**
  String get whatIfSimulate;

  /// No description provided for @whatIfEmpty.
  ///
  /// In es, this message translates to:
  /// **'Elige qué cambia y toca Simular para ver tu Safe to Spend, tu saldo y tus metas antes y después. No se guarda nada.'**
  String get whatIfEmpty;

  /// No description provided for @whatIfSafeSemantics.
  ///
  /// In es, this message translates to:
  /// **'Safe to Spend pasa de {before} a {after}'**
  String whatIfSafeSemantics(String before, String after);

  /// No description provided for @whatIfBefore.
  ///
  /// In es, this message translates to:
  /// **'Antes'**
  String get whatIfBefore;

  /// No description provided for @whatIfAfter.
  ///
  /// In es, this message translates to:
  /// **'Con los cambios'**
  String get whatIfAfter;

  /// No description provided for @whatIfChartSemantics.
  ///
  /// In es, this message translates to:
  /// **'Saldo a 30, 60 y 90 días. Antes: {before}. Con los cambios: {after}'**
  String whatIfChartSemantics(String before, String after);

  /// No description provided for @whatIfGoalsTitle.
  ///
  /// In es, this message translates to:
  /// **'Tus metas'**
  String get whatIfGoalsTitle;

  /// No description provided for @whatIfGoalSame.
  ///
  /// In es, this message translates to:
  /// **'{month} · igual'**
  String whatIfGoalSame(String month);

  /// No description provided for @whatIfGoalMove.
  ///
  /// In es, this message translates to:
  /// **'{from} → {to}'**
  String whatIfGoalMove(String from, String to);

  /// No description provided for @whatIfGoalLater.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Se atrasa 1 mes} other{Se atrasa {count} meses}}'**
  String whatIfGoalLater(int count);

  /// No description provided for @whatIfGoalEarlier.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Se adelanta 1 mes} other{Se adelanta {count} meses}}'**
  String whatIfGoalEarlier(int count);

  /// No description provided for @whatIfGoesNegative.
  ///
  /// In es, this message translates to:
  /// **'Con estos cambios, tu saldo bajaría de cero cerca del {date}.'**
  String whatIfGoesNegative(String date);

  /// No description provided for @whatIfAssumptions.
  ///
  /// In es, this message translates to:
  /// **'Supuestos: periodo del {start} al {end} y un ahorro de {before} al mes ({after} con los cambios). Es una estimación, no un consejo.'**
  String whatIfAssumptions(
    String start,
    String end,
    String before,
    String after,
  );

  /// No description provided for @whatIfErrorGoal.
  ///
  /// In es, this message translates to:
  /// **'Esa meta ya no está disponible: elige otra'**
  String get whatIfErrorGoal;

  /// No description provided for @menuTitle.
  ///
  /// In es, this message translates to:
  /// **'Todas las pantallas'**
  String get menuTitle;

  /// No description provided for @menuOpen.
  ///
  /// In es, this message translates to:
  /// **'Todas las pantallas'**
  String get menuOpen;

  /// No description provided for @menuSectionToday.
  ///
  /// In es, this message translates to:
  /// **'Tu dinero hoy'**
  String get menuSectionToday;

  /// No description provided for @menuSectionMoney.
  ///
  /// In es, this message translates to:
  /// **'Cuentas y movimientos'**
  String get menuSectionMoney;

  /// No description provided for @menuSectionPlans.
  ///
  /// In es, this message translates to:
  /// **'Metas y escenarios'**
  String get menuSectionPlans;

  /// No description provided for @menuSectionAccount.
  ///
  /// In es, this message translates to:
  /// **'Tu cuenta'**
  String get menuSectionAccount;

  /// No description provided for @menuMoneyStory.
  ///
  /// In es, this message translates to:
  /// **'Money Story'**
  String get menuMoneyStory;

  /// No description provided for @menuNewAccount.
  ///
  /// In es, this message translates to:
  /// **'Nueva cuenta'**
  String get menuNewAccount;

  /// No description provided for @menuIncome.
  ///
  /// In es, this message translates to:
  /// **'Ingresos fijos'**
  String get menuIncome;

  /// No description provided for @menuFixedExpenses.
  ///
  /// In es, this message translates to:
  /// **'Gastos fijos'**
  String get menuFixedExpenses;

  /// No description provided for @menuSoon.
  ///
  /// In es, this message translates to:
  /// **'Pronto'**
  String get menuSoon;

  /// No description provided for @menuSoonSemantics.
  ///
  /// In es, this message translates to:
  /// **'{name}, disponible pronto'**
  String menuSoonSemantics(String name);

  /// No description provided for @movementsSearch.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get movementsSearch;

  /// No description provided for @movementsFilters.
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get movementsFilters;

  /// No description provided for @movementsClear.
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get movementsClear;

  /// No description provided for @movementsDates.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get movementsDates;

  /// No description provided for @movementsDatesAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get movementsDatesAll;

  /// No description provided for @movementsThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get movementsThisMonth;

  /// No description provided for @movementsLastMonth.
  ///
  /// In es, this message translates to:
  /// **'Mes pasado'**
  String get movementsLastMonth;

  /// No description provided for @movementsRange.
  ///
  /// In es, this message translates to:
  /// **'Rango'**
  String get movementsRange;

  /// No description provided for @movementsCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get movementsCategory;

  /// No description provided for @movementsAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get movementsAccount;

  /// No description provided for @movementsAllCategories.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get movementsAllCategories;

  /// No description provided for @movementsShow.
  ///
  /// In es, this message translates to:
  /// **'Ver movimientos'**
  String get movementsShow;

  /// No description provided for @movementsThisWeek.
  ///
  /// In es, this message translates to:
  /// **'Esta semana'**
  String get movementsThisWeek;

  /// No description provided for @movementsLastWeek.
  ///
  /// In es, this message translates to:
  /// **'Semana anterior'**
  String get movementsLastWeek;

  /// No description provided for @movementsThisHalf.
  ///
  /// In es, this message translates to:
  /// **'Esta quincena'**
  String get movementsThisHalf;

  /// No description provided for @movementsLastHalf.
  ///
  /// In es, this message translates to:
  /// **'Quincena anterior'**
  String get movementsLastHalf;

  /// No description provided for @movementsThisPeriod.
  ///
  /// In es, this message translates to:
  /// **'Este periodo'**
  String get movementsThisPeriod;

  /// No description provided for @movementsLastPeriod.
  ///
  /// In es, this message translates to:
  /// **'Periodo anterior'**
  String get movementsLastPeriod;

  /// No description provided for @budgetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Presupuestos'**
  String get budgetsTitle;

  /// No description provided for @budgetsNew.
  ///
  /// In es, this message translates to:
  /// **'Nuevo presupuesto'**
  String get budgetsNew;

  /// No description provided for @budgetsNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nuevo presupuesto'**
  String get budgetsNewTitle;

  /// No description provided for @budgetsEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar presupuesto'**
  String get budgetsEditTitle;

  /// No description provided for @budgetsEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes presupuestos. Ponle un límite al mes a una categoría y mira a qué ritmo gastas.'**
  String get budgetsEmpty;

  /// No description provided for @budgetsNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos este presupuesto.'**
  String get budgetsNotFound;

  /// No description provided for @budgetsCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get budgetsCategory;

  /// No description provided for @budgetsNoFreeCategory.
  ///
  /// In es, this message translates to:
  /// **'Todas tus categorías de gasto ya tienen presupuesto en esta moneda.'**
  String get budgetsNoFreeCategory;

  /// No description provided for @budgetsErrorCategory.
  ///
  /// In es, this message translates to:
  /// **'Elige una categoría de gasto'**
  String get budgetsErrorCategory;

  /// No description provided for @budgetsLimit.
  ///
  /// In es, this message translates to:
  /// **'Límite mensual'**
  String get budgetsLimit;

  /// No description provided for @budgetsRepeats.
  ///
  /// In es, this message translates to:
  /// **'Se repite cada mes'**
  String get budgetsRepeats;

  /// No description provided for @budgetsAlerts.
  ///
  /// In es, this message translates to:
  /// **'Aviso al 80 % y al 100 %'**
  String get budgetsAlerts;

  /// No description provided for @budgetsSafeToSpendNote.
  ///
  /// In es, this message translates to:
  /// **'No cambia tu Safe to Spend. Lo que no gastes no se acumula para el mes siguiente.'**
  String get budgetsSafeToSpendNote;

  /// No description provided for @budgetsCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear presupuesto'**
  String get budgetsCreate;

  /// No description provided for @budgetsSave.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get budgetsSave;

  /// No description provided for @budgetsDelete.
  ///
  /// In es, this message translates to:
  /// **'Borrar presupuesto'**
  String get budgetsDelete;

  /// No description provided for @budgetsDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el presupuesto de {category}?'**
  String budgetsDeleteTitle(String category);

  /// No description provided for @budgetsDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Tus gastos no cambian; solo dejas de ver el límite y su ritmo.'**
  String get budgetsDeleteBody;

  /// No description provided for @budgetsErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Tu plan no permite más presupuestos'**
  String get budgetsErrorPlanLimit;

  /// No description provided for @budgetsErrorExists.
  ///
  /// In es, this message translates to:
  /// **'Esa categoría ya tiene un presupuesto en esta moneda'**
  String get budgetsErrorExists;

  /// No description provided for @budgetsPaceOnTrack.
  ///
  /// In es, this message translates to:
  /// **'En ritmo'**
  String get budgetsPaceOnTrack;

  /// No description provided for @budgetsPaceABitFast.
  ///
  /// In es, this message translates to:
  /// **'Un poco rápido'**
  String get budgetsPaceABitFast;

  /// No description provided for @budgetsPaceTooFast.
  ///
  /// In es, this message translates to:
  /// **'Muy rápido'**
  String get budgetsPaceTooFast;

  /// No description provided for @budgetsOverspent.
  ///
  /// In es, this message translates to:
  /// **'Te pasaste'**
  String get budgetsOverspent;

  /// No description provided for @budgetsPaceTooEarly.
  ///
  /// In es, this message translates to:
  /// **'El ritmo aparece desde el cuarto día del mes.'**
  String get budgetsPaceTooEarly;

  /// No description provided for @budgetsProjection.
  ///
  /// In es, this message translates to:
  /// **'Cierre ≈'**
  String get budgetsProjection;

  /// No description provided for @budgetsProjectionLead.
  ///
  /// In es, this message translates to:
  /// **'A este ritmo cerrarías en'**
  String get budgetsProjectionLead;

  /// No description provided for @budgetsLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan'**
  String get budgetsLeft;

  /// No description provided for @budgetsOverBy.
  ///
  /// In es, this message translates to:
  /// **'Te pasaste por'**
  String get budgetsOverBy;

  /// No description provided for @budgetsMonthDay.
  ///
  /// In es, this message translates to:
  /// **'Mes: día {day} de {days} · {percent} %'**
  String budgetsMonthDay(int day, int days, int percent);

  /// No description provided for @budgetsMonthAt.
  ///
  /// In es, this message translates to:
  /// **'Mes al {percent} %'**
  String budgetsMonthAt(int percent);

  /// No description provided for @budgetsRepeatNote.
  ///
  /// In es, this message translates to:
  /// **'Cada presupuesto vuelve a cero al empezar el mes.'**
  String get budgetsRepeatNote;

  /// No description provided for @budgetsUsageSemantics.
  ///
  /// In es, this message translates to:
  /// **'{used} % usado; el mes va al {month} %'**
  String budgetsUsageSemantics(int used, int month);

  /// No description provided for @budgetsChartSemantics.
  ///
  /// In es, this message translates to:
  /// **'Tu gasto y su proyección al cierre del mes, junto al ritmo ideal hasta el límite'**
  String get budgetsChartSemantics;

  /// No description provided for @budgetsChartSpent.
  ///
  /// In es, this message translates to:
  /// **'Tu gasto'**
  String get budgetsChartSpent;

  /// No description provided for @budgetsChartIdeal.
  ///
  /// In es, this message translates to:
  /// **'Ritmo ideal'**
  String get budgetsChartIdeal;

  /// No description provided for @placeholderBudgetsTitle.
  ///
  /// In es, this message translates to:
  /// **'Presupuestos'**
  String get placeholderBudgetsTitle;

  /// No description provided for @goalsForecast.
  ///
  /// In es, this message translates to:
  /// **'Al ritmo actual, alcanzarás {name} en {month}.'**
  String goalsForecast(String name, String month);

  /// No description provided for @goalsForecastLate.
  ///
  /// In es, this message translates to:
  /// **'Atrasada: al ritmo actual, la alcanzas en {month}.'**
  String goalsForecastLate(String month);

  /// No description provided for @goalsForecastNone.
  ///
  /// In es, this message translates to:
  /// **'Haz un aporte para estimar cuándo la alcanzas.'**
  String get goalsForecastNone;

  /// No description provided for @goalsSuggested.
  ///
  /// In es, this message translates to:
  /// **'Para llegar a tu fecha, aporta {amount} {period, select, weekly{por semana} semi_monthly{por quincena} other{por mes}}.'**
  String goalsSuggested(String amount, String period);

  /// No description provided for @goalsForecastTooFar.
  ///
  /// In es, this message translates to:
  /// **'Con este ritmo la fecha está muy lejos. Aporta más para estimar.'**
  String get goalsForecastTooFar;

  /// No description provided for @goalsReached.
  ///
  /// In es, this message translates to:
  /// **'¡La alcanzaste!'**
  String get goalsReached;

  /// No description provided for @goalsEstimated.
  ///
  /// In es, this message translates to:
  /// **'Estimada'**
  String get goalsEstimated;

  /// No description provided for @goalsLeft.
  ///
  /// In es, this message translates to:
  /// **'Faltan'**
  String get goalsLeft;

  /// No description provided for @goalsMonths.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Este mes} =1{1 mes} other{{count} meses}}'**
  String goalsMonths(int count);

  /// No description provided for @transferTitle.
  ///
  /// In es, this message translates to:
  /// **'Transferir'**
  String get transferTitle;

  /// No description provided for @transferFrom.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get transferFrom;

  /// No description provided for @transferTo.
  ///
  /// In es, this message translates to:
  /// **'Hacia'**
  String get transferTo;

  /// No description provided for @transferNoDestination.
  ///
  /// In es, this message translates to:
  /// **'No tienes otra cuenta en {currency}'**
  String transferNoDestination(String currency);

  /// No description provided for @transferNote.
  ///
  /// In es, this message translates to:
  /// **'Solo entre cuentas de la misma moneda. No cambia tu Safe to Spend.'**
  String get transferNote;

  /// No description provided for @transferSave.
  ///
  /// In es, this message translates to:
  /// **'Transferir'**
  String get transferSave;

  /// No description provided for @transferSaved.
  ///
  /// In es, this message translates to:
  /// **'Transferencia registrada'**
  String get transferSaved;

  /// No description provided for @transferErrorCurrency.
  ///
  /// In es, this message translates to:
  /// **'Las dos cuentas tienen que estar en la misma moneda'**
  String get transferErrorCurrency;

  /// No description provided for @transferErrorAccount.
  ///
  /// In es, this message translates to:
  /// **'Una de las cuentas ya no existe. Elige otra.'**
  String get transferErrorAccount;

  /// No description provided for @recurringIncomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Ingresos fijos'**
  String get recurringIncomeTitle;

  /// No description provided for @recurringExpenseTitle.
  ///
  /// In es, this message translates to:
  /// **'Gastos fijos'**
  String get recurringExpenseTitle;

  /// No description provided for @recurringNewIncome.
  ///
  /// In es, this message translates to:
  /// **'Nuevo ingreso fijo'**
  String get recurringNewIncome;

  /// No description provided for @recurringNewExpense.
  ///
  /// In es, this message translates to:
  /// **'Nuevo gasto fijo'**
  String get recurringNewExpense;

  /// No description provided for @recurringEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get recurringEditTitle;

  /// No description provided for @recurringIncomeEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes ingresos fijos. Agrega tu sueldo para que Safe to Spend sepa cuándo entra.'**
  String get recurringIncomeEmpty;

  /// No description provided for @recurringExpenseEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes gastos fijos. Agrega el alquiler, los servicios o las suscripciones.'**
  String get recurringExpenseEmpty;

  /// No description provided for @recurringWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cada semana'**
  String get recurringWeekly;

  /// No description provided for @recurringBiweekly.
  ///
  /// In es, this message translates to:
  /// **'Cada dos semanas'**
  String get recurringBiweekly;

  /// No description provided for @recurringMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cada mes'**
  String get recurringMonthly;

  /// No description provided for @recurringYearly.
  ///
  /// In es, this message translates to:
  /// **'Cada año'**
  String get recurringYearly;

  /// No description provided for @recurringNextDue.
  ///
  /// In es, this message translates to:
  /// **'Próximo: {date}'**
  String recurringNextDue(String date);

  /// No description provided for @recurringMarkPaid.
  ///
  /// In es, this message translates to:
  /// **'Marcar como pagado'**
  String get recurringMarkPaid;

  /// No description provided for @recurringMarkReceived.
  ///
  /// In es, this message translates to:
  /// **'Marcar como recibido'**
  String get recurringMarkReceived;

  /// No description provided for @recurringPayBody.
  ///
  /// In es, this message translates to:
  /// **'Se registra hoy con su monto en la cuenta que elijas y pasa al siguiente vencimiento.'**
  String get recurringPayBody;

  /// No description provided for @recurringPayConfirm.
  ///
  /// In es, this message translates to:
  /// **'Registrar'**
  String get recurringPayConfirm;

  /// No description provided for @recurringPaid.
  ///
  /// In es, this message translates to:
  /// **'Registrado'**
  String get recurringPaid;

  /// No description provided for @recurringSkip.
  ///
  /// In es, this message translates to:
  /// **'Ya lo pagué por fuera'**
  String get recurringSkip;

  /// No description provided for @recurringSkipIncome.
  ///
  /// In es, this message translates to:
  /// **'Ya lo recibí por fuera'**
  String get recurringSkipIncome;

  /// No description provided for @recurringSkipped.
  ///
  /// In es, this message translates to:
  /// **'Pasó al siguiente vencimiento'**
  String get recurringSkipped;

  /// No description provided for @recurringDescription.
  ///
  /// In es, this message translates to:
  /// **'¿Qué es?'**
  String get recurringDescription;

  /// No description provided for @recurringIncomeHint.
  ///
  /// In es, this message translates to:
  /// **'Sueldo'**
  String get recurringIncomeHint;

  /// No description provided for @recurringExpenseHint.
  ///
  /// In es, this message translates to:
  /// **'Alquiler'**
  String get recurringExpenseHint;

  /// No description provided for @recurringAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get recurringAccount;

  /// No description provided for @recurringAmount.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get recurringAmount;

  /// No description provided for @recurringFrequency.
  ///
  /// In es, this message translates to:
  /// **'Se repite'**
  String get recurringFrequency;

  /// No description provided for @recurringStart.
  ///
  /// In es, this message translates to:
  /// **'Primer vencimiento'**
  String get recurringStart;

  /// No description provided for @recurringErrorDescription.
  ///
  /// In es, this message translates to:
  /// **'Escribe qué es'**
  String get recurringErrorDescription;

  /// No description provided for @recurringErrorCategory.
  ///
  /// In es, this message translates to:
  /// **'Elige una categoría'**
  String get recurringErrorCategory;

  /// No description provided for @recurringSafeToSpendNote.
  ///
  /// In es, this message translates to:
  /// **'Safe to Spend lo descuenta mientras esté pendiente en el periodo. La moneda es la de la cuenta.'**
  String get recurringSafeToSpendNote;

  /// No description provided for @recurringCreate.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get recurringCreate;

  /// No description provided for @recurringDelete.
  ///
  /// In es, this message translates to:
  /// **'Dar de baja'**
  String get recurringDelete;

  /// No description provided for @recurringDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dar de baja {name}?'**
  String recurringDeleteTitle(String name);

  /// No description provided for @recurringDeleteBody.
  ///
  /// In es, this message translates to:
  /// **'Deja de vencer. Los movimientos que ya registró se quedan.'**
  String get recurringDeleteBody;

  /// No description provided for @recurringErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Tu plan no permite más recurrentes'**
  String get recurringErrorPlanLimit;

  /// No description provided for @recurringNotFound.
  ///
  /// In es, this message translates to:
  /// **'No encontramos este recurrente.'**
  String get recurringNotFound;

  /// No description provided for @moneySettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Moneda y ahorro'**
  String get moneySettingsTitle;

  /// No description provided for @moneySettingsMain.
  ///
  /// In es, this message translates to:
  /// **'Moneda principal'**
  String get moneySettingsMain;

  /// No description provided for @moneySettingsMainHint.
  ///
  /// In es, this message translates to:
  /// **'Es la que el Map y los reportes muestran primero. Se elige entre Mis monedas.'**
  String get moneySettingsMainHint;

  /// No description provided for @moneySettingsMainConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Usar {code} como moneda principal?'**
  String moneySettingsMainConfirmTitle(String code);

  /// No description provided for @moneySettingsMainConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Tus montos no cambian: solo cambia qué moneda ves primero.'**
  String get moneySettingsMainConfirmBody;

  /// No description provided for @moneySettingsChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get moneySettingsChange;

  /// No description provided for @moneySettingsMine.
  ///
  /// In es, this message translates to:
  /// **'Mis monedas'**
  String get moneySettingsMine;

  /// No description provided for @moneySettingsAdd.
  ///
  /// In es, this message translates to:
  /// **'Agregar moneda'**
  String get moneySettingsAdd;

  /// No description provided for @moneySettingsRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar {code}'**
  String moneySettingsRemove(String code);

  /// No description provided for @moneySettingsLockedMain.
  ///
  /// In es, this message translates to:
  /// **'Es tu moneda principal'**
  String get moneySettingsLockedMain;

  /// No description provided for @moneySettingsLockedAccounts.
  ///
  /// In es, this message translates to:
  /// **'Tiene cuentas activas'**
  String get moneySettingsLockedAccounts;

  /// No description provided for @moneySettingsSavings.
  ///
  /// In es, this message translates to:
  /// **'Ahorro planificado'**
  String get moneySettingsSavings;

  /// No description provided for @moneySettingsSavingsHint.
  ///
  /// In es, this message translates to:
  /// **'Lo que apartas cada periodo, en {code}. Safe to Spend lo descuenta; 0 si no apartas nada.'**
  String moneySettingsSavingsHint(String code);

  /// No description provided for @moneySettingsSaved.
  ///
  /// In es, this message translates to:
  /// **'Guardado'**
  String get moneySettingsSaved;

  /// No description provided for @moneySettingsErrorInUse.
  ///
  /// In es, this message translates to:
  /// **'No se puede quitar: es la principal o tiene cuentas activas'**
  String get moneySettingsErrorInUse;

  /// No description provided for @noticesSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Notificaciones'**
  String get noticesSettingsTitle;

  /// No description provided for @noticeMoneyStory.
  ///
  /// In es, this message translates to:
  /// **'Money Story mensual'**
  String get noticeMoneyStory;

  /// No description provided for @noticeRecurring.
  ///
  /// In es, this message translates to:
  /// **'Pagos próximos'**
  String get noticeRecurring;

  /// No description provided for @noticeGoalMilestone.
  ///
  /// In es, this message translates to:
  /// **'Hitos de metas'**
  String get noticeGoalMilestone;

  /// No description provided for @noticeGoalAchieved.
  ///
  /// In es, this message translates to:
  /// **'Meta cumplida'**
  String get noticeGoalAchieved;

  /// No description provided for @noticeBudgetThreshold.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto al 80 %'**
  String get noticeBudgetThreshold;

  /// No description provided for @noticeBudgetExceeded.
  ///
  /// In es, this message translates to:
  /// **'Presupuesto superado'**
  String get noticeBudgetExceeded;

  /// No description provided for @noticeSecurity.
  ///
  /// In es, this message translates to:
  /// **'Seguridad de tu cuenta'**
  String get noticeSecurity;

  /// No description provided for @noticeAlwaysOn.
  ///
  /// In es, this message translates to:
  /// **'Siempre activo'**
  String get noticeAlwaysOn;

  /// No description provided for @noticeSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el cambio. Vuelve a intentar.'**
  String get noticeSaveError;

  /// No description provided for @inboxUnread.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 sin leer} other{{count} sin leer}}'**
  String inboxUnread(int count);

  /// No description provided for @inboxAllRead.
  ///
  /// In es, this message translates to:
  /// **'Todo leído'**
  String get inboxAllRead;

  /// No description provided for @inboxMarkRead.
  ///
  /// In es, this message translates to:
  /// **'Marcar todo como leído'**
  String get inboxMarkRead;

  /// No description provided for @inboxMarkError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron marcar como leídos. Vuelve a intentar.'**
  String get inboxMarkError;

  /// No description provided for @inboxSettings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de avisos'**
  String get inboxSettings;

  /// No description provided for @inboxEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no tienes avisos. Aquí verás tus metas, presupuestos y pagos que se acercan.'**
  String get inboxEmpty;

  /// No description provided for @inboxMore.
  ///
  /// In es, this message translates to:
  /// **'Ver avisos anteriores'**
  String get inboxMore;

  /// No description provided for @inboxUnreadLabel.
  ///
  /// In es, this message translates to:
  /// **'Sin leer'**
  String get inboxUnreadLabel;

  /// No description provided for @inboxToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get inboxToday;

  /// No description provided for @inboxYesterday.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get inboxYesterday;

  /// No description provided for @voiceTitle.
  ///
  /// In es, this message translates to:
  /// **'Registro por voz'**
  String get voiceTitle;

  /// No description provided for @voiceDictate.
  ///
  /// In es, this message translates to:
  /// **'Dictar'**
  String get voiceDictate;

  /// No description provided for @voiceStop.
  ///
  /// In es, this message translates to:
  /// **'Detener'**
  String get voiceStop;

  /// No description provided for @voiceHint.
  ///
  /// In es, this message translates to:
  /// **'Toca el micrófono y di tu gasto o ingreso, por ejemplo: «Almuerzo 35 con la Visa».'**
  String get voiceHint;

  /// No description provided for @voiceListening.
  ///
  /// In es, this message translates to:
  /// **'Escuchando… toca para detener (hasta 60 segundos).'**
  String get voiceListening;

  /// No description provided for @voiceProcessing.
  ///
  /// In es, this message translates to:
  /// **'Entendiendo lo que dijiste…'**
  String get voiceProcessing;

  /// No description provided for @voiceCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get voiceCancel;

  /// No description provided for @voiceWriteLabel.
  ///
  /// In es, this message translates to:
  /// **'O escríbelo'**
  String get voiceWriteLabel;

  /// No description provided for @voiceWriteHint.
  ///
  /// In es, this message translates to:
  /// **'Taxi 20 en efectivo'**
  String get voiceWriteHint;

  /// No description provided for @voiceSend.
  ///
  /// In es, this message translates to:
  /// **'Enviar'**
  String get voiceSend;

  /// No description provided for @voicePrivacy.
  ///
  /// In es, this message translates to:
  /// **'El audio no se guarda · a la IA no van tus saldos'**
  String get voicePrivacy;

  /// No description provided for @voiceConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'Revisa y confirma'**
  String get voiceConfirmTitle;

  /// No description provided for @voiceCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get voiceCategory;

  /// No description provided for @voiceAccount.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get voiceAccount;

  /// No description provided for @voiceDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get voiceDate;

  /// No description provided for @voiceToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get voiceToday;

  /// No description provided for @voiceMissing.
  ///
  /// In es, this message translates to:
  /// **'Falta'**
  String get voiceMissing;

  /// No description provided for @voiceMissingAmount.
  ///
  /// In es, this message translates to:
  /// **'Falta el monto'**
  String get voiceMissingAmount;

  /// No description provided for @voiceNoAccountIn.
  ///
  /// In es, this message translates to:
  /// **'No tienes una cuenta en {currency}. ¿Crear una o registrarlo en otra cuenta?'**
  String voiceNoAccountIn(String currency);

  /// No description provided for @voiceCreateAccount.
  ///
  /// In es, this message translates to:
  /// **'Crear una cuenta'**
  String get voiceCreateAccount;

  /// No description provided for @voiceOtherAccount.
  ///
  /// In es, this message translates to:
  /// **'Registrarlo en otra cuenta'**
  String get voiceOtherAccount;

  /// No description provided for @voiceCorrect.
  ///
  /// In es, this message translates to:
  /// **'Corregir'**
  String get voiceCorrect;

  /// No description provided for @voiceConfirm.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get voiceConfirm;

  /// No description provided for @voiceErrorMic.
  ///
  /// In es, this message translates to:
  /// **'Para dictar, permite el micrófono en los ajustes del teléfono.'**
  String get voiceErrorMic;

  /// No description provided for @voiceErrorFailed.
  ///
  /// In es, this message translates to:
  /// **'No pudimos entender el dictado. Prueba de nuevo o escríbelo.'**
  String get voiceErrorFailed;

  /// No description provided for @voiceErrorPlanLimit.
  ///
  /// In es, this message translates to:
  /// **'Ya usaste los dictados de tu plan este mes.'**
  String get voiceErrorPlanLimit;

  /// No description provided for @voiceErrorAudio.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar el audio. Graba de nuevo, hasta 60 segundos.'**
  String get voiceErrorAudio;

  /// No description provided for @voiceErrorQueue.
  ///
  /// In es, this message translates to:
  /// **'El servicio de dictado no está disponible. Prueba de nuevo en un rato.'**
  String get voiceErrorQueue;

  /// No description provided for @voiceQuota.
  ///
  /// In es, this message translates to:
  /// **'{used} / {limit}'**
  String voiceQuota(int used, int limit);

  /// No description provided for @voiceQuotaLabel.
  ///
  /// In es, this message translates to:
  /// **'{used} de {limit} dictados usados este mes'**
  String voiceQuotaLabel(int used, int limit);

  /// No description provided for @voiceListHint.
  ///
  /// In es, this message translates to:
  /// **'Tu frase tenía {count} movimientos. Toca uno para corregirlo.'**
  String voiceListHint(int count);

  /// No description provided for @voiceConfirmAll.
  ///
  /// In es, this message translates to:
  /// **'Confirmar {count}'**
  String voiceConfirmAll(int count);

  /// No description provided for @voiceSavedAll.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Movimiento registrado} other{{count} movimientos registrados}}'**
  String voiceSavedAll(int count);

  /// No description provided for @settingsPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan'**
  String get settingsPlan;

  /// No description provided for @plansTitle.
  ///
  /// In es, this message translates to:
  /// **'Planes'**
  String get plansTitle;

  /// No description provided for @plansClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get plansClose;

  /// No description provided for @plansBilling.
  ///
  /// In es, this message translates to:
  /// **'Cómo pagar'**
  String get plansBilling;

  /// No description provided for @plansMonthly.
  ///
  /// In es, this message translates to:
  /// **'Mensual'**
  String get plansMonthly;

  /// No description provided for @plansYearly.
  ///
  /// In es, this message translates to:
  /// **'Anual'**
  String get plansYearly;

  /// No description provided for @plansFree.
  ///
  /// In es, this message translates to:
  /// **'Gratis'**
  String get plansFree;

  /// No description provided for @plansPerMonth.
  ///
  /// In es, this message translates to:
  /// **'al mes'**
  String get plansPerMonth;

  /// No description provided for @plansPerYear.
  ///
  /// In es, this message translates to:
  /// **'al año'**
  String get plansPerYear;

  /// No description provided for @plansSaving.
  ///
  /// In es, this message translates to:
  /// **'Ahorras {pct} %'**
  String plansSaving(String pct);

  /// No description provided for @plansUnlimited.
  ///
  /// In es, this message translates to:
  /// **'Sin límite'**
  String get plansUnlimited;

  /// No description provided for @plansCash.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get plansCash;

  /// No description provided for @plansIncluded.
  ///
  /// In es, this message translates to:
  /// **'Incluido'**
  String get plansIncluded;

  /// No description provided for @plansNotIncluded.
  ///
  /// In es, this message translates to:
  /// **'No incluido'**
  String get plansNotIncluded;

  /// No description provided for @plansCurrent.
  ///
  /// In es, this message translates to:
  /// **'Tu plan'**
  String get plansCurrent;

  /// No description provided for @plansYourPlan.
  ///
  /// In es, this message translates to:
  /// **'Tu plan: {name}'**
  String plansYourPlan(String name);

  /// No description provided for @plansUsage.
  ///
  /// In es, this message translates to:
  /// **'{used} de {limit}'**
  String plansUsage(int used, int limit);

  /// No description provided for @plansLimitReached.
  ///
  /// In es, this message translates to:
  /// **'Llegaste al límite de tu plan en: {features}'**
  String plansLimitReached(String features);

  /// No description provided for @plansFeature.
  ///
  /// In es, this message translates to:
  /// **'Qué incluye'**
  String get plansFeature;

  /// No description provided for @plansChoose.
  ///
  /// In es, this message translates to:
  /// **'Elegir {name}'**
  String plansChoose(String name);

  /// No description provided for @plansSoon.
  ///
  /// In es, this message translates to:
  /// **'Pronto vas a poder pagar un plan desde la app. Por ahora todos usan el plan Gratis.'**
  String get plansSoon;

  /// No description provided for @plansKeepFree.
  ///
  /// In es, this message translates to:
  /// **'Seguir con Gratis'**
  String get plansKeepFree;

  /// No description provided for @plansStatusTrial.
  ///
  /// In es, this message translates to:
  /// **'En prueba'**
  String get plansStatusTrial;

  /// No description provided for @plansStatusGrace.
  ///
  /// In es, this message translates to:
  /// **'Revisa tu pago'**
  String get plansStatusGrace;

  /// No description provided for @plansStatusOnHold.
  ///
  /// In es, this message translates to:
  /// **'Pago pendiente: tienes los límites del plan Gratis'**
  String get plansStatusOnHold;

  /// Opens the categories beyond the four most used.
  ///
  /// In es, this message translates to:
  /// **'Más ({count})'**
  String categoriesMore(int count);

  /// No description provided for @categoriesFewer.
  ///
  /// In es, this message translates to:
  /// **'Menos'**
  String get categoriesFewer;

  /// No description provided for @statusNotFoundCode.
  ///
  /// In es, this message translates to:
  /// **'Error 404'**
  String get statusNotFoundCode;

  /// No description provided for @statusNotFoundTitle.
  ///
  /// In es, this message translates to:
  /// **'Esta pantalla no existe'**
  String get statusNotFoundTitle;

  /// No description provided for @statusNotFoundBody.
  ///
  /// In es, this message translates to:
  /// **'Puede que el enlace esté mal o que la pantalla se haya movido.'**
  String get statusNotFoundBody;

  /// No description provided for @statusNotFoundHome.
  ///
  /// In es, this message translates to:
  /// **'Ir al Map'**
  String get statusNotFoundHome;

  /// No description provided for @planLimitTitle.
  ///
  /// In es, this message translates to:
  /// **'Llegaste al límite de tu plan'**
  String get planLimitTitle;

  /// No description provided for @planLimitBody.
  ///
  /// In es, this message translates to:
  /// **'{feature}: {used} de {limit}. Cambia de plan para sumar más.'**
  String planLimitBody(String feature, int used, int limit);

  /// No description provided for @planLimitSeePlans.
  ///
  /// In es, this message translates to:
  /// **'Ver planes'**
  String get planLimitSeePlans;

  /// No description provided for @planLimitLeft.
  ///
  /// In es, this message translates to:
  /// **'Te quedan {left} de {limit} este mes'**
  String planLimitLeft(int left, int limit);

  /// No description provided for @plansChanged.
  ///
  /// In es, this message translates to:
  /// **'Listo: ahora tienes el plan {name}'**
  String plansChanged(String name);

  /// No description provided for @plansNoCharge.
  ///
  /// In es, this message translates to:
  /// **'Sin cobro por ahora: el cambio es inmediato y puedes volver cuando quieras.'**
  String get plansNoCharge;

  /// No description provided for @plansChooseFree.
  ///
  /// In es, this message translates to:
  /// **'Volver a {name}'**
  String plansChooseFree(String name);

  /// No description provided for @plansChangeError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cambiar tu plan. Intenta de nuevo.'**
  String get plansChangeError;

  /// No description provided for @plansDowngradeNote.
  ///
  /// In es, this message translates to:
  /// **'Si bajas de plan no se borra nada: lo que ya tienes queda, pero no podrás crear más hasta estar dentro del límite.'**
  String get plansDowngradeNote;

  /// No description provided for @recurringCurrency.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get recurringCurrency;

  /// No description provided for @recurringPayWith.
  ///
  /// In es, this message translates to:
  /// **'¿Con qué cuenta pagas?'**
  String get recurringPayWith;

  /// No description provided for @recurringPayPickAccount.
  ///
  /// In es, this message translates to:
  /// **'Elige con qué cuenta pagas'**
  String get recurringPayPickAccount;

  /// No description provided for @errorAccountInsufficient.
  ///
  /// In es, this message translates to:
  /// **'La cuenta no tiene saldo suficiente'**
  String get errorAccountInsufficient;

  /// No description provided for @goalsErrorNameTaken.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes una meta con ese nombre'**
  String get goalsErrorNameTaken;

  /// No description provided for @mapNoticesUnread.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 aviso sin leer} other{{count} avisos sin leer}}'**
  String mapNoticesUnread(int count);

  /// No description provided for @onboardingExpenseDue.
  ///
  /// In es, this message translates to:
  /// **'Vence el {date}'**
  String onboardingExpenseDue(String date);

  /// No description provided for @mapDueTitle.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Tienes un pago para hoy} other{Tienes {count} pagos para hoy}}'**
  String mapDueTitle(int count);

  /// No description provided for @mapDueHint.
  ///
  /// In es, this message translates to:
  /// **'Págalo ahora y elige con qué cuenta: efectivo o tarjeta.'**
  String get mapDueHint;

  /// No description provided for @mapDuePay.
  ///
  /// In es, this message translates to:
  /// **'Pagar'**
  String get mapDuePay;

  /// No description provided for @mapForecastVariable.
  ///
  /// In es, this message translates to:
  /// **'También descuenta tus gastos del día a día, al mes:'**
  String get mapForecastVariable;

  /// No description provided for @voiceNotInPlanTitle.
  ///
  /// In es, this message translates to:
  /// **'El registro por voz es de los planes de pago'**
  String get voiceNotInPlanTitle;

  /// No description provided for @voiceNotInPlanBody.
  ///
  /// In es, this message translates to:
  /// **'Con Premium dictas tus gastos e ingresos y MoneyMap los registra por ti.'**
  String get voiceNotInPlanBody;

  /// No description provided for @categoriesErrorEmoji.
  ///
  /// In es, this message translates to:
  /// **'El nombre de la categoría va sin emojis: el ícono ya la identifica'**
  String get categoriesErrorEmoji;

  /// No description provided for @recurringOverdue.
  ///
  /// In es, this message translates to:
  /// **'Vencido el {date}'**
  String recurringOverdue(String date);

  /// No description provided for @recurringDueToday.
  ///
  /// In es, this message translates to:
  /// **'Vence hoy'**
  String get recurringDueToday;

  /// No description provided for @recurringDueOn.
  ///
  /// In es, this message translates to:
  /// **'Vence el {date}'**
  String recurringDueOn(String date);

  /// No description provided for @recurringPaidAfter.
  ///
  /// In es, this message translates to:
  /// **'Se paga después del {date}'**
  String recurringPaidAfter(String date);

  /// No description provided for @recurringErrorDuplicate.
  ///
  /// In es, this message translates to:
  /// **'Ya tienes uno igual: mismo nombre, monto y frecuencia'**
  String get recurringErrorDuplicate;

  /// No description provided for @onboardingCardBalanceRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe el saldo de la tarjeta, aunque sea 0'**
  String get onboardingCardBalanceRequired;

  /// No description provided for @mapThisMonth.
  ///
  /// In es, this message translates to:
  /// **'{month} · este mes'**
  String mapThisMonth(String month);

  /// No description provided for @mapPastMonthNote.
  ///
  /// In es, this message translates to:
  /// **'Lo que entró, salió y ahorraste ese mes. Safe to Spend y Por pagar son solo del mes actual.'**
  String get mapPastMonthNote;

  /// No description provided for @mapPastMonthBalance.
  ///
  /// In es, this message translates to:
  /// **'Saldo al cierre'**
  String get mapPastMonthBalance;

  /// No description provided for @mapPastMonthMovements.
  ///
  /// In es, this message translates to:
  /// **'Ver los movimientos de {month}'**
  String mapPastMonthMovements(String month);

  /// No description provided for @mapBackToNow.
  ///
  /// In es, this message translates to:
  /// **'Volver a este mes'**
  String get mapBackToNow;

  /// No description provided for @receiptTitle.
  ///
  /// In es, this message translates to:
  /// **'Comprobante'**
  String get receiptTitle;

  /// No description provided for @receiptAttach.
  ///
  /// In es, this message translates to:
  /// **'Adjuntar foto del comprobante'**
  String get receiptAttach;

  /// No description provided for @receiptCamera.
  ///
  /// In es, this message translates to:
  /// **'Sacar una foto'**
  String get receiptCamera;

  /// No description provided for @receiptGallery.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get receiptGallery;

  /// No description provided for @receiptReplace.
  ///
  /// In es, this message translates to:
  /// **'Cambiar foto'**
  String get receiptReplace;

  /// No description provided for @receiptRemove.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get receiptRemove;

  /// No description provided for @receiptAttached.
  ///
  /// In es, this message translates to:
  /// **'Comprobante guardado'**
  String get receiptAttached;

  /// No description provided for @receiptRemoved.
  ///
  /// In es, this message translates to:
  /// **'Comprobante quitado'**
  String get receiptRemoved;

  /// No description provided for @receiptLoadError.
  ///
  /// In es, this message translates to:
  /// **'No pudimos cargar la foto. Toca para reintentar.'**
  String get receiptLoadError;

  /// No description provided for @receiptErrorInvalid.
  ///
  /// In es, this message translates to:
  /// **'La foto tiene que ser JPEG, PNG o WebP, de hasta 5 MB'**
  String get receiptErrorInvalid;

  /// No description provided for @receiptSemantics.
  ///
  /// In es, this message translates to:
  /// **'Foto del comprobante. Toca para verla en grande.'**
  String get receiptSemantics;

  /// No description provided for @quickAddNeedBoth.
  ///
  /// In es, this message translates to:
  /// **'Escribe el monto y elige una categoría para guardar'**
  String get quickAddNeedBoth;

  /// No description provided for @quickAddNeedAmount.
  ///
  /// In es, this message translates to:
  /// **'Escribe el monto para guardar'**
  String get quickAddNeedAmount;

  /// No description provided for @quickAddNeedCategory.
  ///
  /// In es, this message translates to:
  /// **'Elige una categoría para guardar'**
  String get quickAddNeedCategory;

  /// No description provided for @receiptAttachOptional.
  ///
  /// In es, this message translates to:
  /// **'Adjuntar comprobante'**
  String get receiptAttachOptional;

  /// No description provided for @receiptOptional.
  ///
  /// In es, this message translates to:
  /// **'Opcional'**
  String get receiptOptional;

  /// No description provided for @receiptAttachedLabel.
  ///
  /// In es, this message translates to:
  /// **'Comprobante adjunto'**
  String get receiptAttachedLabel;

  /// No description provided for @receiptReminderTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Guardar sin comprobante?'**
  String get receiptReminderTitle;

  /// No description provided for @receiptReminderBody.
  ///
  /// In es, this message translates to:
  /// **'Te recomendamos subir la foto del ticket o la factura: así tienes el respaldo de cada gasto. Puedes adjuntarla ahora o después, desde el gasto.'**
  String get receiptReminderBody;

  /// No description provided for @receiptReminderSkip.
  ///
  /// In es, this message translates to:
  /// **'Guardar sin comprobante'**
  String get receiptReminderSkip;

  /// No description provided for @receiptReminderAttach.
  ///
  /// In es, this message translates to:
  /// **'Adjuntar comprobante'**
  String get receiptReminderAttach;

  /// No description provided for @receiptReminderDontShow.
  ///
  /// In es, this message translates to:
  /// **'No volver a mostrar'**
  String get receiptReminderDontShow;

  /// No description provided for @agendaErrorNotFound.
  ///
  /// In es, this message translates to:
  /// **'El evento no fue encontrado o fue eliminado.'**
  String get agendaErrorNotFound;

  /// No description provided for @agendaErrorValidation.
  ///
  /// In es, this message translates to:
  /// **'Los datos del evento no son válidos.'**
  String get agendaErrorValidation;

  /// No description provided for @agendaLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar la actividad.'**
  String get agendaLoadError;

  /// No description provided for @agendaFormLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar el evento.'**
  String get agendaFormLoadError;

  /// No description provided for @agendaEventNotFound.
  ///
  /// In es, this message translates to:
  /// **'Evento no encontrado'**
  String get agendaEventNotFound;

  /// No description provided for @agendaDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Detalle de Actividad'**
  String get agendaDetailTitle;

  /// No description provided for @agendaNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva Actividad'**
  String get agendaNewTitle;

  /// No description provided for @agendaEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar Actividad'**
  String get agendaEditTitle;

  /// No description provided for @agendaSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Configuración de Agenda'**
  String get agendaSettingsTitle;

  /// No description provided for @agendaSync.
  ///
  /// In es, this message translates to:
  /// **'Sincronización'**
  String get agendaSync;

  /// No description provided for @agendaSettingsTooltip.
  ///
  /// In es, this message translates to:
  /// **'Configuración'**
  String get agendaSettingsTooltip;

  /// No description provided for @agendaFilters.
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get agendaFilters;

  /// No description provided for @agendaCreate.
  ///
  /// In es, this message translates to:
  /// **'Crear Actividad'**
  String get agendaCreate;

  /// No description provided for @agendaSaveChanges.
  ///
  /// In es, this message translates to:
  /// **'Guardar cambios'**
  String get agendaSaveChanges;

  /// No description provided for @agendaSaving.
  ///
  /// In es, this message translates to:
  /// **'Guardando...'**
  String get agendaSaving;

  /// No description provided for @agendaDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get agendaDelete;

  /// No description provided for @agendaEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get agendaEdit;

  /// No description provided for @agendaCancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get agendaCancel;

  /// No description provided for @agendaSeeAll.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get agendaSeeAll;

  /// No description provided for @agendaApplyFilters.
  ///
  /// In es, this message translates to:
  /// **'Aplicar filtros'**
  String get agendaApplyFilters;

  /// No description provided for @agendaClearFilters.
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get agendaClearFilters;

  /// No description provided for @agendaViewList.
  ///
  /// In es, this message translates to:
  /// **'Lista'**
  String get agendaViewList;

  /// No description provided for @agendaViewCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get agendaViewCalendar;

  /// No description provided for @agendaViewDay.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get agendaViewDay;

  /// No description provided for @agendaFilterAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get agendaFilterAll;

  /// No description provided for @agendaFilterActivities.
  ///
  /// In es, this message translates to:
  /// **'Actividades'**
  String get agendaFilterActivities;

  /// No description provided for @agendaFilterPayments.
  ///
  /// In es, this message translates to:
  /// **'Pagos'**
  String get agendaFilterPayments;

  /// No description provided for @agendaBackToCalendar.
  ///
  /// In es, this message translates to:
  /// **'Volver al calendario'**
  String get agendaBackToCalendar;

  /// No description provided for @agendaEmptyTitle.
  ///
  /// In es, this message translates to:
  /// **'No hay eventos programados'**
  String get agendaEmptyTitle;

  /// No description provided for @agendaEmptyBody.
  ///
  /// In es, this message translates to:
  /// **'Toca \"+\" para crear una nueva actividad o recordatorio.'**
  String get agendaEmptyBody;

  /// No description provided for @agendaPaymentsSection.
  ///
  /// In es, this message translates to:
  /// **'Pagos fijos programados'**
  String get agendaPaymentsSection;

  /// No description provided for @agendaToday.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get agendaToday;

  /// No description provided for @agendaTomorrow.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get agendaTomorrow;

  /// agendaNextDue
  ///
  /// In es, this message translates to:
  /// **'Próximo vencimiento: {date}'**
  String agendaNextDue(String date);

  /// No description provided for @agendaPayment.
  ///
  /// In es, this message translates to:
  /// **'Pago'**
  String get agendaPayment;

  /// No description provided for @agendaUpcomingEvents.
  ///
  /// In es, this message translates to:
  /// **'Próximos eventos'**
  String get agendaUpcomingEvents;

  /// No description provided for @agendaNoUpcomingEvents.
  ///
  /// In es, this message translates to:
  /// **'No hay próximos eventos.'**
  String get agendaNoUpcomingEvents;

  /// No description provided for @agendaFieldDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get agendaFieldDate;

  /// No description provided for @agendaFieldSchedule.
  ///
  /// In es, this message translates to:
  /// **'Horario'**
  String get agendaFieldSchedule;

  /// No description provided for @agendaFieldRecurrence.
  ///
  /// In es, this message translates to:
  /// **'Repetición'**
  String get agendaFieldRecurrence;

  /// No description provided for @agendaFieldDescription.
  ///
  /// In es, this message translates to:
  /// **'Descripción'**
  String get agendaFieldDescription;

  /// No description provided for @agendaFieldFrom.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get agendaFieldFrom;

  /// No description provided for @agendaFieldUntil.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get agendaFieldUntil;

  /// No description provided for @agendaTitleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título *'**
  String get agendaTitleLabel;

  /// No description provided for @agendaTitleHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Entrenamiento, Reunión con cliente'**
  String get agendaTitleHint;

  /// No description provided for @agendaTitleRequired.
  ///
  /// In es, this message translates to:
  /// **'El título es obligatorio'**
  String get agendaTitleRequired;

  /// No description provided for @agendaTitleMaxLength.
  ///
  /// In es, this message translates to:
  /// **'Máximo 120 caracteres'**
  String get agendaTitleMaxLength;

  /// No description provided for @agendaDescriptionLabel.
  ///
  /// In es, this message translates to:
  /// **'Descripción (opcional)'**
  String get agendaDescriptionLabel;

  /// No description provided for @agendaDescriptionHint.
  ///
  /// In es, this message translates to:
  /// **'Agrega notas o detalles...'**
  String get agendaDescriptionHint;

  /// No description provided for @agendaActivityTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de actividad'**
  String get agendaActivityTypeLabel;

  /// No description provided for @agendaRepeatLabel.
  ///
  /// In es, this message translates to:
  /// **'Repetir (opcional)'**
  String get agendaRepeatLabel;

  /// No description provided for @agendaSchedulePayment.
  ///
  /// In es, this message translates to:
  /// **'Programar pago'**
  String get agendaSchedulePayment;

  /// No description provided for @agendaRecurrenceNone.
  ///
  /// In es, this message translates to:
  /// **'No se repite'**
  String get agendaRecurrenceNone;

  /// No description provided for @agendaRecurrenceWeekly.
  ///
  /// In es, this message translates to:
  /// **'Cada semana'**
  String get agendaRecurrenceWeekly;

  /// No description provided for @agendaRecurrenceMonthly.
  ///
  /// In es, this message translates to:
  /// **'Cada mes'**
  String get agendaRecurrenceMonthly;

  /// No description provided for @agendaRecurrenceYearly.
  ///
  /// In es, this message translates to:
  /// **'Cada año'**
  String get agendaRecurrenceYearly;

  /// No description provided for @agendaReminderNone.
  ///
  /// In es, this message translates to:
  /// **'Sin recordatorio'**
  String get agendaReminderNone;

  /// No description provided for @agendaReminderAtEvent.
  ///
  /// In es, this message translates to:
  /// **'Al momento del evento'**
  String get agendaReminderAtEvent;

  /// agendaReminderMinutes
  ///
  /// In es, this message translates to:
  /// **'{minutes} minutos antes'**
  String agendaReminderMinutes(int minutes);

  /// No description provided for @agendaReminderHour.
  ///
  /// In es, this message translates to:
  /// **'1 hora antes'**
  String get agendaReminderHour;

  /// agendaReminderHours
  ///
  /// In es, this message translates to:
  /// **'{hours} horas antes'**
  String agendaReminderHours(int hours);

  /// No description provided for @agendaReminderDay.
  ///
  /// In es, this message translates to:
  /// **'1 día antes'**
  String get agendaReminderDay;

  /// No description provided for @agendaSport.
  ///
  /// In es, this message translates to:
  /// **'Deporte'**
  String get agendaSport;

  /// No description provided for @agendaStudy.
  ///
  /// In es, this message translates to:
  /// **'Estudio'**
  String get agendaStudy;

  /// No description provided for @agendaWork.
  ///
  /// In es, this message translates to:
  /// **'Trabajo'**
  String get agendaWork;

  /// No description provided for @agendaMeeting.
  ///
  /// In es, this message translates to:
  /// **'Reunión'**
  String get agendaMeeting;

  /// No description provided for @agendaAppointment.
  ///
  /// In es, this message translates to:
  /// **'Cita'**
  String get agendaAppointment;

  /// No description provided for @agendaPersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get agendaPersonal;

  /// No description provided for @agendaOther.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get agendaOther;

  /// No description provided for @agendaDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar esta actividad?'**
  String get agendaDeleteTitle;

  /// agendaDeleteBody
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer. Se eliminarán todas las ocurrencias futuras de \"{title}\".'**
  String agendaDeleteBody(String title);

  /// No description provided for @agendaExternalCalendar.
  ///
  /// In es, this message translates to:
  /// **'Calendario externo'**
  String get agendaExternalCalendar;

  /// No description provided for @agendaGoogleCalendar.
  ///
  /// In es, this message translates to:
  /// **'Google Calendar'**
  String get agendaGoogleCalendar;

  /// No description provided for @agendaComingSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximamente'**
  String get agendaComingSoon;

  /// No description provided for @agendaRemindersSection.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios'**
  String get agendaRemindersSection;

  /// No description provided for @agendaRemindersTitle.
  ///
  /// In es, this message translates to:
  /// **'Recordatorios de actividades'**
  String get agendaRemindersTitle;

  /// No description provided for @agendaRemindersLead.
  ///
  /// In es, this message translates to:
  /// **'Recibe avisos antes de que comiencen tus actividades'**
  String get agendaRemindersLead;

  /// No description provided for @agendaLeadTime.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de anticipación'**
  String get agendaLeadTime;

  /// No description provided for @agendaDefaultView.
  ///
  /// In es, this message translates to:
  /// **'Vista por defecto'**
  String get agendaDefaultView;

  /// No description provided for @agendaViewListDay.
  ///
  /// In es, this message translates to:
  /// **'Lista agrupada por día'**
  String get agendaViewListDay;

  /// No description provided for @agendaViewCalendarMonth.
  ///
  /// In es, this message translates to:
  /// **'Calendario mensual'**
  String get agendaViewCalendarMonth;

  /// No description provided for @agendaSyncConnect.
  ///
  /// In es, this message translates to:
  /// **'Conecta tu calendario'**
  String get agendaSyncConnect;

  /// No description provided for @agendaSyncBody.
  ///
  /// In es, this message translates to:
  /// **'Sincroniza tus eventos con calendarios externos para ver tus actividades y finanzas en un solo lugar.'**
  String get agendaSyncBody;

  /// No description provided for @agendaSyncPhase2.
  ///
  /// In es, this message translates to:
  /// **'Integración en desarrollo (Fase 2)'**
  String get agendaSyncPhase2;

  /// No description provided for @agendaActivity.
  ///
  /// In es, this message translates to:
  /// **'Actividad'**
  String get agendaActivity;

  /// No description provided for @agendaReminder.
  ///
  /// In es, this message translates to:
  /// **'Recordatorio'**
  String get agendaReminder;

  /// No description provided for @agendaCalendars.
  ///
  /// In es, this message translates to:
  /// **'Calendarios'**
  String get agendaCalendars;

  /// No description provided for @agendaMyCalendar.
  ///
  /// In es, this message translates to:
  /// **'Mi calendario'**
  String get agendaMyCalendar;

  /// No description provided for @agendaErrorNetwork.
  ///
  /// In es, this message translates to:
  /// **'Revisá tu conexión e intentá de nuevo'**
  String get agendaErrorNetwork;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'nl',
    'pl',
    'pt',
    'ro',
    'sv',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
