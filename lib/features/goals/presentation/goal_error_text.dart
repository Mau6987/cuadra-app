import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The Spanish text of a goals call that failed.
String goalErrorText(AppLocalizations l10n, Object error) =>
    switch (error is ApiException ? error.code : ApiException.unknown) {
      ApiException.network => l10n.errorNetwork,
      ApiException.planLimit => l10n.goalsErrorPlanLimit,
      ApiException.invalidAmount => l10n.accountsErrorAmount,
      ApiException.currencyUnavailable => l10n.accountsErrorCurrencyUnavailable,
      ApiException.notFound => l10n.goalsNotFound,
      ApiException.goalInsufficient => l10n.goalsErrorInsufficient,
      ApiException.currencyMismatch => l10n.goalsErrorCurrency,
      ApiException.accountInsufficient => l10n.goalsErrorAccountBalance,
      // BUG-049: the API also checks it, in case the goal changed meanwhile.
      ApiException.contributionExceedsRemaining =>
        l10n.goalsErrorExceedsRemaining,
      ApiException.goalClosed => l10n.goalsErrorClosed,
      ApiException.goalNameTaken => l10n.goalsErrorNameTaken,
      ApiException.goalHasSaved => l10n.goalsErrorHasSaved,
      _ => l10n.errorUnknown,
    };
