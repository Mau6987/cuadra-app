import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// Nombre visible de un tipo de actividad: el código de la API en el idioma
/// de la app; sin tipo, "Actividad".
String agendaActivityTypeLabel(AppLocalizations l10n, String? type) =>
    switch (type) {
      'sport' => l10n.agendaSport,
      'study' => l10n.agendaStudy,
      'work' => l10n.agendaWork,
      'meeting' => l10n.agendaMeeting,
      'date' => l10n.agendaAppointment,
      'personal' => l10n.agendaPersonal,
      'other' => l10n.agendaOther,
      _ => l10n.agendaActivity,
    };
