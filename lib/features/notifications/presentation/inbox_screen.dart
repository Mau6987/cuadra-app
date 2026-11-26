import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/api_texts.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/notifications/domain/inbox.dart';
import 'package:moneymap_app/features/notifications/presentation/inbox_controller.dart';

/// Where a notice takes the user, from its `data.screen`, or null for a
/// screen this version does not know (a newer API).
String? noticeRoute(InboxItem item) {
  final id = switch (item.data['screen']) {
    'goal' => item.data['goal_id'],
    'budgets' => item.data['budget_id'],
    _ => null,
  };
  return switch (item.data['screen']) {
    'money_story' => AppRoutes.moneyStory,
    'goal' => id == null ? AppRoutes.goals : AppRoutes.goal(id),
    'budgets' => id == null ? AppRoutes.budgets : AppRoutes.budget(id),
    'recurring' => AppRoutes.recurringExpenses,
    _ => null,
  };
}

IconData _icon(String type) => switch (type) {
  'money_story.ready' => Icons.trending_up,
  'recurring.due_soon' => Icons.event_outlined,
  'goal.milestone' => Icons.flag_outlined,
  'goal.achieved' => Icons.emoji_events_outlined,
  'budget.threshold' => Icons.speed,
  'budget.exceeded' => Icons.bolt_outlined,
  _ when type.startsWith('security.') => Icons.shield_outlined,
  _ when type.startsWith('subscription.') => Icons.workspace_premium_outlined,
  _ => Icons.notifications_none,
};

/// "Avisos" (mockup "Avisos"; spec 006): what the API sent, newest first,
/// the unread ones marked. Each one opens its screen. Sending them to the
/// phone (push) comes with firebase_messaging.
class InboxScreen extends ConsumerWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final inbox = ref.watch(inboxProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(inboxProvider.future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: [
              ScreenHeader(
                title: l10n.placeholderNoticesTitle,
                backKey: const Key('inbox_back'),
                action: GlassIconButton(
                  key: const Key('inbox_settings'),
                  icon: Icons.tune,
                  tooltip: l10n.inboxSettings,
                  onPressed: () =>
                      context.push(AppRoutes.settingsNotifications),
                ),
              ),
              const SizedBox(height: 12),
              ...switch (inbox) {
                AsyncData(:final value) => _body(context, ref, l10n, value),
                AsyncError(:final error) => [
                  RetryCard(
                    message:
                        error is ApiException &&
                            error.code == ApiException.network
                        ? l10n.errorNetwork
                        : l10n.errorUnknown,
                    retryKey: const Key('inbox_retry'),
                    onRetry: () => ref.invalidate(inboxProvider),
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

  List<Widget> _body(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    InboxState state,
  ) {
    final colors = context.moneyMapColors;
    if (state.items.isEmpty) {
      return [
        GlassCard(
          child: Text(
            l10n.inboxEmpty,
            key: const Key('inbox_empty'),
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.mutedText),
          ),
        ),
      ];
    }

    Future<void> run(Future<void> Function() call, String failure) async {
      final messenger = ScaffoldMessenger.of(context);
      try {
        await call();
      } on ApiException catch (error) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              error.code == ApiException.network ? l10n.errorNetwork : failure,
            ),
          ),
        );
      }
    }

    final controller = ref.read(inboxProvider.notifier);
    return [
      // A Wrap: at 200 % text the button goes under the count.
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Text(
            state.unread > 0
                ? l10n.inboxUnread(state.unread)
                : l10n.inboxAllRead,
            key: const Key('inbox_unread'),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: colors.mutedText,
            ),
          ),
          if (state.unread > 0)
            TextButton(
              key: const Key('inbox_mark_read'),
              onPressed: () => run(controller.markAllRead, l10n.inboxMarkError),
              child: Text(l10n.inboxMarkRead),
            ),
        ],
      ),
      const SizedBox(height: 8),
      GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Column(
          children: [for (final item in state.items) _Notice(item: item)],
        ),
      ),
      if (state.hasMore) ...[
        const SizedBox(height: 12),
        OutlinedButton(
          key: const Key('inbox_more'),
          onPressed: () => run(controller.loadMore, l10n.errorUnknown),
          child: Text(l10n.inboxMore),
        ),
      ],
    ];
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.item});

  final InboxItem item;

  String _when(BuildContext context, AppLocalizations l10n) {
    final local = item.createdAt.toLocal();
    final now = DateTime.now();
    final days = DateTime(
      now.year,
      now.month,
      now.day,
    ).difference(DateTime(local.year, local.month, local.day)).inDays;
    if (days == 0) return l10n.inboxToday;
    if (days == 1) return l10n.inboxYesterday;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DateFormat('d MMM', locale).format(local).replaceAll('.', '');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.moneyMapColors;
    final primary = Theme.of(context).colorScheme.primary;
    final route = noticeRoute(item);
    final notice = l10n.notice(item.type, item.title, item.body);
    return Material(
      color: item.unread ? primary.withValues(alpha: 0.07) : Colors.transparent,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        key: Key('inbox_${item.id}'),
        borderRadius: BorderRadius.circular(18),
        // A goal lives in its tab: pushing it over Avisos would stack a
        // second tab bar, with the same navigator keys (duplicate GlobalKey).
        onTap: route == null
            ? null
            : () => route.startsWith(AppRoutes.goals)
                  ? context.go(route)
                  : context.push(route),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(_icon(item.type), size: 18, color: primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notice.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: item.unread
                            ? FontWeight.w800
                            : FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      notice.body,
                      style: TextStyle(fontSize: 13, color: colors.mutedText),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _when(context, l10n),
                    style: TextStyle(fontSize: 12, color: colors.mutedText),
                  ),
                  if (item.unread) ...[
                    const SizedBox(height: 6),
                    Semantics(
                      label: l10n.inboxUnreadLabel,
                      child: Container(
                        key: Key('inbox_dot_${item.id}'),
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
