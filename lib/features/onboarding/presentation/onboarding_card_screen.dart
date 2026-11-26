import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/amount_field.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/surface_card.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/card_preview.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_scaffold.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// "Tu tarjeta" and "Tarjeta personalizada" (mockups Onb-Tarjeta and
/// Onb-Tarjeta-Manual; spec 007, RF-4): the card chosen on "¿Dónde está tu
/// dinero?" with a preview, its last 4 digits and its balance. A custom one
/// also asks for its bank or wallet. "Guardar tarjeta" leaves it ready and
/// goes back; "Solo efectivo por ahora" saves only the cash.
class OnboardingCardScreen extends ConsumerWidget {
  const OnboardingCardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    void back() =>
        context.go(AppRoutes.onboardingStep(OnboardingStep.accounts));

    // The card is shown on "¿Dónde está tu dinero?", where the cash can
    // still be written; its "Continuar" saves the cash first, then the card.
    void saveCard() {
      controller.confirmCard();
      back();
    }

    Future<void> saveCashOnly() async {
      controller.clearCard();
      final saved = await controller.saveAccounts(
        cashName: l10n.onboardingCash,
        cardName: l10n.onboardingCardName,
      );
      if (saved && context.mounted) {
        context.go(AppRoutes.onboardingStep(OnboardingStep.period));
      }
    }

    return OnboardingScaffold(
      step: OnboardingStep.card,
      title: state.customCard
          ? l10n.onboardingCustomCardTitle
          : l10n.onboardingCardTitle,
      onBack: state.saving ? null : back,
      error: state.errorCode == null
          ? null
          : onboardingErrorText(l10n, state.errorCode!),
      actions: [
        PrimaryButton(
          buttonKey: const Key('onboarding_card_save'),
          label: l10n.onboardingCardSave,
          busy: state.saving,
          height: 56,
          onPressed: state.hasCard && state.canSaveAccounts ? saveCard : null,
        ),
        TextButton(
          key: const Key('onboarding_card_cash_only'),
          onPressed: state.saving || state.cardSaved ? null : saveCashOnly,
          child: Text(l10n.onboardingCashOnly),
        ),
      ],
      children: [
        CardPreview(state: state),
        const SizedBox(height: 14),
        SurfaceCard(
          radius: 24,
          padding: const EdgeInsets.all(14),
          child: _CardFields(
            state: state,
            controller: controller,
            onChooseFromCatalog: () {
              controller.toggleCustomCard();
              back();
            },
          ),
        ),
      ],
    );
  }
}

/// The bank (from the catalog, or written for a custom card), the last 4
/// digits and the balance.
class _CardFields extends StatelessWidget {
  const _CardFields({
    required this.state,
    required this.controller,
    required this.onChooseFromCatalog,
  });

  final OnboardingState state;
  final OnboardingController controller;
  final VoidCallback onChooseFromCatalog;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final enabled = !state.saving && !state.cardSaved;
    final institution = state.institution;
    // Without a catalog (a country with no banks) there is nothing to pick.
    final canPick = state.institutions.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Wraps the button under the label when the text is large.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            Text(
              l10n.onboardingCardEntity,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: colors.mutedText,
              ),
            ),
            if (!state.customCard || canPick)
              TextButton(
                key: const Key('onboarding_card_mode'),
                onPressed: !enabled
                    ? null
                    : state.customCard
                    ? onChooseFromCatalog
                    : controller.toggleCustomCard,
                style: TextButton.styleFrom(
                  foregroundColor: scheme.primary,
                  textStyle: const TextStyle(
                    fontFamily: 'Manrope',
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                child: Text(
                  state.customCard
                      ? l10n.onboardingCardFromCatalog
                      : l10n.onboardingCardWriteManual,
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        if (state.customCard)
          TextFormField(
            key: const Key('onboarding_card_name'),
            initialValue: state.customCardName,
            enabled: enabled,
            autofocus: state.customCardName.isEmpty,
            textCapitalization: TextCapitalization.words,
            maxLength: OnboardingValidation.bankNameMaxLength,
            buildCounter: (
              _, {
              required currentLength,
              required isFocused,
              maxLength,
            }) => null,
            onChanged: controller.setCustomCardName,
            decoration: InputDecoration(
              hintText: l10n.onboardingCardBankName,
              errorMaxLines: 3,
              // Not before typing: "Guardar tarjeta" already waits for it.
              errorText: state.customCardName.isEmpty
                  ? null
                  : nameErrorText(
                      l10n,
                      state.cardNameError,
                      required: l10n.onboardingCardNameRequired,
                    ),
            ),
          )
        else if (institution != null)
          Container(
            constraints: const BoxConstraints(minHeight: 50),
            padding: const EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              color: colors.fieldFill,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                OnboardingTile(
                  color: scheme.primary,
                  text: bankInitials(institution.shortName),
                  size: 28,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    institution.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton(
                  key: const Key('onboarding_card_change'),
                  onPressed: enabled ? onChooseFromCatalog : null,
                  child: Text(l10n.onboardingCardChange),
                ),
              ],
            ),
          ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: LabeledField(
                label: l10n.onboardingCardLast4,
                child: TextFormField(
                  key: const Key('onboarding_card_last4'),
                  initialValue: state.last4,
                  enabled: enabled,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                  ],
                  onChanged: controller.setLast4,
                  decoration: InputDecoration(
                    hintText: '0000',
                    errorText: state.last4Error
                        ? state.last4.isEmpty
                              ? l10n.onboardingCardLast4Required
                              : l10n.onboardingCardLast4Invalid
                        : null,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: LabeledField(
                label: l10n.onboardingCardBalance,
                child: AmountField(
                  fieldKey: const Key('onboarding_card_balance'),
                  value: state.cardBalanceText,
                  symbol: state.symbol,
                  decimals: state.decimals,
                  // A saved card still corrects its balance (BUG-036).
                  enabled: !state.saving,
                  fontSize: 15,
                  label: l10n.onboardingCardBalance,
                  errorText: amountErrorText(l10n, state.cardBalanceError),
                  onChanged: controller.setCardBalance,
                ),
              ),
            ),
          ],
        ),
        // BUG-023: says why "Agregar tarjeta" waits, instead of adding it
        // with Bs 0.
        if (state.cardBalanceMissing)
          Padding(
            key: const Key('onboarding_card_balance_hint'),
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l10n.onboardingCardBalanceRequired,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}
