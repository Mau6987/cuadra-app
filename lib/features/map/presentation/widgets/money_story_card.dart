import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/map/presentation/widgets/map_section_card.dart';

/// The way into the Money Story from the Map, even with every notice off
/// (spec 006). It asks nothing to the API: the story loads when opened.
class MoneyStoryCard extends StatelessWidget {
  const MoneyStoryCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MapSectionCard(
      key: const Key('map_money_story'),
      icon: Icons.auto_stories_outlined,
      title: l10n.storyTitle,
      onTap: () => context.push(AppRoutes.moneyStory),
      trailing: Icon(
        Icons.chevron_right,
        color: context.moneyMapColors.mutedText,
      ),
      child: Text(
        l10n.storyMapEntry,
        style: TextStyle(color: context.moneyMapColors.mutedText),
      ),
    );
  }
}
