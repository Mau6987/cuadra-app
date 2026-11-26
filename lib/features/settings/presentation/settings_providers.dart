import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/features/settings/data/profile_repository.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';

/// The profile shown in "Ajustes" and edited in "Perfil" (spec 001, RF-11).
final FutureProvider<Profile> profileProvider =
    FutureProvider.autoDispose<Profile>(
      (ref) => ref.watch(profileRepositoryProvider).profile(),
      retry: (retryCount, error) => null,
    );
