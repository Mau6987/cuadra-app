import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/notifications/domain/notification_setting.dart';
import 'package:moneymap_app/features/notifications/presentation/notification_settings_controller.dart';

/// The name and icon of a type of notice, as the mockup shows them; the
/// API's description goes under it. A type the app does not know yet shows
/// its description as the name.
(String?, IconData) _look(AppLocalizations l10n, String type) => switch (type) {
  'money_story.ready' => (l10n.noticeMoneyStory, Icons.trending_up),
  'recurring.due_soon' => (l10n.noticeRecurring, Icons.event_outlined),
  'goal.milestone' => (l10n.noticeGoalMilestone, Icons.flag_outlined),
  'goal.achieved' => (l10n.noticeGoalAchieved, Icons.emoji_events_outlined),
  'budget.threshold' => (l10n.noticeBudgetThreshold, Icons.speed),
  'budget.exceeded' => (l10n.noticeBudgetExceeded, Icons.bolt_outlined),
  'security.new_login' => (l10n.noticeSecurity, Icons.shield_outlined),
  _ when type.startsWith('subscription.') => (
    null,
    Icons.workspace_premium_outlined,
  ),
  _ => (null, Icons.notifications_none),
};

/// "Notificaciones" (mockup "Notificaciones"; spec 006, RF-11 and RF-12):
/// one switch per type of notice. Security and billing notices are always
/// on. Sending them to the phone (push) comes with MM-116.
class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(notificationSettingsProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.noticesSettingsTitle,
              backKey: const Key('notices_settings_back'),
            ),
            const SizedBox(height: 16),
            ...switch (settings) {
              AsyncData(:final value) => [
                GlassCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Column(
                    children: [
                      for (final (i, setting) in value.indexed) ...[
                        if (i > 0)
                          Divider(
                            height: 1,
                            color: context.moneyMapColors.divider,
                          ),
                        _SettingRow(setting: setting),
                      ],
                    ],
                  ),
                ),
              ],
              AsyncError(:final error) => [
                RetryCard(
                  message:
                      error is ApiException &&
                          error.code == ApiException.network
                      ? l10n.errorNetwork
                      : l10n.errorUnknown,
                  retryKey: const Key('notices_settings_retry'),
                  onRetry: () => ref.invalidate(notificationSettingsProvider),
                ),
              ],
              _ => const [LoadingBlock()],
            },
          ],
        ),
      ),
    );
  }
}

class _SettingRow extends ConsumerWidget {
  const _SettingRow({required this.setting});

  final NotificationSetting setting;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final (name, icon) = _look(l10n, setting.type);
    final primary = Theme.of(context).colorScheme.primary;
    final subtitle = [
      if (name != null) setting.description,
      if (!setting.canDisable) l10n.noticeAlwaysOn,
    ].join(' · ');

    Future<void> toggle({required bool enabled}) async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await ref
            .read(notificationSettingsProvider.notifier)
            .toggle(setting, enabled: enabled);
      } on ApiException catch (error) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              error.code == ApiException.network
                  ? l10n.errorNetwork
                  : l10n.noticeSaveError,
            ),
          ),
        );
      }
    }

    return MergeSemantics(
      child: SwitchListTile(
        key: Key('notice_${setting.type}'),
        contentPadding: EdgeInsets.zero,
        secondary: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 18, color: primary),
        ),
        title: Text(
          name ?? setting.description,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        subtitle: subtitle.isEmpty
            ? null
            : Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: colors.mutedText),
              ),
        value: setting.enabled,
        onChanged: setting.canDisable
            ? (value) => toggle(enabled: value)
            : null,
      ),
    );
  }
}
