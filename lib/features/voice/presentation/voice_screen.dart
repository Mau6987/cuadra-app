import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/category_style.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/money_text.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/clock.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_providers.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/billing/presentation/plans_providers.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_providers.dart';
import 'package:moneymap_app/features/quick_add/domain/new_transaction.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_controller.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart'
    show quickAddErrorText;
import 'package:moneymap_app/features/voice/data/voice_recorder.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';
import 'package:moneymap_app/features/voice/domain/voice_entry.dart';
import 'package:moneymap_app/features/voice/presentation/voice_controller.dart';

/// "Registrar · Registro por voz" and "Revisa y confirma" (mockups `Voz`
/// and `Voz-Confirmar`; spec 011): dictate or write a movement, then
/// confirm what the AI understood or correct it in Quick Add.
class VoiceScreen extends ConsumerWidget {
  const VoiceScreen({this.listen = false, super.key});

  /// Opened from the shortcut: starts recording right away.
  final bool listen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final voice = ref.watch(voiceControllerProvider);
    final accounts = ref.watch(accountsOverviewProvider);
    final categories = ref.watch(categoriesProvider);
    final entry = voice.entry;
    // Pedido del 2026-10-31: the free plan has no voice. While the plan
    // loads, or if it fails, the screen works: the API still says no.
    final voiceFeature = ref
        .watch(myPlanProvider)
        .value
        ?.feature('ai.voice_entries');
    final notInPlan =
        voiceFeature != null && (voiceFeature.isOff || voiceFeature.limit == 0);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: switch ((entry, accounts, categories)) {
            (final entry?, AsyncData(:final value), AsyncData(value: final c))
                when voice.total > 1 =>
              _ListView(
                voice: voice,
                entry: entry,
                overview: value,
                categories: c,
              ),
            (
              final entry?,
              AsyncData(:final value),
              AsyncData(value: final c),
            ) =>
              _ConfirmView(
                draft: VoiceDraft.resolve(entry, value, c),
                overview: value,
                categories: c,
              ),
            (_, AsyncError(:final error), _) ||
            (_, _, AsyncError(:final error)) when entry != null => RetryCard(
              message: accountErrorText(l10n, error),
              onRetry: () => ref
                ..invalidate(accountsOverviewProvider)
                ..invalidate(categoriesProvider),
            ),
            (_?, _, _) => const LoadingBlock(),
            _ when notInPlan => const _NotInPlanView(),
            _ => _CaptureView(state: voice, listen: listen),
          },
        ),
      ),
    );
  }
}

/// The text of a dictation that went wrong.
String voiceErrorText(AppLocalizations l10n, String code) => switch (code) {
  VoiceError.micDenied => l10n.voiceErrorMic,
  VoiceError.failed => l10n.voiceErrorFailed,
  ApiException.planLimit => l10n.voiceErrorPlanLimit,
  ApiException.network => l10n.errorNetwork,
  'invalid_audio' => l10n.voiceErrorAudio,
  'voice_queue_unavailable' => l10n.voiceErrorQueue,
  _ => l10n.errorUnknown,
};

class _CaptureView extends ConsumerStatefulWidget {
  const _CaptureView({required this.state, this.listen = false});

  final VoiceState state;
  final bool listen;

  @override
  ConsumerState<_CaptureView> createState() => _CaptureViewState();
}

class _CaptureViewState extends ConsumerState<_CaptureView> {
  final _text = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.listen) {
      unawaited(Future(ref.read(voiceControllerProvider.notifier).record));
    }
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = widget.state;
    final controller = ref.read(voiceControllerProvider.notifier);
    final recording = state.phase == VoicePhase.recording;
    final processing = state.phase == VoicePhase.processing;

    void toggle() =>
        unawaited(recording ? controller.stop() : controller.record());

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenHeader(
          title: l10n.voiceTitle,
          backKey: const Key('voice_close'),
          action: const _QuotaChip(),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Container(
              width: 92,
              height: 92,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: scheme.primary.withValues(alpha: 0.1),
              ),
              child: Semantics(
                button: true,
                label: recording ? l10n.voiceStop : l10n.voiceDictate,
                excludeSemantics: true,
                child: Material(
                  color: recording ? colors.danger : scheme.primary,
                  shape: const CircleBorder(),
                  child: InkWell(
                    key: const Key('voice_mic'),
                    customBorder: const CircleBorder(),
                    onTap: processing ? null : toggle,
                    child: SizedBox(
                      width: 70,
                      height: 70,
                      child: Icon(
                        recording ? Icons.stop_rounded : Icons.mic_none,
                        size: 28,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: _Wave(recording: recording)),
          ],
        ),
        const SizedBox(height: 14),
        Semantics(
          liveRegion: true,
          child: Text(
            processing
                ? l10n.voiceProcessing
                : recording
                ? l10n.voiceListening
                : l10n.voiceHint,
            key: const Key('voice_status'),
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: colors.mutedText,
            ),
          ),
        ),
        if (processing) ...[
          const SizedBox(height: 18),
          const LoadingBlock(),
          TextButton(
            key: const Key('voice_cancel'),
            onPressed: controller.cancel,
            child: Text(l10n.voiceCancel),
          ),
        ],
        if (state.errorCode != null) ...[
          const SizedBox(height: 12),
          InlineMessage(
            voiceErrorText(l10n, state.errorCode!),
            key: const Key('voice_error'),
          ),
        ],
        const SizedBox(height: 22),
        // Backend spec 012, RF-2: the same, typed.
        TextField(
          key: const Key('voice_text'),
          controller: _text,
          enabled: state.phase == VoicePhase.idle,
          maxLength: 500,
          textInputAction: TextInputAction.send,
          onSubmitted: controller.write,
          decoration: InputDecoration(
            labelText: l10n.voiceWriteLabel,
            hintText: l10n.voiceWriteHint,
            counterText: '',
            suffixIcon: IconButton(
              key: const Key('voice_send'),
              tooltip: l10n.voiceSend,
              icon: const Icon(Icons.send),
              onPressed: state.phase == VoicePhase.idle
                  ? () => controller.write(_text.text)
                  : null,
            ),
          ),
        ),
        const SizedBox(height: 22),
        PrimaryButton(
          label: recording ? l10n.voiceStop : l10n.voiceDictate,
          buttonKey: const Key('voice_toggle'),
          onPressed: processing ? null : toggle,
        ),
        const SizedBox(height: 14),
        _PrivacyNote(),
      ],
    );
  }
}

/// "28 / 30": the dictations used this month and the plan's limit.
/// Hidden while loading, on an error or with an unlimited plan.
class _QuotaChip extends ConsumerWidget {
  const _QuotaChip();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quota = ref.watch(voiceQuotaProvider).value;
    final limit = quota?.limit;
    if (quota == null || limit == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final primary = Theme.of(context).colorScheme.primary;
    return Semantics(
      label: l10n.voiceQuotaLabel(quota.used, limit),
      excludeSemantics: true,
      child: GlassCard(
        key: const Key('voice_quota'),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        radius: 17,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.mic_none, size: 14, color: primary),
            const SizedBox(width: 6),
            Text(
              l10n.voiceQuota(quota.used, limit),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The mockup's bars: they follow the voice while recording.
class _Wave extends ConsumerStatefulWidget {
  const _Wave({required this.recording});

  final bool recording;

  @override
  ConsumerState<_Wave> createState() => _WaveState();
}

class _WaveState extends ConsumerState<_Wave> {
  static const _bars = 26;
  static const _shape = [
    8, 14, 22, 12, 30, 18, 36, 24, 14, 40, 28, 18, 36, //
    26, 20, 34, 24, 16, 30, 20, 12, 24, 16, 10, 14, 8,
  ];
  final _levels = List<double>.filled(_bars, 0, growable: true);
  StreamSubscription<double>? _subscription;

  @override
  void didUpdateWidget(_Wave old) {
    super.didUpdateWidget(old);
    if (widget.recording == old.recording) return;
    unawaited(_subscription?.cancel());
    _subscription = null;
    if (widget.recording) {
      _subscription = ref.read(voiceRecorderProvider).levels().listen((level) {
        setState(() {
          _levels
            ..removeAt(0)
            ..add(level);
        });
      });
    } else {
      _levels.fillRange(0, _bars, 0);
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return ExcludeSemantics(
      child: SizedBox(
        key: const Key('voice_wave'),
        height: 40,
        child: Row(
          children: [
            for (var i = 0; i < _bars; i++)
              Expanded(
                child: Center(
                  child: Container(
                    width: 4,
                    height: (5 + (_shape[i] - 5) * _levels[i]).clamp(5, 40),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: i % 3 == 1
                          ? primary
                          : primary.withValues(alpha: 0.35),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _PrivacyNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.shield_outlined, size: 14, color: colors.mutedText),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            AppLocalizations.of(context).voicePrivacy,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: colors.mutedText),
          ),
        ),
      ],
    );
  }
}

/// "Hoy" or "25 oct".
String _dateText(BuildContext context, WidgetRef ref, DateTime? date) {
  final today = ref.read(clockProvider)();
  final day = date ?? today;
  final locale = Localizations.localeOf(context).toLanguageTag();
  return DateUtils.isSameDay(day, today)
      ? AppLocalizations.of(context).voiceToday
      : DateFormat('d MMM', locale).format(day).replaceAll('.', '');
}

/// "Revisa y confirma" for a phrase with several movements: all of them
/// in a list, saved together with one tap; tapping one corrects it in
/// Quick Add.
class _ListView extends ConsumerWidget {
  const _ListView({
    required this.voice,
    required this.entry,
    required this.overview,
    required this.categories,
  });

  final VoiceState voice;
  final VoiceEntry entry;
  final AccountsOverview overview;
  final List<TransactionCategory> categories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final controller = ref.read(voiceControllerProvider.notifier);
    final pending = {
      for (var i = 0; i < voice.total; i++)
        if (!voice.saved.contains(i))
          i: VoiceDraft.resolve(entry, overview, categories, index: i),
    };
    final states = {
      for (final MapEntry(:key, :value) in pending.entries)
        key: ref.watch(quickAddControllerProvider(value)),
    };
    final ready = pending.entries.every(
      (e) =>
          e.value.currencyWithoutAccount == null &&
          states[e.key]!.canSave(overview),
    );
    final saving = states.values.any((s) => s.saving);
    final errorCode = states.values
        .map((s) => s.errorCode)
        .nonNulls
        .firstOrNull;

    void done(int count) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.voiceSavedAll(count))));
      final router = GoRouter.of(context);
      router.canPop() ? router.pop() : router.go(AppRoutes.home);
    }

    Future<void> correct(int index) async {
      final saved = await context.push<bool>(
        AppRoutes.quickAdd,
        extra: pending[index],
      );
      if (!(saved ?? false)) return;
      controller.markSaved(index);
      if (pending.length == 1 && context.mounted) done(1);
    }

    // One after the other: what fails stays in the list with its error.
    Future<void> confirm() async {
      for (final MapEntry(:key, :value) in pending.entries) {
        final quickAdd = ref.read(quickAddControllerProvider(value).notifier);
        if (!await quickAdd.save(overview)) return;
        controller.markSaved(key);
      }
      if (context.mounted) done(pending.length);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ConfirmHeader(onBack: () => unawaited(controller.again())),
        const SizedBox(height: 18),
        _Transcript(entry.transcript ?? ''),
        const SizedBox(height: 12),
        Text(
          l10n.voiceListHint(voice.total),
          key: const Key('voice_list_hint'),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: colors.mutedText,
          ),
        ),
        for (final MapEntry(:key, :value) in pending.entries) ...[
          const SizedBox(height: 10),
          _Item(
            key: Key('voice_item_$key'),
            draft: value,
            state: states[key]!,
            overview: overview,
            categories: categories,
            onTap: saving ? null : () => correct(key),
          ),
        ],
        if (errorCode != null) ...[
          const SizedBox(height: 12),
          InlineMessage(
            quickAddErrorText(l10n, errorCode),
            key: const Key('voice_save_error'),
          ),
        ],
        const SizedBox(height: 14),
        _PrivacyNote(),
        const SizedBox(height: 18),
        PrimaryButton(
          label: l10n.voiceConfirmAll(pending.length),
          buttonKey: const Key('voice_confirm'),
          busy: saving,
          onPressed: ready ? confirm : null,
        ),
      ],
    );
  }
}

/// One movement of the list: what it is, where and how much; what is
/// missing reads "Falta".
class _Item extends StatelessWidget {
  const _Item({
    required this.draft,
    required this.state,
    required this.overview,
    required this.categories,
    required this.onTap,
    super.key,
  });

  final VoiceDraft draft;
  final QuickAddState state;
  final AccountsOverview overview;
  final List<TransactionCategory> categories;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final account = draft.currencyWithoutAccount == null
        ? state.accountIn(overview)
        : null;
    final category = categories
        .where((c) => c.id == state.categoryId)
        .firstOrNull;
    final expense = state.kind == EntryKind.expense;
    final missing = TextStyle(
      fontWeight: FontWeight.w800,
      color: colors.warning,
    );
    return GlassCard(
      padding: const EdgeInsets.all(14),
      radius: 20,
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              category == null ? Icons.mic_none : categoryIcon(category.icon),
              size: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.description.isNotEmpty
                      ? state.description
                      : l10n.categoryOrNull(category?.name) ?? '',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 2),
                Consumer(
                  builder: (context, ref, _) => Text.rich(
                    TextSpan(
                      style: TextStyle(fontSize: 12, color: colors.mutedText),
                      children: [
                        if (category == null)
                          TextSpan(
                            text: '${l10n.voiceCategory}: ${l10n.voiceMissing}',
                            style: missing,
                          )
                        else
                          TextSpan(text: l10n.category(category.name)),
                        const TextSpan(text: ' · '),
                        if (account == null)
                          TextSpan(
                            text: '${l10n.voiceAccount}: ${l10n.voiceMissing}',
                            style: missing,
                          )
                        else
                          TextSpan(text: account.name),
                        TextSpan(
                          text: ' · ${_dateText(context, ref, state.date)}',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (account != null && state.entry.isPositive)
            MoneyText(
              Money(
                state.entry.value,
                account.currency,
                decimals: account.balance.decimals,
              ),
              symbol: overview.catalog.labelOf(account.currency),
              prefix: expense ? '−' : '+',
              dropZeroDecimals: false,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: expense ? colors.danger : colors.success,
              ),
            )
          else
            Text(l10n.voiceMissingAmount, style: missing),
        ],
      ),
    );
  }
}

class _ConfirmHeader extends StatelessWidget {
  const _ConfirmHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        GlassIconButton(
          key: const Key('voice_back'),
          icon: Icons.chevron_left,
          tooltip: l10n.commonBack,
          onPressed: onBack,
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              l10n.voiceConfirmTitle,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.7,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Transcript extends StatelessWidget {
  const _Transcript(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.moneyMapColors;
    return GlassCard(
      padding: const EdgeInsets.all(14),
      radius: 20,
      child: Row(
        children: [
          Icon(
            Icons.mic_none,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '“$text”',
              key: const Key('voice_transcript'),
              style: TextStyle(color: colors.mutedText),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Revisa y confirma": what the AI understood, saved with one tap.
class _ConfirmView extends ConsumerWidget {
  const _ConfirmView({
    required this.draft,
    required this.overview,
    required this.categories,
  });

  final VoiceDraft draft;
  final AccountsOverview overview;
  final List<TransactionCategory> categories;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final scheme = Theme.of(context).colorScheme;
    final state = ref.watch(quickAddControllerProvider(draft));
    final controller = ref.read(quickAddControllerProvider(draft).notifier);
    final missingCurrency = draft.currencyWithoutAccount;
    final account = missingCurrency == null ? state.accountIn(overview) : null;
    final category = categories
        .where((c) => c.id == state.categoryId)
        .firstOrNull;
    final expense = state.kind == EntryKind.expense;
    final kindColor = expense ? colors.danger : colors.success;

    // Quick Add takes this screen's place: saving there goes back to
    // where Registrar was opened.
    void correct([VoiceDraft? other]) =>
        context.pushReplacement(AppRoutes.quickAdd, extra: other ?? draft);

    Future<void> confirm() async {
      final messenger = ScaffoldMessenger.of(context);
      final router = GoRouter.of(context);
      if (!await controller.save(overview)) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            expense ? l10n.quickAddSavedExpense : l10n.quickAddSavedIncome,
          ),
        ),
      );
      router.canPop() ? router.pop() : router.go(AppRoutes.home);
    }

    final dateText = _dateText(context, ref, state.date);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _ConfirmHeader(
          onBack: () =>
              unawaited(ref.read(voiceControllerProvider.notifier).again()),
        ),
        const SizedBox(height: 18),
        _Transcript(draft.transcript),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  category == null
                      ? Icons.mic_none
                      : categoryIcon(category.icon),
                  size: 28,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                state.description.isNotEmpty
                    ? state.description
                    : l10n.categoryOrNull(category?.name) ?? '',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              if (account != null && state.entry.isPositive)
                FittedBox(
                  child: MoneyText(
                    Money(
                      state.entry.value,
                      account.currency,
                      decimals: account.balance.decimals,
                    ),
                    key: const Key('voice_amount'),
                    symbol: overview.catalog.labelOf(account.currency),
                    prefix: expense ? '−' : '+',
                    dropZeroDecimals: false,
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                      color: kindColor,
                    ),
                  ),
                )
              else
                Text(
                  l10n.voiceMissingAmount,
                  key: const Key('voice_missing_amount'),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: colors.warning,
                  ),
                ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: kindColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  expense ? l10n.quickAddExpense : l10n.quickAddIncome,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: kindColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Two per row; at 200 % text, one.
        LayoutBuilder(
          builder: (context, box) {
            final width = MediaQuery.textScalerOf(context).scale(1) > 1.4
                ? box.maxWidth
                : (box.maxWidth - 10) / 2;
            Widget field(String key, String label, String? value) => SizedBox(
              width: width,
              child: _Field(
                fieldKey: Key('voice_field_$key'),
                label: label,
                value: value,
                onTap: correct,
              ),
            );
            return Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                field(
                  'category',
                  l10n.voiceCategory,
                  l10n.categoryOrNull(category?.name),
                ),
                field('account', l10n.voiceAccount, account?.name),
                field('date', l10n.voiceDate, dateText),
              ],
            );
          },
        ),
        if (missingCurrency != null) ...[
          const SizedBox(height: 12),
          // Spec 002, RF-12.
          GlassCard(
            padding: const EdgeInsets.all(14),
            radius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.voiceNoAccountIn(missingCurrency),
                  key: const Key('voice_no_account'),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                SecondaryButton(
                  label: l10n.voiceCreateAccount,
                  buttonKey: const Key('voice_create_account'),
                  onPressed: () => context.push(AppRoutes.accountsNew),
                ),
                const SizedBox(height: 8),
                SecondaryButton(
                  label: l10n.voiceOtherAccount,
                  buttonKey: const Key('voice_other_account'),
                  onPressed: () => correct(draft.inAnotherAccount()),
                ),
              ],
            ),
          ),
        ],
        if (state.errorCode != null) ...[
          const SizedBox(height: 12),
          InlineMessage(
            quickAddErrorText(l10n, state.errorCode!),
            key: const Key('voice_save_error'),
          ),
        ],
        const SizedBox(height: 14),
        _PrivacyNote(),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: SecondaryButton(
                label: l10n.voiceCorrect,
                buttonKey: const Key('voice_correct'),
                onPressed: correct,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: PrimaryButton(
                label: l10n.voiceConfirm,
                buttonKey: const Key('voice_confirm'),
                busy: state.saving,
                onPressed: missingCurrency == null && state.canSave(overview)
                    ? confirm
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// One of "Categoría", "Cuenta" and "Fecha"; what the phrase did not say
/// reads "Falta". Tapping it opens Quick Add to correct it.
class _Field extends StatelessWidget {
  const _Field({
    required this.fieldKey,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final Key fieldKey;
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final value = this.value;
    return GlassCard(
      key: fieldKey,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      radius: 20,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                    color: colors.mutedText,
                  ),
                ),
              ),
              Icon(Icons.edit_outlined, size: 13, color: colors.mutedText),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value ?? l10n.voiceMissing,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: value == null ? colors.warning : null,
            ),
          ),
        ],
      ),
    );
  }
}

/// The free plan has no voice (pedido del 2026-10-31): what it is for and
/// the way to Planes, instead of a microphone the API would refuse.
class _NotInPlanView extends StatelessWidget {
  const _NotInPlanView();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ScreenHeader(title: l10n.voiceTitle, backKey: const Key('voice_close')),
        const SizedBox(height: 24),
        GlassCard(
          key: const Key('voice_not_in_plan'),
          radius: 26,
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
          child: Column(
            children: [
              Icon(Icons.mic_off_outlined, size: 40, color: colors.mutedText),
              const SizedBox(height: 12),
              Text(
                l10n.voiceNotInPlanTitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.voiceNotInPlanBody,
                textAlign: TextAlign.center,
                style: TextStyle(color: colors.mutedText),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                buttonKey: const Key('voice_see_plans'),
                label: l10n.planLimitSeePlans,
                onPressed: () => context.push(AppRoutes.settingsPlans),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
