import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/widgets/glass.dart';

/// Colors from the MoneyMap mockup ("00 · Paleta de colores") that Material's
/// [ColorScheme] lacks. The mockup is light only; the dark values keep the
/// same roles on a dark ground.
@immutable
class MoneyMapColors extends ThemeExtension<MoneyMapColors> {
  const MoneyMapColors({
    required this.cardFill,
    required this.cardBorder,
    required this.shadow,
    required this.fieldFill,
    required this.fieldBorder,
    required this.fieldErrorFill,
    required this.danger,
    required this.divider,
    required this.mutedText,
    required this.success,
    required this.onSuccessContainer,
    required this.successContainer,
    required this.warning,
    required this.segmentSelected,
    required this.onSegmentSelected,
    required this.avatarFill,
    required this.onAvatarFill,
    required this.onWarning,
  });

  static const light = MoneyMapColors(
    // Liquid glass for small pieces (buttons, chips, rows): white at 72 %
    // over the sky-blue ground; big panes use GlassCard, which also blurs.
    cardFill: Color(0xB8FFFFFF),
    cardBorder: Color(0xD1FFFFFF),
    // Ink, used at low opacity for the soft card shadow.
    shadow: Color(0xFF151936),
    // The mockup's `.fld`: ink at 4.5 % with no visible edge; coral at 6 %
    // and a coral edge when the value is wrong.
    fieldFill: Color(0x0B151936),
    fieldBorder: Color(0x00151936),
    fieldErrorFill: Color(0x0FD25A42),
    // Coral from the palette: error borders and the "expired" hero.
    danger: Color(0xFFD25A42),
    divider: Color(0x24151936),
    mutedText: Color(0xFF555B7E),
    success: Color(0xFF2E8A62),
    onSuccessContainer: Color(0xFF22714F),
    successContainer: Color(0x293E9C73),
    warning: Color(0xFFE2A93C),
    segmentSelected: Color(0xE6151936),
    onSegmentSelected: Colors.white,
    // The Map's avatar: soft coral with dark coral initials.
    avatarFill: Color(0xFFFDE3DA),
    onAvatarFill: Color(0xFF8A2E1E),
    // Amber text from the palette (#E2A93C is too light for text).
    onWarning: Color(0xFF9A6A0C),
  );

  static const dark = MoneyMapColors(
    cardFill: Color(0x1FFFFFFF),
    cardBorder: Color(0x14FFFFFF),
    shadow: Colors.black,
    fieldFill: Color(0xFF262838),
    fieldBorder: Color(0x00FFFFFF),
    fieldErrorFill: Color(0x24F08C77),
    danger: Color(0xFFF08C77),
    divider: Color(0x24FFFFFF),
    mutedText: Color(0xFFA6A9BC),
    success: Color(0xFF5CC495),
    onSuccessContainer: Color(0xFF8EE0BF),
    successContainer: Color(0x335CC495),
    warning: Color(0xFFF0B85A),
    segmentSelected: Color(0xFFE6E7F0),
    onSegmentSelected: Color(0xFF14151D),
    avatarFill: Color(0xFF4A2A24),
    onAvatarFill: Color(0xFFFFC9BC),
    onWarning: Color(0xFFF0C674),
  );

  final Color cardFill;
  final Color cardBorder;
  final Color shadow;
  final Color fieldFill;
  final Color fieldBorder;
  final Color fieldErrorFill;
  final Color danger;
  final Color divider;
  final Color mutedText;
  final Color success;
  final Color onSuccessContainer;
  final Color successContainer;
  final Color warning;
  final Color segmentSelected;
  final Color onSegmentSelected;
  final Color avatarFill;
  final Color onAvatarFill;
  final Color onWarning;

  /// The mockup's card shadow: `0 1px 2px` at 6 % and `0 10px 24px -12px`
  /// at 18 % of [shadow].
  List<BoxShadow> get cardShadows => [
    BoxShadow(
      color: shadow.withValues(alpha: 0.06),
      blurRadius: 2,
      offset: const Offset(0, 1),
    ),
    BoxShadow(
      color: shadow.withValues(alpha: 0.18),
      blurRadius: 24,
      spreadRadius: -12,
      offset: const Offset(0, 10),
    ),
  ];

  @override
  MoneyMapColors copyWith({
    Color? cardFill,
    Color? cardBorder,
    Color? shadow,
    Color? fieldFill,
    Color? fieldBorder,
    Color? fieldErrorFill,
    Color? danger,
    Color? divider,
    Color? mutedText,
    Color? success,
    Color? onSuccessContainer,
    Color? successContainer,
    Color? warning,
    Color? segmentSelected,
    Color? onSegmentSelected,
    Color? avatarFill,
    Color? onAvatarFill,
    Color? onWarning,
  }) => MoneyMapColors(
    cardFill: cardFill ?? this.cardFill,
    cardBorder: cardBorder ?? this.cardBorder,
    shadow: shadow ?? this.shadow,
    fieldFill: fieldFill ?? this.fieldFill,
    fieldBorder: fieldBorder ?? this.fieldBorder,
    fieldErrorFill: fieldErrorFill ?? this.fieldErrorFill,
    danger: danger ?? this.danger,
    divider: divider ?? this.divider,
    mutedText: mutedText ?? this.mutedText,
    success: success ?? this.success,
    onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
    successContainer: successContainer ?? this.successContainer,
    warning: warning ?? this.warning,
    segmentSelected: segmentSelected ?? this.segmentSelected,
    onSegmentSelected: onSegmentSelected ?? this.onSegmentSelected,
    avatarFill: avatarFill ?? this.avatarFill,
    onAvatarFill: onAvatarFill ?? this.onAvatarFill,
    onWarning: onWarning ?? this.onWarning,
  );

  @override
  MoneyMapColors lerp(MoneyMapColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return MoneyMapColors(
      cardFill: mix(cardFill, other.cardFill),
      cardBorder: mix(cardBorder, other.cardBorder),
      shadow: mix(shadow, other.shadow),
      fieldFill: mix(fieldFill, other.fieldFill),
      fieldBorder: mix(fieldBorder, other.fieldBorder),
      fieldErrorFill: mix(fieldErrorFill, other.fieldErrorFill),
      danger: mix(danger, other.danger),
      divider: mix(divider, other.divider),
      mutedText: mix(mutedText, other.mutedText),
      success: mix(success, other.success),
      onSuccessContainer: mix(onSuccessContainer, other.onSuccessContainer),
      successContainer: mix(successContainer, other.successContainer),
      warning: mix(warning, other.warning),
      segmentSelected: mix(segmentSelected, other.segmentSelected),
      onSegmentSelected: mix(onSegmentSelected, other.onSegmentSelected),
      avatarFill: mix(avatarFill, other.avatarFill),
      onAvatarFill: mix(onAvatarFill, other.onAvatarFill),
      onWarning: mix(onWarning, other.onWarning),
    );
  }
}

extension MoneyMapThemeX on BuildContext {
  MoneyMapColors get moneyMapColors =>
      Theme.of(this).extension<MoneyMapColors>() ?? MoneyMapColors.light;
}

/// Default accent color of the mockup (indigo).
const defaultAccent = Color(0xFF3E4BD2);

/// The mockup's typeface, bundled under assets/fonts/manrope.
const _fontFamily = 'Manrope';

abstract final class AppTheme {
  static ThemeData light({Color accent = defaultAccent}) => _build(
    ColorScheme.fromSeed(seedColor: accent).copyWith(
      primary: accent,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: const Color(0xFF151936),
      surfaceContainerLowest: const Color(0xFFEEF0F3),
      outlineVariant: const Color(0x24151936),
      // Coral text from the palette (#D25A42 is too light for text).
      error: const Color(0xFFC8492F),
    ),
    MoneyMapColors.light,
  );

  static ThemeData dark({Color accent = defaultAccent}) => _build(
    ColorScheme.fromSeed(
      seedColor: accent,
      brightness: Brightness.dark,
    ).copyWith(
      // BUG-007: the chosen accent, lightened so it reads on dark. The
      // mockup's indigo keeps its own dark tone.
      primary: accent == defaultAccent
          ? const Color(0xFFAAB0FF)
          : Color.lerp(accent, Colors.white, 0.45),
      onPrimary: const Color(0xFF14151D),
      surface: const Color(0xFF1C1E2A),
      onSurface: const Color(0xFFF1F2F7),
      surfaceContainerLowest: const Color(0xFF12131A),
      outlineVariant: const Color(0xFF34364A),
      error: const Color(0xFFFFB4AB),
    ),
    MoneyMapColors.dark,
  );

  static ThemeData _build(ColorScheme scheme, MoneyMapColors colors) {
    final base = ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: _fontFamily,
    );
    final radius = BorderRadius.circular(18);
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return base.copyWith(
      // Liquid glass on every screen: the pages carry the sky-blue ground
      // (GlassPageTransitionsBuilder), so scaffolds and app bars are clear.
      scaffoldBackgroundColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: GlassPageTransitionsBuilder(
            PredictiveBackPageTransitionsBuilder(),
          ),
          TargetPlatform.iOS: GlassPageTransitionsBuilder(
            CupertinoPageTransitionsBuilder(),
          ),
          TargetPlatform.macOS: GlassPageTransitionsBuilder(
            CupertinoPageTransitionsBuilder(),
          ),
          TargetPlatform.windows: GlassPageTransitionsBuilder(
            ZoomPageTransitionsBuilder(),
          ),
          TargetPlatform.linux: GlassPageTransitionsBuilder(
            ZoomPageTransitionsBuilder(),
          ),
          TargetPlatform.fuchsia: GlassPageTransitionsBuilder(
            ZoomPageTransitionsBuilder(),
          ),
        },
      ),
      extensions: [colors],
      textTheme: base.textTheme
          .apply(bodyColor: scheme.onSurface, displayColor: scheme.onSurface)
          .copyWith(
            // Input text: 15 px semibold, as in the mockup's fields.
            bodyLarge: base.textTheme.bodyLarge?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: scheme.onSurface,
            ),
          ),
      dividerTheme: DividerThemeData(color: colors.divider, thickness: 1),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.error)
              ? colors.fieldErrorFill
              : colors.fieldFill,
        ),
        hintStyle: TextStyle(
          color: colors.mutedText,
          fontWeight: FontWeight.w500,
        ),
        prefixIconColor: colors.mutedText,
        suffixIconColor: colors.mutedText,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        border: border(colors.fieldBorder, 1.5),
        enabledBorder: border(colors.fieldBorder, 1.5),
        disabledBorder: border(colors.fieldBorder, 1.5),
        focusedBorder: border(scheme.primary, 1.5),
        errorBorder: border(colors.danger, 1.5),
        focusedErrorBorder: border(colors.danger, 1.5),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: const StadiumBorder(),
          elevation: 0,
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          textStyle: const TextStyle(
            fontFamily: _fontFamily,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: colors.cardFill,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: colors.cardBorder),
        ),
      ),
    );
  }
}
