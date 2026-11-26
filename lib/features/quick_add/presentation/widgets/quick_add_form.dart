import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/storage/receipt_reminder_storage.dart';
import 'package:moneymap_app/core/text/name_rules.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/movements/presentation/widgets/receipt_section.dart';
import 'package:moneymap_app/features/quick_add/domain/category_order.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';
import 'package:moneymap_app/features/quick_add/presentation/category_uses_provider.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_controller.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/amount_keypad.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/category_strip.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/entry_details.dart';
import 'package:moneymap_app/features/quick_add/presentation/widgets/receipt_field.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';

/// The form of Quick Add once the accounts and categories are loaded.
class QuickAddForm extends ConsumerWidget {
  const QuickAddForm({
    required this.overview,
    required this.categories,
    required this.draft,
    super.key,
  });

  final AccountsOverview overview;
  final List<TransactionCategory> categories;
  final VoiceDraft? draft;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final state = ref.watch(quickAddControllerProvider(draft));
    final controller = ref.read(quickAddControllerProvider(draft).notifier);
    final account = state.accountIn(overview)!;
    final kindColor = state.kind == EntryKind.expense
        ? colors.danger
        : colors.success;
    final type = state.kind == EntryKind.expense
        ? CategoryType.expense
        : CategoryType.income;
    final noAmount = !state.entry.isPositive;
    final noCategory = state.categoryId == null;
    final missing = noAmount && noCategory
        ? l10n.quickAddNeedBoth
        : noAmount
        ? l10n.quickAddNeedAmount
        : noCategory
        ? l10n.quickAddNeedCategory
        : null;

    Future<void> save() async {
      final messenger = ScaffoldMessenger.of(context);
      final router = GoRouter.of(context);
      final kind = state.kind;
      // Backend spec 014: an expense with no photo asks first, until the
      // person says "No volver a mostrar".
      if (kind == EntryKind.expense && state.receipt == null) {
        final reminder = ref.read(receiptReminderStorageProvider);
        if (await reminder.isOn()) {
          if (!context.mounted) return;
          final withoutIt = await askSaveWithoutReceipt(
            context,
            reminder.turnOff,
          );
          if (withoutIt == null || !context.mounted) return;
          if (!withoutIt) {
            final photo = await pickReceipt(context, ref);
            if (photo == null) return;
            controller.setReceipt(photo);
          }
        }
      }
      if (!await controller.save(overview)) return;
      final receiptFailed = ref
          .read(quickAddControllerProvider(draft))
          .receiptFailed;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            receiptFailed
                ? l10n.quickAddReceiptFailed
                : kind == EntryKind.expense
                ? l10n.quickAddSavedExpense
                : l10n.quickAddSavedIncome,
          ),
        ),
      );
      // True tells the dictation that this movement was saved.
      router.canPop() ? router.pop(true) : router.go(AppRoutes.home);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedChoice<EntryKind>(
          label: l10n.quickAddKind,
          selected: state.kind,
          onChanged: controller.setKind,
          options: [
            SegmentOption(
              EntryKind.expense,
              l10n.quickAddExpense,
              icon: Icons.north_east,
              color: colors.danger,
            ),
            SegmentOption(
              EntryKind.income,
              l10n.quickAddIncome,
              icon: Icons.south_west,
              color: colors.success,
            ),
          ],
        ),
        const SizedBox(height: 18),
        AmountDisplay(
          entry: state.entry,
          label: overview.catalog.labelOf(account.currency),
          currency: account.currency,
          cursorColor: kindColor,
        ),
        const SizedBox(height: 18),
        CategoryStrip(
          // MM-176: the most used first, so the four in the row are the
          // everyday ones.
          categories: byUse(
            categories.where((c) => c.type == type).toList(),
            ref.watch(categoryUsesProvider).value ?? const {},
          ),
          selectedId: state.categoryId,
          selectedColor: kindColor,
          onSelected: controller.selectCategory,
        ),
        const SizedBox(height: 14),
        // BUG-050: optional; a dictation leaves it written already.
        TextFormField(
          key: const Key('quick_add_description'),
          initialValue: state.description,
          maxLength: DescriptionRules.maxLength,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          // One line: a pasted line break becomes a space.
          inputFormatters: [
            FilteringTextInputFormatter.deny(
              RegExp(r'[\n\r]'),
              replacementString: ' ',
            ),
          ],
          decoration: InputDecoration(
            labelText: l10n.quickAddDescription,
            hintText: l10n.quickAddDescriptionHint,
            prefixIcon: const Icon(Icons.notes_outlined),
            counterText: '',
            errorMaxLines: 2,
            errorText: switch (DescriptionRules.problem(state.description)) {
              DescriptionProblem.noText => l10n.movementDescriptionText,
              DescriptionProblem.tooLong => l10n.descriptionTooLong,
              null => null,
            },
          ),
          onChanged: controller.setDescription,
        ),
        if (state.kind == EntryKind.expense) ...[
          const SizedBox(height: 10),
          ReceiptField(photo: state.receipt, onChanged: controller.setReceipt),
        ],
        const SizedBox(height: 14),
        EntryDetails(overview: overview, state: state, controller: controller),
        // BUG-024: says why "Registrar" waits.
        if (state.exceedsBalance(overview)) ...[
          const SizedBox(height: 12),
          InlineMessage(
            l10n.errorAccountInsufficient,
            key: const Key('quick_add_insufficient'),
          ),
        ],
        if (state.errorCode != null) ...[
          const SizedBox(height: 12),
          InlineMessage(
            quickAddErrorText(l10n, state.errorCode!),
            key: const Key('quick_add_error'),
          ),
        ],
        const SizedBox(height: 16),
        AmountKeypad(
          decimals: account.balance.decimals,
          onKey: controller.press,
        ),
        // What is missing, so a disabled "Guardar" is never a mystery.
        if (missing != null) ...[
          const SizedBox(height: 8),
          Text(
            missing,
            key: const Key('quick_add_missing'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: colors.mutedText),
          ),
        ],
        const SizedBox(height: 8),
        PrimaryButton(
          label: l10n.quickAddSave,
          buttonKey: const Key('quick_add_save'),
          busy: state.saving,
          onPressed: state.canSave(overview) ? save : null,
        ),
      ],
    );
  }
}
