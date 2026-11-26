import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The Spanish text of a fixed income or expense call that failed.
String recurringErrorText(AppLocalizations l10n, Object error) =>
    switch (error is ApiException ? error.code : ApiException.unknown) {
      ApiException.network => l10n.errorNetwork,
      ApiException.invalidAmount => l10n.accountsErrorAmount,
      ApiException.currencyMismatch => l10n.quickAddErrorCurrencyMismatch,
      ApiException.planLimit => l10n.recurringErrorPlanLimit,
      ApiException.notFound => l10n.recurringNotFound,
      ApiException.accountInsufficient => l10n.errorAccountInsufficient,
      ApiException.accountRequired => l10n.recurringPayPickAccount,
      // BUG-012: the API also refuses the same one (the web, an old app).
      ApiException.recurringDuplicate => l10n.recurringErrorDuplicate,
      _ => l10n.errorUnknown,
    };
