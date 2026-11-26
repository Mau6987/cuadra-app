import 'package:flutter/material.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/secondary_button.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// A call that failed: what happened and a button to try again. Never an
/// empty list or zeros in its place.
class RetryCard extends StatelessWidget {
  const RetryCard({
    required this.message,
    required this.onRetry,
    this.retryKey,
    super.key,
  });

  final String message;
  final VoidCallback onRetry;
  final Key? retryKey;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return GlassCard(
      radius: 26,
      child: Column(
        children: [
          // MM-182: the same tinted square as the status screens.
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: scheme.error.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.cloud_off_outlined,
              size: 22,
              color: scheme.error,
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 14),
          SecondaryButton(
            buttonKey: retryKey,
            label: AppLocalizations.of(context).commonRetry,
            onPressed: onRetry,
          ),
        ],
      ),
    );
  }
}

/// The spinner a screen shows while its first call is on its way.
class LoadingBlock extends StatelessWidget {
  const LoadingBlock({super.key});

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.all(48),
    child: Center(child: CircularProgressIndicator()),
  );
}
