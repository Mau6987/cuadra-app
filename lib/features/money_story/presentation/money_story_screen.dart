import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/app/widgets/segmented_choice.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/money_story/presentation/money_story_providers.dart';
import 'package:moneymap_app/features/money_story/presentation/story_text.dart';
import 'package:moneymap_app/features/money_story/presentation/widgets/story_details.dart';
import 'package:moneymap_app/features/money_story/presentation/widgets/story_totals_card.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

/// The Money Story of the last closed month (mockup "Money Story"): one
/// story per currency, the main one first, never added up (spec 006, RF-1
/// to RF-6).
class MoneyStoryScreen extends ConsumerStatefulWidget {
  const MoneyStoryScreen({super.key});

  @override
  ConsumerState<MoneyStoryScreen> createState() => _MoneyStoryScreenState();
}

class _MoneyStoryScreenState extends ConsumerState<MoneyStoryScreen> {
  String? _currency;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final story = ref.watch(moneyStoryProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(moneyStoryProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ScreenHeader(
                title: l10n.storyTitle,
                backKey: const Key('story_back'),
              ),
              const SizedBox(height: 12),
              ...switch (story) {
                AsyncData(:final value) when value.stories.isEmpty => [
                  GlassCard(
                    child: Text(
                      l10n.storyEmpty,
                      key: const Key('story_empty'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
                AsyncData(:final value) => _story(l10n, value),
                AsyncError(:final error) => [
                  RetryCard(
                    message: accountErrorText(l10n, error),
                    retryKey: const Key('story_retry'),
                    onRetry: () => ref.invalidate(moneyStoryProvider),
                  ),
                ],
                _ => const [LoadingBlock()],
              },
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _story(AppLocalizations l10n, MoneyStoryOverview overview) {
    final stories = overview.stories;
    final story = stories.firstWhere(
      (s) => s.currency == _currency,
      orElse: () => stories.first,
    );
    final locale = Localizations.localeOf(context).toLanguageTag();
    final month = DateFormat('MMMM y', locale).format(story.month);
    final symbol = overview.catalog.labelOf(story.currency);
    final text = StoryText(
      l10n,
      story: story,
      symbol: symbol,
      locale: locale,
      hidden: ref.watch(amountsHiddenProvider),
    );
    return [
      Text(
        '${month[0].toUpperCase()}${month.substring(1)}',
        key: const Key('story_month'),
        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 12),
      // RF-6: one currency at a time, the main one first.
      if (stories.length > 1) ...[
        SegmentedChoice<String>(
          options: [
            for (final s in stories) SegmentOption(s.currency, s.currency),
          ],
          selected: story.currency,
          onChanged: (code) => setState(() => _currency = code),
        ),
        const SizedBox(height: 12),
      ],
      StoryTotalsCard(story: story, symbol: symbol),
      // RF-3: the first month has nothing to compare with.
      if (story.isFirstMonth) ...[
        const SizedBox(height: 12),
        Text(
          l10n.storyFirstMonth,
          key: const Key('story_first_month'),
          textAlign: TextAlign.center,
          style: TextStyle(color: context.moneyMapColors.mutedText),
        ),
      ],
      if (story.comparison != null) ...[
        const SizedBox(height: 12),
        StoryComparisonCard(text: text),
      ],
      const SizedBox(height: 12),
      StoryHighlights(text: text),
    ];
  }
}
