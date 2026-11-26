/// What makes a name the user types a real name: at least one letter or
/// digit, in any alphabet. "Netflix", "Luz 2", "Café" and "Netflix 🎬" pass;
/// "-", "...", "🐶" or "🐶🐱" alone do not (BUG-002, BUG-003).
abstract final class NameRules {
  static final _letterOrDigit = RegExp(r'[\p{L}\p{N}]', unicode: true);

  /// True when [text] has at least one letter or digit.
  static bool hasText(String text) => _letterOrDigit.hasMatch(text);

  // The emoji blocks: pictographs, symbols, dingbats, flags and the emoji
  // variation selector.
  static final _emoji = RegExp(
    r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\u{FE0F}]',
    unicode: true,
  );

  /// True when [text] has an emoji. A category already has its icon, so its
  /// name is only text (BUG-010, BUG-011).
  static bool hasEmoji(String text) => _emoji.hasMatch(text);
}

/// The description of a movement (BUG-004, BUG-005, BUG-050). It is
/// optional; when written it needs letters or digits, it is saved without
/// spaces around and with single spaces inside, and it fits the database
/// (at most [maxLength] characters).
abstract final class DescriptionRules {
  /// As `finance.transactions.description` in the database.
  static const maxLength = 200;

  static final _spaces = RegExp(r'\s+');

  /// "  Almuerzo   con\nel equipo " is saved as "Almuerzo con el equipo".
  static String normalize(String text) => text.trim().replaceAll(_spaces, ' ');

  /// True when [text] can be saved: empty, or with text and short enough.
  static bool isValid(String text) => problem(text) == null;

  /// Why [text] cannot be saved, or null: [DescriptionProblem.noText] for
  /// "-", "..." or emojis alone, [DescriptionProblem.tooLong] past the
  /// database's characters (an emoji can count as two).
  static DescriptionProblem? problem(String text) {
    final value = normalize(text);
    if (value.isEmpty) return null;
    if (!NameRules.hasText(value)) return DescriptionProblem.noText;
    if (value.runes.length > maxLength) return DescriptionProblem.tooLong;
    return null;
  }
}

/// What is wrong with a description (BUG-050).
enum DescriptionProblem { noText, tooLong }
