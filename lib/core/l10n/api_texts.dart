import 'package:moneymap_app/core/l10n/api_notices.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

export 'package:moneymap_app/core/l10n/api_notices.dart' show noticeText;

/// The texts that arrive from the API in Spanish (MM-192): the starting
/// categories and plans and the inbox notices. The API does not translate
/// them, so the app recognizes them and shows them in the chosen language.
/// What the person or the administrator wrote (a renamed category, a plan
/// with another name) is shown as it is.
extension ApiTexts on AppLocalizations {
  String get _language => localeName.split(RegExp('[_-]')).first;

  /// The name of a category; if it is not one of the starting ones, its own.
  String category(String name) => categoryName(name, _language);

  /// The same for a category that may be missing.
  String? categoryOrNull(String? name) => name == null ? null : category(name);

  /// The short name of a plan feature; one the app does not know uses the
  /// API's description.
  String feature(String key, String description) =>
      featureName(key, description, _language);

  /// The name of a plan; if the administrator changed it, the one they wrote.
  String plan(String code, String name) => planName(code, name, _language);

  /// The title and body of a notice the back wrote.
  ({String title, String body}) notice(
    String type,
    String title,
    String body,
  ) => noticeText(type, title, body, _language);
}

/// The order of the names in every row below.
const _languages = ['es', 'en', 'pt', 'fr', 'it', 'de', 'nl', 'pl', 'sv', 'ro'];

/// A row is one name per language, in the order of [_languages].
List<String> _row(String names) => names.split('|');

/// The rows of a table, one per line.
Iterable<String> _lines(String table) =>
    table.split('\n').where((line) => line.isNotEmpty);

String _pick(List<String> names, String language) {
  final index = _languages.indexOf(language);
  return names[index < 0 ? 0 : index];
}

/// `catalog.category_templates` of the back, and the demo ones.
const _categories = '''
Salario|Salary|Salário|Salaire|Stipendio|Gehalt|Salaris|Wynagrodzenie|Lön|Salariu
Trabajo independiente|Freelance|Trabalho autônomo|Travail indépendant|Lavoro autonomo|Selbstständige Arbeit|Freelance|Praca na własny rachunek|Frilansarbete|Activitate independentă
Emprendimiento|Business|Empreendimento|Entreprise|Attività in proprio|Eigenes Geschäft|Eigen bedrijf|Własny biznes|Eget företag|Afacere proprie
Mesada familiar|Family support|Mesada familiar|Aide familiale|Aiuto familiare|Familienunterstützung|Steun van familie|Wsparcie rodziny|Bidrag från familjen|Sprijin familial
Inversiones e intereses|Investments|Investimentos e juros|Placements et intérêts|Investimenti e interessi|Anlagen und Zinsen|Beleggingen en rente|Inwestycje i odsetki|Investeringar och ränta|Investiții și dobânzi
Otros ingresos|Other income|Outras receitas|Autres revenus|Altre entrate|Sonstige Einnahmen|Overige inkomsten|Inne wpływy|Övriga inkomster|Alte venituri
Vivienda y alquiler|Housing|Moradia e aluguel|Logement et loyer|Casa e affitto|Wohnen und Miete|Wonen en huur|Mieszkanie i czynsz|Boende och hyra|Locuință și chirie
Servicios básicos|Utilities|Contas da casa|Factures|Bollette|Nebenkosten|Vaste lasten|Rachunki|Räkningar|Utilități
Supermercado|Groceries|Supermercado|Courses|Spesa|Lebensmittel|Boodschappen|Zakupy spożywcze|Mat och livsmedel|Cumpărături alimentare
Transporte|Transport|Transporte|Transport|Trasporti|Verkehr|Vervoer|Transport|Transport|Transport
Salud|Health|Saúde|Santé|Salute|Gesundheit|Gezondheid|Zdrowie|Hälsa|Sănătate
Educación|Education|Educação|Éducation|Istruzione|Bildung|Onderwijs|Edukacja|Utbildning|Educație
Deudas y créditos|Debt payments|Dívidas e créditos|Dettes et crédits|Debiti e prestiti|Schulden und Kredite|Schulden en leningen|Długi i kredyty|Skulder och lån|Datorii și credite
Seguros|Insurance|Seguros|Assurances|Assicurazioni|Versicherungen|Verzekeringen|Ubezpieczenia|Försäkringar|Asigurări
Restaurantes|Restaurants|Restaurantes|Restaurants|Ristoranti|Restaurants|Restaurants|Restauracje|Restauranger|Restaurante
Delivery de comida|Food delivery|Delivery de comida|Livraison de repas|Consegna a domicilio|Essenslieferung|Maaltijdbezorging|Dostawa jedzenia|Matleverans|Livrare de mâncare
Entretenimiento|Entertainment|Entretenimento|Loisirs|Svago|Freizeit|Vrije tijd|Rozrywka|Nöje|Divertisment
Suscripciones|Subscriptions|Assinaturas|Abonnements|Abbonamenti|Abos|Abonnementen|Subskrypcje|Prenumerationer|Abonamente
Compras|Shopping|Compras|Shopping|Shopping|Shopping|Winkelen|Zakupy|Shopping|Cumpărături
Viajes|Travel|Viagens|Voyages|Viaggi|Reisen|Reizen|Podróże|Resor|Călătorii
Cuidado personal|Personal care|Cuidados pessoais|Soins personnels|Cura personale|Körperpflege|Persoonlijke verzorging|Pielęgnacja|Personlig vård|Îngrijire personală
Regalos|Gifts|Presentes|Cadeaux|Regali|Geschenke|Cadeaus|Prezenty|Presenter|Cadouri
Otros gastos|Other expenses|Outras despesas|Autres dépenses|Altre spese|Sonstige Ausgaben|Overige uitgaven|Inne wydatki|Övriga utgifter|Alte cheltuieli
Comida|Food|Comida|Alimentation|Cibo|Essen|Eten|Jedzenie|Mat|Mâncare
Vivienda|Home|Moradia|Logement|Casa|Wohnen|Wonen|Mieszkanie|Boende|Locuință
Salidas|Going out|Passeios|Sorties|Uscite|Ausgehen|Uitgaan|Wyjścia|Nöjen ute|Ieșiri
''';

/// Any of its names, in any language, finds the row.
final Map<String, List<String>> _byName = {
  for (final row in _lines(_categories).map(_row))
    for (final name in row) name.toLowerCase(): row,
};

String categoryName(String name, String language) {
  final names = _byName[name.trim().toLowerCase()];
  return names == null ? name : _pick(names, language);
}

/// The features of the plans, by key (`billing.features` of the back).
const _features = '''
finance.cards|Tarjetas|Cards|Cartões|Cartes|Carte|Karten|Kaarten|Karty|Kort|Carduri
finance.currencies|Monedas|Currencies|Moedas|Devises|Valute|Währungen|Valuta|Waluty|Valutor|Monede
goals.active|Metas|Goals|Metas|Objectifs|Obiettivi|Ziele|Doelen|Cele|Mål|Obiective
planning.budgets|Presupuestos|Budgets|Orçamentos|Budgets|Budget|Budgets|Budgetten|Budżety|Budgetar|Bugete
ai.voice_entries|Dictados por mes|Dictations a month|Ditados por mês|Dictées par mois|Dettature al mese|Diktate pro Monat|Spraakinvoeren per maand|Dyktowania miesięcznie|Dikteringar per månad|Dictări pe lună
planning.affordability_checks|Can I Afford It? por mes|Can I Afford It? a month|Can I Afford It? por mês|Can I Afford It? par mois|Can I Afford It? al mese|Can I Afford It? pro Monat|Can I Afford It? per maand|Can I Afford It? miesięcznie|Can I Afford It? per månad|Can I Afford It? pe lună
notify.push|Avisos push|Push notifications|Notificações push|Notifications push|Notifiche push|Push-Benachrichtigungen|Pushmeldingen|Powiadomienia push|Push-aviseringar|Notificări push
reports.money_story|Money Story|Money Story|Money Story|Money Story|Money Story|Money Story|Money Story|Money Story|Money Story|Money Story
''';

/// The key goes first in each line, before the names.
final Map<String, List<String>> _featureNames = {
  for (final line in _lines(_features))
    line.substring(0, line.indexOf('|')): _row(
      line.substring(line.indexOf('|') + 1),
    ),
};

String featureName(String key, String description, String language) {
  final names = _featureNames[key];
  return names == null ? description : _pick(names, language);
}

/// The names the plans are born with (seed of the back); `#` is the number.
const _seedPlans = '''
Gratuito|Free|Gratuito|Gratuit|Gratuito|Gratis|Gratis|Darmowy|Gratis|Gratuit
Plan de pago #|Paid plan #|Plano pago #|Forfait payant #|Piano a pagamento #|Bezahltarif #|Betaald abonnement #|Plan płatny #|Betalplan #|Plan plătit #
''';

final Map<String, List<String>> _plans = {
  'free': _row(_lines(_seedPlans).first),
  for (final n in ['1', '2', '3'])
    'paid_$n': _row(_lines(_seedPlans).last.replaceAll('#', n)),
};

String planName(String code, String name, String language) {
  final names = _plans[code];
  if (names == null || !names.contains(name)) return name;
  return _pick(names, language);
}
