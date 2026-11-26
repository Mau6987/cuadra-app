import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "¿En qué país vives?" (mockup 05a): the country suggests the main
/// currency and the banks of step 2. Nothing is saved here.
class OnboardingCountryScreen extends ConsumerStatefulWidget {
  const OnboardingCountryScreen({super.key});

  @override
  ConsumerState<OnboardingCountryScreen> createState() =>
      _OnboardingCountryScreenState();
}

class _OnboardingCountryScreenState
    extends ConsumerState<OnboardingCountryScreen> {
  final _search = TextEditingController();

  String get _query => _search.text;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    final query = _query.trim().toLowerCase();
    final countries = [
      for (final country in state.countries)
        if (query.isEmpty || country.name.toLowerCase().contains(query))
          country,
    ];
    final currency = state.currency;

    return OnboardingScaffold(
      step: OnboardingStep.country,
      title: l10n.onboardingCountryTitle,
      subtitle: l10n.onboardingCountrySubtitle,
      actions: [
        if (currency != null)
          SurfaceCard(
            radius: 22,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                OnboardingTile(color: colors.success, text: currency.symbol),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.onboardingSuggestedCurrency,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: colors.mutedText,
                        ),
                      ),
                      Text(
                        '${currency.name} · ${currency.code}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    l10n.onboardingBanksCount(state.institutions.length),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: scheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        PrimaryButton(
          buttonKey: const Key('onboarding_country_continue'),
          label: l10n.onboardingContinue,
          height: 56,
          onPressed: state.countryCode == null
              ? null
              : () => context.go(
                  AppRoutes.onboardingStep(OnboardingStep.currency),
                ),
        ),
      ],
      children: [
        TextField(
          key: const Key('onboarding_country_search'),
          controller: _search,
          textInputAction: TextInputAction.search,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: l10n.onboardingCountrySearch,
            prefixIcon: const Icon(Icons.search, size: 20),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: l10n.onboardingClearSearch,
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => setState(_search.clear),
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SurfaceCard(
          radius: 26,
          padding: const EdgeInsets.all(6),
          child: countries.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    l10n.onboardingCountryEmpty,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: colors.mutedText),
                  ),
                )
              : RadioGroup<String>(
                  groupValue: state.countryCode,
                  onChanged: (code) {
                    if (code != null) unawaited(controller.selectCountry(code));
                  },
                  child: Column(
                    children: [
                      for (final country in countries)
                        _CountryRow(
                          code: country.code,
                          name: country.name,
                          currency: country.currency ?? '',
                          selected: country.code == state.countryCode,
                          onTap: () =>
                              unawaited(controller.selectCountry(country.code)),
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _CountryRow extends StatelessWidget {
  const _CountryRow({
    required this.code,
    required this.name,
    required this.currency,
    required this.selected,
    required this.onTap,
  });

  final String code;
  final String name;
  final String currency;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    return Material(
      color: selected
          ? scheme.primary.withValues(alpha: 0.1)
          : Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        key: Key('onboarding_country_$code'),
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 54),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                OnboardingTile(color: scheme.primary, text: code, size: 38),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  currency,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.mutedText,
                  ),
                ),
                Radio<String>(value: code),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
