import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// "Acepto los Términos y la Privacidad", as in the mockup "Tus datos": a
/// 22 px rounded box that fills with the accent, and both links in bold.
class TermsCheckbox extends StatefulWidget {
  const TermsCheckbox({
    required this.value,
    required this.onChanged,
    required this.onOpenTerms,
    required this.onOpenPrivacy,
    super.key,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final VoidCallback onOpenTerms;
  final VoidCallback onOpenPrivacy;

  @override
  State<TermsCheckbox> createState() => _TermsCheckboxState();
}

class _TermsCheckboxState extends State<TermsCheckbox> {
  late final _termsTap = TapGestureRecognizer()
    ..onTap = () => widget.onOpenTerms();
  late final _privacyTap = TapGestureRecognizer()
    ..onTap = () => widget.onOpenPrivacy();

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final colors = context.moneyMapColors;
    final onChanged = widget.onChanged;
    final link = TextStyle(color: scheme.primary, fontWeight: FontWeight.w800);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          identifier: 'register_terms_checkbox',
          checked: widget.value,
          enabled: onChanged != null,
          label:
              '${l10n.registerTermsPrefix}${l10n.registerTermsLink}'
              '${l10n.registerTermsMiddle}${l10n.registerPrivacyLink}',
          excludeSemantics: true,
          child: InkResponse(
            key: const Key('register_terms_checkbox'),
            onTap: onChanged == null ? null : () => onChanged(!widget.value),
            radius: 22,
            child: Padding(
              // A 44 px touch target around the 22 px box.
              padding: const EdgeInsets.all(11),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: widget.value ? scheme.primary : null,
                  borderRadius: BorderRadius.circular(7),
                  border: widget.value
                      ? null
                      : Border.all(color: colors.mutedText, width: 1.5),
                ),
                child: widget.value
                    ? Icon(Icons.check, size: 15, color: scheme.onPrimary)
                    : null,
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 13, color: colors.mutedText),
                children: [
                  TextSpan(text: l10n.registerTermsPrefix),
                  TextSpan(
                    text: l10n.registerTermsLink,
                    style: link,
                    recognizer: _termsTap,
                  ),
                  TextSpan(text: l10n.registerTermsMiddle),
                  TextSpan(
                    text: l10n.registerPrivacyLink,
                    style: link,
                    recognizer: _privacyTap,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
