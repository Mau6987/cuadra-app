import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:image_picker/image_picker.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';

/// The photo of a movement's receipt, asked when it is shown.
final FutureProviderFamily<Uint8List, String> movementReceiptProvider =
    FutureProvider.autoDispose.family<Uint8List, String>(
      (ref, id) => ref.read(movementsRepositoryProvider).receipt(id),
    );

/// Takes or picks the photo; null when the user cancels. Small enough to
/// stay under the 5 MB of the API and to upload fast on mobile data.
final receiptPickerProvider =
    Provider<Future<Uint8List?> Function(ImageSource)>(
      (ref) => (source) async {
        final file = await ImagePicker().pickImage(
          source: source,
          maxWidth: 1600,
          maxHeight: 1600,
          imageQuality: 80,
        );
        return file == null ? null : await file.readAsBytes();
      },
    );

/// Asks camera or gallery and takes or picks the photo; null when the
/// user cancels. Used by the detail and by Quick Add.
Future<Uint8List?> pickReceipt(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context);
  final source = await showModalBottomSheet<ImageSource>(
    context: context,
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            key: const Key('receipt_camera'),
            leading: const Icon(Icons.photo_camera_outlined),
            title: Text(l10n.receiptCamera),
            onTap: () => Navigator.of(context).pop(ImageSource.camera),
          ),
          ListTile(
            key: const Key('receipt_gallery'),
            leading: const Icon(Icons.photo_library_outlined),
            title: Text(l10n.receiptGallery),
            onTap: () => Navigator.of(context).pop(ImageSource.gallery),
          ),
        ],
      ),
    ),
  );
  if (source == null) return null;
  return await ref.read(receiptPickerProvider)(source);
}

/// Backend spec 014: the photo of an expense's receipt in its detail, to
/// attach, see in full, replace or remove.
class ReceiptSection extends ConsumerStatefulWidget {
  const ReceiptSection({required this.movement, super.key});

  final Movement movement;

  @override
  ConsumerState<ReceiptSection> createState() => _ReceiptSectionState();
}

class _ReceiptSectionState extends ConsumerState<ReceiptSection> {
  bool _busy = false;

  Future<void> _act(Future<void> Function() action, String done) async {
    final l10n = AppLocalizations.of(context);
    // The last notice gives way: they do not queue up.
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
          .read(movementsRepositoryProvider)
          .attachReceipt(widget.movement.id, photo);
      ref.invalidate(movementReceiptProvider(widget.movement.id));
      ref
          .read(movementsControllerProvider.notifier)
          .markReceipt(widget.movement.id, hasReceipt: true);
    }, l10n.receiptAttached);
  }

  Future<void> _remove() => _act(() async {
    await ref
        .read(movementsRepositoryProvider)
        .removeReceipt(widget.movement.id);
    ref
        .read(movementsControllerProvider.notifier)
        .markReceipt(widget.movement.id, hasReceipt: false);
  }, AppLocalizations.of(context).receiptRemoved);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final id = widget.movement.id;
    return GlassCard(
      key: const Key('receipt_section'),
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
          if (widget.movement.hasReceipt) ...[
            _Photo(id: id),
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: [
                TextButton.icon(
                  key: const Key('receipt_replace'),
                  icon: const Icon(Icons.photo_camera_outlined, size: 18),
                  label: Text(l10n.receiptReplace),
                  onPressed: _busy ? null : _attach,
                ),
                TextButton.icon(
                  key: const Key('receipt_remove'),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: Text(l10n.receiptRemove),
                  onPressed: _busy ? null : _remove,
                ),
              ],
            ),
          ] else
            OutlinedButton.icon(
              key: const Key('receipt_attach'),
              icon: const Icon(Icons.receipt_long_outlined),
              label: Text(l10n.receiptAttach),
              onPressed: _busy ? null : _attach,
            ),
        ],
      ),
    );
  }
}

/// The thumbnail; a tap shows it in full, with zoom.
class _Photo extends ConsumerWidget {
  const _Photo({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return ref
        .watch(movementReceiptProvider(id))
        .when(
          loading: () => const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (_, _) => TextButton(
            key: const Key('receipt_retry'),
            onPressed: () => ref.invalidate(movementReceiptProvider(id)),
            child: Text(l10n.receiptLoadError),
          ),
          data: (bytes) => Semantics(
            label: l10n.receiptSemantics,
            button: true,
            child: InkWell(
              key: const Key('receipt_photo'),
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
                          key: const Key('receipt_close'),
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
                  // A file that is not an image does not break the screen.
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
