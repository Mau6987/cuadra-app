import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';

void main() {
  setUpAll(initializeDateFormatting);

  group('API texts in the chosen language (MM-192)', () {
    test('translates the starting categories and keeps the person ones', () {
      expect(categoryName('Supermercado', 'en'), 'Groceries');
      expect(categoryName('Salud', 'pt'), 'Saúde');
      expect(categoryName('Health', 'es'), 'Salud');
      expect(categoryName('Mi negocio', 'en'), 'Mi negocio');
    });

    test('translates the seed plan names but not one the admin wrote', () {
      expect(planName('free', 'Gratuito', 'en'), 'Free');
      expect(planName('paid_1', 'Plan de pago 1', 'pt'), 'Plano pago 1');
      expect(planName('paid_1', 'Plus', 'en'), 'Plus');
    });

    test('names the plan features by key and keeps an unknown one', () {
      expect(featureName('finance.cards', 'Tarjetas', 'en'), 'Cards');
      expect(featureName('ai.voice_entries', 'x', 'pt'), 'Ditados por mês');
      expect(featureName('new.thing', 'Algo nuevo', 'en'), 'Algo nuevo');
    });

    test('rebuilds every inbox sentence the back writes', () {
      ({String title, String body}) en(String t, String title, String b) =>
          noticeText(t, title, b, 'en');

      expect(
        en(
          'recurring.due_soon',
          'Tienes 2 pagos recurrentes mañana',
          'Abre MoneyMap para verlos.',
        ),
        (
          title: 'You have 2 recurring payments tomorrow',
          body: 'Open MoneyMap to see them.',
        ),
      );
      expect(
        en(
          'recurring.due_soon',
          'Tienes un pago recurrente el 05/11',
          'Netflix (Bs 60.00).',
        ).title,
        'You have a recurring payment on 11/05',
      );
      expect(
        en(
          'money_story.ready',
          'Tu Money Story está lista',
          'Mira cómo te fue en octubre.',
        ),
        (title: 'Your Money Story is ready', body: 'See how October went.'),
      );
      expect(
        en(
          'goal.milestone',
          'Vas por el 50 % de tu meta',
          'Viaje: llevas Bs 500.00 de Bs 1000.00.',
        ),
        (
          title: "You're at 50 % of your goal",
          body: 'Viaje: Bs 500.00 of Bs 1000.00 saved.',
        ),
      );
      expect(
        en(
          'goal.achieved',
          'Cumpliste tu meta',
          'Abre MoneyMap para verla.',
        ).title,
        'You reached your goal',
      );
      expect(
        en(
          'budget.exceeded',
          'Superaste tu presupuesto de Supermercado',
          'Llevas Bs 900.00 de Bs 800.00 este mes.',
        ),
        (
          title: 'You went over your Groceries budget',
          body: 'Bs 900.00 of Bs 800.00 spent this month.',
        ),
      );
      expect(
        noticeText(
          'budget.threshold',
          'Usaste el 80 % de Salud',
          'x',
          'pt',
        ).title,
        'Você usou 80 % de Saúde',
      );
    });

    test('leaves Spanish and unknown sentences as they came', () {
      const title = 'Tu Money Story está lista';
      const body = 'Mira cómo te fue en octubre.';
      expect(noticeText('money_story.ready', title, body, 'es'), (
        title: title,
        body: body,
      ));
      expect(noticeText('security.new_login', 'Nuevo inicio', 'Chrome', 'en'), (
        title: 'Nuevo inicio',
        body: 'Chrome',
      ));
    });
  });
}
