import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/theme.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/core/api/session_expired.dart';
import 'package:moneymap_app/core/demo/demo_mode.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/presentation/biometric_providers.dart';
import 'package:moneymap_app/features/preferences/presentation/locale_provider.dart';
import 'package:moneymap_app/features/preferences/presentation/preferences_provider.dart';

final _messengerKey = GlobalKey<ScaffoldMessengerState>();

class MoneyMapApp extends ConsumerWidget {
  const MoneyMapApp({this.showDemoBanner = isDemoMode, super.key});

  /// Marks the screen with a "DEMO" ribbon so fake data is never mistaken
  /// for real data.
  final bool showDemoBanner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = ref.watch(accentColorProvider);
    final router = ref.watch(routerProvider);
    // Spec 001, RF-19: "system" follows the phone; anything else is the
    // language chosen in "Personalización".
    final language = ref.watch(localeProvider);

    // RF-20: the refresh failed, so the session is gone.
    ref.listen(sessionExpiredProvider, (_, _) {
      // Spec 008, RF-20: the unlock of this phone turns off too.
      unawaited(disableBiometricUnlock(ref.read(unlockStoreProvider)));
      ref.invalidate(savedUnlockProvider);
      router.go(AppRoutes.login);
      final messenger = _messengerKey.currentState;
      // The messenger sits above Localizations; the navigator does not.
      final context = router.routerDelegate.navigatorKey.currentContext;
      if (messenger == null || context == null) return;
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).sessionExpired)),
        );
    });

    return MaterialApp.router(
      scaffoldMessengerKey: _messengerKey,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(accent: accent),
      darkTheme: AppTheme.dark(accent: accent),
      themeMode: ref.watch(themeModeProvider),
      locale: language == 'system' ? null : Locale(language),
      localeResolutionCallback: (device, supported) {
        if (language != 'system') return Locale(language);
        final phone = device ?? const Locale('es');
        for (final locale in supported) {
          if (locale.languageCode == phone.languageCode) return locale;
        }
        // The phone speaks something we don't offer: the base language.
        return const Locale('es');
      },
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
      // The glass ground behind every screen. go_router may build pages
      // without a transition (NoTransitionPage), which skips the theme's
      // GlassPageTransitionsBuilder: without this the clear scaffolds
      // would show black.
      builder: (context, child) {
        final page = GlassBackground(child: child ?? const SizedBox.shrink());
        return showDemoBanner
            ? Banner(
                message: AppLocalizations.of(context).demoBanner,
                location: BannerLocation.topEnd,
                child: page,
              )
            : page;
      },
    );
  }
}
