import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/movements/domain/movement.dart';
import 'package:moneymap_app/features/movements/presentation/movement_edit.dart';
import 'package:moneymap_app/features/movements/presentation/movements_controller.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_fields.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/movement_row.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart';

/// The mockup "Detalle de movimiento": its category, account, day,
/// description and amount, to fix or delete. The currency never changes:
/// it is the account's (spec 002, RF-6).
class MovementScreen extends ConsumerStatefulWidget {
  const MovementScreen({required this.movementId, super.key});

  final String movementId;

  @override
  ConsumerState<MovementScreen> createState() => _MovementScreenState();
}

class _MovementScreenState extends ConsumerState<MovementScreen> {
  MovementEdit? _edit;
  bool _busy = false;
  String? _errorCode;

  Future<void> _run(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _errorCode = null;
    });
    try {
      await action();
      if (mounted) context.pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _busy = false;
          _errorCode = error.code;
        });
      }
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.movementDeleteTitle),
        content: Text(l10n.movementDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.movementDeleteCancel),
          ),
          TextButton(
            key: const Key('movement_delete_confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.movementDeleteConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await _run(
      () => ref
          .read(movementsControllerProvider.notifier)
          .delete(widget.movementId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final movement = ref
        .watch(movementsControllerProvider)
        .value
        ?.byId(widget.movementId);
    final overview = ref.watch(accountsOverviewProvider).value;
    final categories = ref.watch(categoriesProvider).value;
    final ready = movement != null && overview != null && categories != null;
    if (ready) _edit ??= MovementEdit.of(movement);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: l10n.movementTitle,
                backKey: const Key('movement_back'),
                action: ready
                    ? GlassIconButton(
                        key: const Key('movement_delete'),
                        icon: Icons.delete_outline,
                        tooltip: l10n.movementDelete,
                        color: Theme.of(context).colorScheme.error,
                        onPressed: _busy ? null : _delete,
                      )
                    : null,
              ),
              const SizedBox(height: 18),
              if (!ready &&
                  movement == null &&
                  ref.watch(movementsControllerProvider).hasValue)
                Text(l10n.movementNotFound, textAlign: TextAlign.center)
              else if (!ready)
                const LoadingBlock()
              else ...[
                _Hero(
                  movement: movement,
                  lookup: MovementLookup(overview, categories, null),
                ),
                const SizedBox(height: 18),
                MovementFields(
                  movement: movement,
                  edit: _edit!,
                  overview: overview,
                  categories: categories,
                  onChanged: (edit) => setState(() => _edit = edit),
                ),
                if (movement.takesReceipt) ...[
                  const SizedBox(height: 14),
                  ReceiptSection(movement: movement),
                ],
                if (_errorCode != null) ...[
                  const SizedBox(height: 12),
                  InlineMessage(
                    quickAddErrorText(l10n, _errorCode!),
                    key: const Key('movement_error'),
                  ),
                ],
                const SizedBox(height: 22),
                PrimaryButton(
                  label: l10n.movementSave,
                  buttonKey: const Key('movement_save'),
                  busy: _busy,
                  onPressed: _busy || !_edit!.isValid
                      ? null
                      : () => _run(
                          () => ref
                              .read(movementsControllerProvider.notifier)
                              .saveChanges(
                                movement.id,
                                _edit!.changesFrom(movement),
                              ),
                        ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.movement, required this.lookup});

  final Movement movement;
  final MovementLookup lookup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final category = lookup.category(movement.categoryId);
    final income = movement.kind == MovementKind.income;
    return Column(
      children: [
        Text(
          l10n.categoryOrNull(category?.name) ?? l10n.movementsNoCategory,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        MoneyText(
          movement.amount,
          symbol: lookup.label(movement.amount.currency),
          prefix: income ? '+' : '−',
          dropZeroDecimals: false,
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.w800,
            color: income ? null : Theme.of(context).colorScheme.error,
          ),
        ),
      ],
    );
  }
}
