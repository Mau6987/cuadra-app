import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/preferences/domain/user_preferences.dart';
import 'package:moneymap_app/features/preferences/presentation/locale_provider.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// The accent colors offered, the mockup's indigo first.
const accentChoices = [
  '#3E4BD2',
  '#7C3AED',
  '#2E8A62',
  '#0E7C86',
  '#D25A42',
  '#E2A93C',
];

/// "Personalización": language, theme, accent color, private mode and the
/// first day of the week. The API preferences apply at once and go back
/// if the save fails; the language is only kept in the phone (spec 001,
/// RF-13 to RF-19).
class PersonalizationScreen extends ConsumerWidget {
  const PersonalizationScreen({super.key});

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    UserPreferences next,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).settingsSaveFailed;
    final saved = await ref.read(preferencesProvider.notifier).change(next);
    if (!saved) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final prefs = ref.watch(preferencesProvider);
    final selected = (prefs.accentColor ?? accentChoices.first).toUpperCase();
    final language = ref.watch(localeProvider);
    final languages = languageChoices(ref.watch(enabledLanguagesProvider));
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.settingsPersonalization,
              backKey: const Key('personalization_back'),
            ),
            const SizedBox(height: 16),
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LabeledField(
                    label: l10n.settingsTheme,
                    child: SegmentedChoice<AppThemePreference>(
                      label: l10n.settingsTheme,
                      options: [
                        SegmentOption(
                          AppThemePreference.system,
                          l10n.settingsThemeSystem,
                        ),
                        SegmentOption(
                          AppThemePreference.light,
                          l10n.settingsThemeLight,
                        ),
                        SegmentOption(
                          AppThemePreference.dark,
                          l10n.settingsThemeDark,
                        ),
                      ],
                      selected: prefs.theme,
                      onChanged: (theme) =>
                          _change(context, ref, prefs.copyWith(theme: theme)),
                    ),
                  ),
                  const SizedBox(height: 18),
                  LabeledField(
                    label: l10n.settingsLanguage,
                    // Ten languages do not fit in segments: a list.
                    child: DropdownButtonFormField<String>(
                      key: const Key('settings_language'),
                      initialValue: language,
                      isExpanded: true,
                      items: [
                        for (final code in languages)
                          DropdownMenuItem(
                            key: Key('settings_language_$code'),
                            value: code,
                            child: Text(_languageName(l10n, code)),
                          ),
                      ],
                      onChanged: (code) => code == null
                          ? null
                          : unawaited(
                              ref.read(localeProvider.notifier).choose(code),
                            ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    languages.length > 1
                        ? l10n.settingsLanguageHint
                        : l10n.settingsLanguageOnly,
                    style: TextStyle(color: colors.mutedText),
                  ),
                  const SizedBox(height: 18),
                  LabeledField(
                    label: l10n.settingsAccent,
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (final hex in accentChoices)
                          _Swatch(
                            hex: hex,
                            selected: hex == selected,
                            onTap: () => _change(
                              context,
                              ref,
                              prefs.copyWith(accentColor: hex),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    key: const Key('personalization_private'),
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      l10n.settingsPrivateMode,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(l10n.settingsPrivateModeHint),
                    value: prefs.privateMode,
                    onChanged: (on) {
                      // A new private mode starts hidden again.
                      ref.read(amountsRevealedProvider.notifier).hide();
                      unawaited(
                        _change(context, ref, prefs.copyWith(privateMode: on)),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  // The label only reached the screen reader before; now
                  // it is also visible, with a hint of what it is for.
                  LabeledField(
                    label: l10n.settingsWeekStart,
                    child: SegmentedChoice<int>(
                      label: l10n.settingsWeekStart,
                      options: [
                        SegmentOption(1, l10n.settingsWeekMonday),
                        SegmentOption(0, l10n.settingsWeekSunday),
                      ],
                      selected: prefs.weekStart == 0 ? 0 : 1,
                      onChanged: (day) =>
                          _change(context, ref, prefs.copyWith(weekStart: day)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.settingsWeekStartHint,
                    style: TextStyle(color: colors.mutedText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.hex,
    required this.selected,
    required this.onTap,
  });

  final String hex;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = Color(0xFF000000 | int.parse(hex.substring(1), radix: 16));
    return Semantics(
      button: true,
      selected: selected,
      label: hex,
      child: InkWell(
        key: Key('personalization_accent_$hex'),
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              // BUG-007: a neutral ring, not the avatar's reddish ink.
              color: selected
                  ? Theme.of(context).colorScheme.onSurface
                  : Colors.transparent,
              width: 3,
            ),
          ),
          child: selected
              ? const Icon(Icons.check, color: Colors.white, size: 20)
              : null,
        ),
      ),
    );
  }
}

/// Each language in its own name, so it is found from any of them.
String _languageName(AppLocalizations l10n, String code) => switch (code) {
  'system' => l10n.settingsLanguageSystem,
  'en' => l10n.settingsLanguageEnglish,
  'pt' => l10n.settingsLanguagePortuguese,
  'fr' => l10n.settingsLanguageFrench,
  'it' => l10n.settingsLanguageItalian,
  'de' => l10n.settingsLanguageGerman,
  'nl' => l10n.settingsLanguageDutch,
  'pl' => l10n.settingsLanguagePolish,
  'sv' => l10n.settingsLanguageSwedish,
  'ro' => l10n.settingsLanguageRomanian,
  _ => l10n.settingsLanguageSpanish,
};
