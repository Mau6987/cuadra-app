import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart';

/// Backend spec 014: the optional photo of an expense's receipt, in its own
/// row under the description. With a photo, its thumbnail and an ✕.
class ReceiptField extends ConsumerWidget {
  const ReceiptField({required this.photo, required this.onChanged, super.key});

  final Uint8List? photo;
  final ValueChanged<Uint8List?> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final photo = this.photo;
    return Material(
      color: colors.fieldFill,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        key: const Key('quick_add_receipt'),
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          final picked = await pickReceipt(context, ref);
          if (picked != null) onChanged(picked);
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 6, 8),
          child: Row(
            children: [
              if (photo == null)
                Icon(Icons.receipt_long_outlined, color: colors.mutedText)
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.memory(
                    photo,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        const Icon(Icons.check_circle, size: 32),
                  ),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  photo == null
                      ? l10n.receiptAttachOptional
                      : l10n.receiptAttachedLabel,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              if (photo == null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Text(
                    l10n.receiptOptional,
                    style: TextStyle(fontSize: 12, color: colors.mutedText),
                  ),
                )
              else
                IconButton(
                  key: const Key('quick_add_receipt_remove'),
                  tooltip: l10n.receiptRemove,
                  icon: const Icon(Icons.close),
                  onPressed: () => onChanged(null),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "¿Guardar sin comprobante?": true to save without it, false to attach
/// one, null when closed. "No volver a mostrar" turns it off for good.
Future<bool?> askSaveWithoutReceipt(
  BuildContext context,
  Future<void> Function() turnOff,
) {
  var dontShow = false;
  return showDialog<bool>(
    context: context,
    builder: (context) {
      final l10n = AppLocalizations.of(context);
      return StatefulBuilder(
        builder: (context, setState) {
          Future<void> close({required bool save}) async {
            if (dontShow) await turnOff();
            if (context.mounted) Navigator.of(context).pop(save);
          }

          return AlertDialog(
            key: const Key('receipt_reminder'),
            icon: const Icon(Icons.receipt_long_outlined),
            title: Text(l10n.receiptReminderTitle),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.receiptReminderBody),
                  const SizedBox(height: 8),
                  CheckboxListTile(
                    key: const Key('receipt_reminder_dont_show'),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: dontShow,
                    title: Text(l10n.receiptReminderDontShow),
                    onChanged: (value) =>
                        setState(() => dontShow = value ?? false),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                key: const Key('receipt_reminder_skip'),
                onPressed: () => close(save: true),
                child: Text(l10n.receiptReminderSkip),
              ),
              FilledButton(
                key: const Key('receipt_reminder_attach'),
                onPressed: () => close(save: false),
                child: Text(l10n.receiptReminderAttach),
              ),
            ],
          );
        },
      );
    },
  );
}
