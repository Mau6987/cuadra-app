import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_validation.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// The card as it will look, or as it was saved: bank, masked number and
/// balance. Decorative: the screen that shows it also says it in words, so
/// screen readers skip it.
class CardPreview extends StatelessWidget {
  const CardPreview({required this.state, super.key});

  final OnboardingState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final bank = state.customCard
        ? OnboardingValidation.cleanName(state.customCardName)
        : state.institution?.shortName ?? '';
    final name = bank.isEmpty ? l10n.onboardingCardDefaultBank : bank;
    final last4 = state.last4.padRight(4, '•');
    final balance = state.money(
      state.amount(state.cardBalanceText) ?? Decimal.zero,
    );
    const white = TextStyle(color: Colors.white);

    return ExcludeSemantics(
      child: Container(
        constraints: const BoxConstraints(minHeight: 150),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
        decoration: BoxDecoration(
          color: scheme.primary,
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Color(0x40151936),
              blurRadius: 24,
              spreadRadius: -12,
              offset: Offset(0, 14),
            ),
          ],
        ),
        child: DefaultTextStyle.merge(
          style: white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      bankInitials(name),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 26),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  '•••• •••• •••• $last4',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.8,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Opacity(
                      opacity: 0.9,
                      child: Row(
                        children: [
                          Text(
                            '${l10n.onboardingCardPreviewBalance} ',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Flexible(
                            child: MoneyText(
                              balance,
                              symbol: state.symbol,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Opacity(
                    opacity: 0.9,
                    child: Text(
                      state.currencyCode ?? '',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
