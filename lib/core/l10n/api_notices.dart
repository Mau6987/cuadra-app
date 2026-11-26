import 'package:intl/intl.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart' show categoryName;
import 'package:moneymap_app/core/l10n/notice_texts.dart';

// ---- Inbox notices (notify/domain/messages.py of the back) ----
//
// The back writes them in Spanish; the app recognizes each sentence and
// rebuilds it in the chosen language. One that does not match (a newer
// sentence) stays as it came, and Spanish stays as it is.

const _esMonths = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', //
  'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
];

/// Recognizes the sentences the back builds and rebuilds them in
/// [language].
({String title, String body}) noticeText(
  String type,
  String title,
  String body,
  String language,
) {
  final t = noticeTexts[language];
  if (t == null) return (title: title, body: body);
  RegExpMatch? m;
  bool match(String pattern, String text) =>
      (m = RegExp(pattern, unicode: true).firstMatch(text)) != null;
  String g(int i) => m![i]!;

  String? when(String text) {
    if (text == 'hoy') return t.today;
    if (text == 'mañana') return t.tomorrow;
    final on = RegExp(r'^el (\d\d)/(\d\d)$').firstMatch(text);
    return on == null ? null : t.on(on[1]!, on[2]!);
  }

  final open = switch (body) {
    'Abre MoneyMap para verlo.' || 'Abre MoneyMap para verla.' => t.open,
    'Abre MoneyMap para verlos.' => t.openThem,
    'Abre MoneyMap para ver cómo va.' => t.openHow,
    _ => null,
  };

  switch (type) {
    case 'recurring.due_soon':
      String? out;
      if (match(r'^Tienes un pago recurrente (.+)$', title)) {
        final w = when(g(1));
        if (w != null) out = t.oneDue(w);
      } else if (match(r'^Tienes (\d+) pagos recurrentes (.+)$', title)) {
        final w = when(g(2));
        if (w != null) out = t.manyDue(g(1), w);
      }
      // The body with amounts is the list of payments the person wrote.
      return (title: out ?? title, body: open ?? body);
    case 'money_story.ready':
      var text = body;
      if (match(r'^Mira cómo te fue en (\p{L}+)\.$', body)) {
        final index = _esMonths.indexOf(g(1).toLowerCase());
        if (index >= 0) {
          text = t.story(
            DateFormat('MMMM', language).format(DateTime(2026, index + 1)),
          );
        }
      }
      return (
        title: title == 'Tu Money Story está lista' ? t.storyTitle : title,
        body: text,
      );
    case 'goal.milestone' || 'goal.achieved':
      var out = title;
      if (title == 'Cumpliste tu meta') {
        out = t.achieved;
      } else if (match(r'^Vas por el (\d+) % de tu meta$', title)) {
        out = t.at(g(1));
      }
      var text = open;
      if (text == null && match(r'^(.+): llegaste a (.+)\.$', body)) {
        text = t.reached(g(1), g(2));
      }
      if (text == null && match(r'^(.+): llevas (.+) de (.+)\.$', body)) {
        text = t.progress(g(1), g(2), g(3));
      }
      return (title: out, body: text ?? body);
    case 'budget.threshold' || 'budget.exceeded':
      var out = title;
      if (title == 'Superaste un presupuesto') {
        out = t.overBudget;
      } else if (title == 'Usaste el 80 % de un presupuesto') {
        out = t.used80Budget;
      } else if (match(r'^Superaste tu presupuesto de (.+)$', title)) {
        out = t.over(categoryName(g(1), language));
      } else if (match(r'^Usaste el 80 % de (.+)$', title)) {
        out = t.used80(categoryName(g(1), language));
      }
      var text = open;
      if (text == null && match(r'^Llevas (.+) de (.+) este mes\.$', body)) {
        text = t.spent(g(1), g(2));
      }
      return (title: out, body: text ?? body);
    default:
      return (title: title, body: body);
  }
}
