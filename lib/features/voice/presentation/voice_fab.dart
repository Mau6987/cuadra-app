import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// The shortcut on the tabs: opens the dictation already listening.
class VoiceFab extends StatelessWidget {
  const VoiceFab({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return FloatingActionButton(
      key: const Key('voice_fab'),
      heroTag: null,
      elevation: 0,
      highlightElevation: 0,
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      shape: const CircleBorder(),
      tooltip: AppLocalizations.of(context).voiceTitle,
      onPressed: () => context.push(AppRoutes.voice, extra: true),
      child: const Icon(Icons.mic_none),
    );
  }
}
