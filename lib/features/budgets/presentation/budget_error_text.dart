import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The Spanish text of a budgets call that failed.
String budgetErrorText(AppLocalizations l10n, Object error) =>
    switch (error is ApiException ? error.code : ApiException.unknown) {
      ApiException.network => l10n.errorNetwork,
      ApiException.planLimit => l10n.budgetsErrorPlanLimit,
      ApiException.budgetExists => l10n.budgetsErrorExists,
      ApiException.invalidAmount => l10n.accountsErrorAmount,
      ApiException.currencyUnavailable => l10n.accountsErrorCurrencyUnavailable,
      ApiException.notFound => l10n.budgetsNotFound,
      _ => l10n.errorUnknown,
    };
