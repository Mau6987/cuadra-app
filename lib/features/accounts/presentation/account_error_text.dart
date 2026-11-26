import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The Spanish text of an accounts call that failed (spec 002, RF-16).
String accountErrorText(AppLocalizations l10n, Object error) =>
    switch (error is ApiException ? error.code : ApiException.unknown) {
      ApiException.network => l10n.errorNetwork,
      ApiException.planLimit => l10n.accountsErrorPlanLimit,
      ApiException.accountNameTaken => l10n.accountsErrorNameTaken,
      ApiException.accountCurrencyLocked => l10n.accountsErrorCurrencyLocked,
      ApiException.currencyUnavailable => l10n.accountsErrorCurrencyUnavailable,
      ApiException.invalidAmount => l10n.accountsErrorAmount,
      ApiException.validationError => l10n.accountsErrorValidation,
      _ => l10n.errorUnknown,
    };
