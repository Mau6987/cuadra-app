import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/notifications/data/inbox_repository.dart';
import 'package:moneymap_app/features/notifications/domain/inbox.dart';

/// How many notices a page asks for.
const inboxPageSize = 30;

/// What "Avisos" shows: the notices loaded so far and whether the API may
/// have older ones.
class InboxState {
  const InboxState({
    required this.items,
    required this.unread,
    required this.hasMore,
  });

  final List<InboxItem> items;
  final int unread;
  final bool hasMore;
}

/// The notices of "Avisos", newest first, a page at a time. "Marcar todo
/// como leído" moves at once and goes back if the API refuses it.
class InboxController extends AsyncNotifier<InboxState> {
  InboxRepository get _repository => ref.read(inboxRepositoryProvider);

  @override
  Future<InboxState> build() async {
    final inbox = await ref
        .watch(inboxRepositoryProvider)
        .page(limit: inboxPageSize);
    return _state(inbox.items, inbox);
  }

  InboxState _state(List<InboxItem> items, Inbox page) => InboxState(
    items: items,
    unread: page.unread,
    hasMore: page.items.length == inboxPageSize,
  );

  /// The page after the last one loaded. Throws the API's error.
  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || !current.hasMore || current.items.isEmpty) return;
    final page = await _repository.page(
      before: current.items.last.createdAt,
      limit: inboxPageSize,
    );
    state = AsyncData(_state([...current.items, ...page.items], page));
  }

  /// Throws the API's error after putting the notices back.
  Future<void> markAllRead() async {
    final before = state.value;
    if (before == null || before.unread == 0) return;
    final now = DateTime.now();
    state = AsyncData(
      InboxState(
        items: [for (final item in before.items) item.read(now)],
        unread: 0,
        hasMore: before.hasMore,
      ),
    );
    try {
      await _repository.markAllRead();
      ref.invalidate(unreadNoticesProvider);
    } on Exception {
      state = AsyncData(before);
      rethrow;
    }
  }
}

/// How many notices are unread, for the Map's bell (BUG-022). A failure is
/// zero: the bell is not where an error shows.
final FutureProvider<int> unreadNoticesProvider =
    FutureProvider.autoDispose<int>((ref) async {
      try {
        return (await ref.watch(inboxRepositoryProvider).page(limit: 1)).unread;
      } on Exception catch (_) {
        return 0;
      }
    });

final AsyncNotifierProvider<InboxController, InboxState> inboxProvider =
    AsyncNotifierProvider.autoDispose(
      InboxController.new,
      retry: (retryCount, error) => null,
    );
