import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart'
    show pickReceipt;
import 'package:moneymap_app/features/recurring/domain/recurring_rule.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_providers.dart';

/// The photo of a fixed expense's receipt in its edit screen.
class RecurringReceiptSection extends ConsumerStatefulWidget {
  const RecurringReceiptSection({required this.rule, super.key});

  final RecurringRule rule;

  @override
  ConsumerState<RecurringReceiptSection> createState() =>
      _RecurringReceiptSectionState();
}

class _RecurringReceiptSectionState
    extends ConsumerState<RecurringReceiptSection> {
  bool _busy = false;

  Future<void> _act(Future<void> Function() action, String done) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context)..hideCurrentSnackBar();
    setState(() => _busy = true);
    try {
      await action();
      messenger.showSnackBar(SnackBar(content: Text(done)));
    } on ApiException catch (error) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            error.code == ApiException.invalidReceipt
                ? l10n.receiptErrorInvalid
                : l10n.errorUnknown,
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _attach() async {
    final l10n = AppLocalizations.of(context);
    final photo = await pickReceipt(context, ref);
    if (photo == null || !mounted) return;
    await _act(() async {
      await ref
          .read(recurringActionsProvider.notifier)
          .attachReceipt(widget.rule.id, photo);
      ref.invalidate(recurringReceiptProvider(widget.rule.id));
    }, l10n.receiptAttached);
  }

  Future<void> _remove() => _act(() async {
    await ref
        .read(recurringActionsProvider.notifier)
        .removeReceipt(widget.rule.id);
    ref.invalidate(recurringReceiptProvider(widget.rule.id));
  }, AppLocalizations.of(context).receiptRemoved);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.rule.id;
    return GlassCard(
      key: const Key('recurring_receipt_section'),
      radius: 24,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.receiptTitle,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          if (widget.rule.hasReceipt) ...[
            _RecurringPhoto(id: id),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: [
                TextButton.icon(
                  key: const Key('recurring_receipt_replace'),
                  icon: const Icon(Icons.photo_camera_outlined, size: 18),
                  label: Text(l10n.receiptReplace),
                  onPressed: _busy ? null : _attach,
                ),
                TextButton.icon(
                  key: const Key('recurring_receipt_remove'),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: Text(l10n.receiptRemove),
                  onPressed: _busy ? null : _remove,
                ),
              ],
            ),
          ] else
            OutlinedButton.icon(
              key: const Key('recurring_receipt_attach'),
              icon: const Icon(Icons.receipt_long_outlined),
              label: Text(l10n.receiptAttach),
              onPressed: _busy ? null : _attach,
            ),
        ],
      ),
    );
  }
}

class _RecurringPhoto extends ConsumerWidget {
  const _RecurringPhoto({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ref
        .watch(recurringReceiptProvider(id))
        .when(
          loading: () => const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, _) => TextButton(
            key: const Key('recurring_receipt_retry'),
            onPressed: () => ref.invalidate(recurringReceiptProvider(id)),
            child: Text(l10n.receiptLoadError),
          ),
          data: (bytes) => Semantics(
            label: l10n.receiptSemantics,
            button: true,
            child: InkWell(
              key: const Key('recurring_receipt_photo'),
              borderRadius: BorderRadius.circular(16),
              onTap: () => showDialog<void>(
                context: context,
                builder: (context) => Dialog.fullscreen(
                  backgroundColor: Colors.black,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: InteractiveViewer(
                          maxScale: 5,
                          child: Image.memory(bytes),
                        ),
                      ),
                      SafeArea(
                        child: IconButton(
                          key: const Key('recurring_receipt_close'),
                          tooltip: MaterialLocalizations.of(context)
                              .closeButtonTooltip,
                          color: Colors.white,
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.memory(
                  bytes,
                  height: 180,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => SizedBox(
                    height: 60,
                    child: Center(child: Text(l10n.receiptLoadError)),
                  ),
                ),
              ),
            ),
          ),
        );
  }
}
