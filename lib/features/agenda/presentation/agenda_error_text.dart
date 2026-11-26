import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// Texto descriptivo de un fallo en las llamadas de agenda (RF-12).
String agendaErrorText(AppLocalizations l10n, Object error) {
  if (error is ApiException) {
    switch (error.code) {
      case ApiException.network:
        return l10n.agendaErrorNetwork;
      case ApiException.notFound:
        return l10n.agendaErrorNotFound;
      case ApiException.validationError:
        return l10n.agendaErrorValidation;
      default:
        return l10n.errorUnknown;
    }
  }
  return l10n.errorUnknown;
}
