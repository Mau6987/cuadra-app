import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/text/name_rules.dart';

void main() {
  test('BUG-002 a name needs a letter or a digit', () {
    for (final ok in [
      'Netflix',
      'Luz 2',
      'Café',
      'wifi casa',
      'Netflix 🎬',
      '5',
    ]) {
      expect(NameRules.hasText(ok), isTrue, reason: ok);
    }
    for (final bad in ['-', '...', '🐶', '🐶🐱', '  ', '—', '💡💡']) {
      expect(NameRules.hasText(bad), isFalse, reason: bad);
    }
  });

  group('BUG-050 DescriptionRules', () {
    test('normalize trims and leaves single spaces', () {
      expect(
        DescriptionRules.normalize('  Almuerzo   con\n\tel equipo '),
        'Almuerzo con el equipo',
      );
      expect(DescriptionRules.normalize('   '), '');
    });

    test('empty is fine; symbols or emojis alone are not', () {
      expect(DescriptionRules.problem(''), isNull);
      expect(DescriptionRules.problem('   '), isNull);
      expect(DescriptionRules.problem('Almuerzo'), isNull);
      expect(DescriptionRules.problem('Netflix 🎬'), isNull);
      for (final bad in ['-', '...', '🐶', '🐶🐱', r'$%&']) {
        expect(
          DescriptionRules.problem(bad),
          DescriptionProblem.noText,
          reason: bad,
        );
      }
    });

    test('at most 200 characters, as the database counts them', () {
      expect(DescriptionRules.problem('a' * 200), isNull);
      expect(DescriptionRules.problem('a' * 201), DescriptionProblem.tooLong);
      // Spaces around do not count: they are not saved.
      expect(DescriptionRules.problem('  ${'a' * 200}  '), isNull);
      // A flag is one character on screen but two in the database.
      expect(
        DescriptionRules.problem('a${'🇧🇴' * 100}'),
        DescriptionProblem.tooLong,
      );
    });
  });

  test('BUG-010 and BUG-011 an emoji in a category name is found', () {
    for (final name in ['zapatos 👟', '🐶', 'Casa ❤️', 'Viaje ✈', 'Top ⭐']) {
      expect(NameRules.hasEmoji(name), isTrue, reason: name);
    }
    for (final name in ['Comida', 'Café', 'Niño 2', 'Luz & agua', 'Viaje #1']) {
      expect(NameRules.hasEmoji(name), isFalse, reason: name);
    }
  });
}
