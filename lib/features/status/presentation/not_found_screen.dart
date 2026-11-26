import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/status_view.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';

/// A route that does not exist (MM-182), e.g. an old link or a
/// notification for a screen that moved: "Error 404" and back to the Map.
class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: StatusView(
          icon: Icons.wrong_location_outlined,
          label: l10n.statusNotFoundCode,
          title: l10n.statusNotFoundTitle,
          body: l10n.statusNotFoundBody,
          action: PrimaryButton(
            buttonKey: const Key('not_found_home'),
            label: l10n.statusNotFoundHome,
            onPressed: () => context.go(AppRoutes.home),
          ),
        ),
      ),
    );
  }
}
