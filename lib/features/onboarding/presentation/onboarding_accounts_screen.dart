import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/card_preview.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "¿Dónde está tu dinero?" (mockup 05b; spec 007, RF-3 and RF-4): the cash
/// and which card, if any. The card's details go on the next screen ("Tu
/// tarjeta" or "Tarjeta personalizada"). The free plan offers a single card.
class OnboardingAccountsScreen extends ConsumerStatefulWidget {
  const OnboardingAccountsScreen({super.key});

  @override
  ConsumerState<OnboardingAccountsScreen> createState() =>
      _OnboardingAccountsScreenState();
}

class _OnboardingAccountsScreenState
    extends ConsumerState<OnboardingAccountsScreen> {
  /// The catalog's first ones (the API sorts it by use): two rows with
  /// "Otros" and "Personalizado".
  static const _featured = 4;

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
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    final locked = state.saving;

    return OnboardingScaffold(
      step: OnboardingStep.accounts,
      title: l10n.onboardingAccountsTitle,
      subtitle: l10n.onboardingAccountsSubtitle,
      onBack: () =>
          context.go(AppRoutes.onboardingStep(OnboardingStep.currency)),
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text(
                l10n.onboardingTotalAvailable,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.mutedText,
                ),
              ),
            ),
            // A long amount shrinks instead of overflowing.
            Flexible(
              // Tight: the amount sits on the right even when it is short.
              fit: FlexFit.tight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: MoneyText(
                  key: const Key('onboarding_total'),
                  state.total,
                  symbol: state.symbol,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
        PrimaryButton(
          buttonKey: const Key('onboarding_accounts_continue'),
          label: l10n.onboardingContinue,
          busy: state.saving,
          height: 56,
          onPressed: !state.canContinueFromCash
              ? null
              : state.hasCard && !state.cardReady && !state.cardSaved
              ? () => context.go(AppRoutes.onboardingStep(OnboardingStep.card))
              // The cash first, with what is written now; then the card.
              // Already created, a new amount corrects them (BUG-036).
              : () async {
                  final saved = await controller.saveAccounts(
                    cashName: l10n.onboardingCash,
                    cardName: l10n.onboardingCardName,
                  );
                  if (saved && context.mounted) {
                    context.go(AppRoutes.onboardingStep(OnboardingStep.period));
                  }
                },
        ),
      ],
      children: [
        SurfaceCard(
          radius: 24,
          padding: const EdgeInsets.fromLTRB(14, 10, 12, 10),
          child: Row(
            children: [
              OnboardingTile(
                color: colors.success,
                icon: Icons.payments_outlined,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.onboardingCash,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      state.currencyCode ?? '',
                      style: TextStyle(fontSize: 11, color: colors.mutedText),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 150,
                child: AmountField(
                  fieldKey: const Key('onboarding_cash'),
                  value: state.cashText,
                  symbol: state.symbol,
                  decimals: state.decimals,
                  // Editable until the onboarding ends, even once created:
                  // "Continuar" corrects it (BUG-036). Resumed after closing
                  // the app the account's id is unknown, so it stays as is.
                  enabled:
                      !locked &&
                      (!state.cashSaved || state.cashAccountId != null),
                  label: l10n.onboardingCashLabel(state.currencyCode ?? ''),
                  onChanged: controller.setCash,
                ),
              ),
            ],
          ),
        ),
        // Under the row, where there is room to read it.
        if (amountErrorText(l10n, state.cashError) case final error?)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 0),
            child: InlineMessage(error),
          ),
        const SizedBox(height: 12),
        SurfaceCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Wraps under the title when the text is large.
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  Text(
                    l10n.onboardingCards,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  _Chip(l10n.onboardingCardsFreeChip),
                ],
              ),
              const SizedBox(height: 10),
              if (state.cardSaved || state.cardReady)
                _SavedCard(
                  state: state,
                  // Not sent yet, every field; already saved, its balance.
                  onChange:
                      locked || (state.cardSaved && state.cardAccountId == null)
                      ? null
                      : () {
                          controller.editCard();
                          context.go(
                            AppRoutes.onboardingStep(OnboardingStep.card),
                          );
                        },
                )
              else ...[
                TextField(
                  key: const Key('onboarding_bank_search'),
                  enabled: !state.cardSaved,
                  controller: _search,
                  textInputAction: TextInputAction.search,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.onboardingBankSearch,
                    prefixIcon: const Icon(Icons.search, size: 18),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: l10n.onboardingClearSearch,
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => setState(_search.clear),
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                _BankGrid(
                  institutions: _visible(state),
                  selected: state.institutionCode,
                  custom: state.customCard,
                  customLabel: l10n.onboardingBankCustom,
                  othersLabel: l10n.onboardingBankOthers,
                  enabled: !locked,
                  onSelect: controller.selectInstitution,
                  // While searching every match is shown: nothing else to open.
                  onOthers:
                      _query.trim().isEmpty &&
                          state.institutions.length > _featured
                      ? () => _openAllBanks(state)
                      : null,
                  onCustom: () {
                    controller.selectCustomCard();
                    context.go(AppRoutes.onboardingStep(OnboardingStep.card));
                  },
                ),
              ],
              const SizedBox(height: 10),
              Text(
                l10n.onboardingCardsFreeNote,
                style: TextStyle(fontSize: 11, color: colors.mutedText),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// The featured banks, with the chosen one in the last place if it came
  /// from "Otros"; while searching, every match.
  List<Institution> _visible(OnboardingState state) {
    final all = state.institutions;
    final query = _query.trim().toLowerCase();
    if (query.isNotEmpty) {
      return [
        for (final item in all)
          if (item.shortName.toLowerCase().contains(query) ||
              item.name.toLowerCase().contains(query))
            item,
      ];
    }
    final featured = all.take(_featured).toList();
    final chosen = state.institution;
    if (chosen != null && !featured.contains(chosen)) {
      featured[featured.length - 1] = chosen;
    }
    return featured;
  }

  Future<void> _openAllBanks(OnboardingState state) async {
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => _AllBanksSheet(
        institutions: state.institutions,
        selected: state.institutionCode,
      ),
    );
    if (code != null) {
      ref.read(onboardingControllerProvider.notifier).chooseInstitution(code);
    }
  }
}

/// The card filled on "Tu tarjeta" or "Tarjeta personalizada": shown here
/// before going on, so the user sees what will be created.
class _SavedCard extends StatelessWidget {
  const _SavedCard({required this.state, this.onChange});

  final OnboardingState state;

  /// "Cambiar"; null hides it (the card is already saved).
  final VoidCallback? onChange;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final bank = state.customCard
        ? OnboardingValidation.cleanName(state.customCardName)
        : state.institution?.shortName ?? '';
    return Semantics(
      container: true,
      label: l10n.onboardingCardSavedSemantics(bank, state.last4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardPreview(state: state),
          const SizedBox(height: 10),
          ExcludeSemantics(
            child: Row(
              children: [
                Icon(Icons.check_circle, size: 18, color: colors.success),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.onboardingCardSaved,
                    key: const Key('onboarding_card_saved'),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: colors.success,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (onChange case final onChange?)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                key: const Key('onboarding_card_edit'),
                onPressed: onChange,
                child: Text(l10n.onboardingCardChange),
              ),
            ),
        ],
      ),
    );
  }
}

/// "Otros": every bank and wallet of the country, to pick one.
class _AllBanksSheet extends StatelessWidget {
  const _AllBanksSheet({required this.institutions, required this.selected});

  final List<Institution> institutions;
  final String? selected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Semantics(
                header: true,
                child: Text(
                  l10n.onboardingBankAllTitle,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                children: [
                  for (final institution in institutions)
                    ListTile(
                      key: Key('onboarding_bank_all_${institution.code}'),
                      leading: OnboardingTile(
                        color: scheme.primary,
                        text: bankInitials(institution.shortName),
                        size: 34,
                      ),
                      title: Text(
                        institution.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      selected: institution.code == selected,
                      trailing: institution.code == selected
                          ? Icon(Icons.check_circle, color: scheme.primary)
                          : null,
                      onTap: () => Navigator.of(context).pop(institution.code),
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

class _Chip extends StatelessWidget {
  const _Chip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: scheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: scheme.primary,
        ),
      ),
    );
  }
}

class _BankGrid extends StatelessWidget {
  const _BankGrid({
    required this.institutions,
    required this.selected,
    required this.custom,
    required this.customLabel,
    required this.othersLabel,
    required this.enabled,
    required this.onSelect,
    required this.onOthers,
    required this.onCustom,
  });

  final List<Institution> institutions;
  final String? selected;
  final bool custom;
  final String customLabel;
  final String othersLabel;
  final bool enabled;
  final ValueChanged<String?> onSelect;

  /// "Otros"; null hides it.
  final VoidCallback? onOthers;
  final VoidCallback onCustom;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final tints = [
      scheme.primary,
      colors.success,
      colors.danger,
      colors.warning,
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 280 ? 2 : 3;
        final width = (constraints.maxWidth - 8 * (columns - 1)) / columns;
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final (i, institution) in institutions.indexed)
              SizedBox(
                width: width,
                child: _BankTile(
                  key: Key('onboarding_bank_${institution.code}'),
                  label: institution.shortName,
                  semanticsLabel: institution.name,
                  tile: OnboardingTile(
                    color: tints[i % tints.length],
                    text: bankInitials(institution.shortName),
                    size: 34,
                  ),
                  selected: institution.code == selected,
                  onTap: enabled ? () => onSelect(institution.code) : null,
                ),
              ),
            if (onOthers case final onOthers?)
              SizedBox(
                width: width,
                child: _BankTile(
                  key: const Key('onboarding_bank_others'),
                  label: othersLabel,
                  semanticsLabel: othersLabel,
                  tile: OnboardingTile(
                    color: colors.mutedText,
                    icon: Icons.more_horiz,
                    size: 34,
                  ),
                  selected: false,
                  onTap: enabled ? onOthers : null,
                ),
              ),
            SizedBox(
              width: width,
              child: _BankTile(
                key: const Key('onboarding_bank_custom'),
                label: customLabel,
                semanticsLabel: customLabel,
                dashed: true,
                tile: OnboardingTile(
                  color: scheme.primary,
                  icon: Icons.add,
                  size: 34,
                ),
                selected: custom,
                onTap: enabled ? onCustom : null,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _BankTile extends StatelessWidget {
  const _BankTile({
    required this.label,
    required this.semanticsLabel,
    required this.tile,
    required this.selected,
    required this.onTap,
    this.dashed = false,
    super.key,
  });

  final String label;
  final String semanticsLabel;
  final Widget tile;
  final bool selected;
  final bool dashed;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    return Semantics(
      button: true,
      selected: selected,
      label: semanticsLabel,
      excludeSemantics: true,
      child: SelectableSurface(
        selected: selected,
        radius: 18,
        color: dashed ? Colors.transparent : colors.fieldFill,
        selectedColor: scheme.primary.withValues(alpha: 0.08),
        borderColor: dashed
            ? scheme.primary.withValues(alpha: 0.45)
            : colors.divider.withValues(alpha: 0.3),
        borderWidth: dashed ? 1.5 : 1,
        selectedBorderColor: scheme.primary,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 84),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      tile,
                      const SizedBox(height: 6),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: dashed ? scheme.primary : null,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (selected)
                Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: scheme.primary,
                    child: Icon(Icons.check, size: 12, color: scheme.onPrimary),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
