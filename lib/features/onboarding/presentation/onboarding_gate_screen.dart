import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/router.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/widgets/onboarding_widgets.dart';

/// Where every session lands after login or register: asks the API how far
/// the onboarding got and opens that step (RF-10), or the Map when it is
/// done (RF-1).
class OnboardingGateScreen extends ConsumerStatefulWidget {
  const OnboardingGateScreen({super.key});

  @override
  ConsumerState<OnboardingGateScreen> createState() =>
      _OnboardingGateScreenState();
}

class _OnboardingGateScreenState extends ConsumerState<OnboardingGateScreen> {
  String? _errorCode;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  Future<void> _start() async {
    setState(() => _errorCode = null);
    try {
      final step = await ref
          .read(onboardingControllerProvider.notifier)
          .start();
      if (!mounted) return;
      context.go(
        step == null ? AppRoutes.home : AppRoutes.onboardingStep(step),
      );
    } on ApiException catch (error) {
      if (mounted) setState(() => _errorCode = error.code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final code = _errorCode;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: code == null
              ? const CircularProgressIndicator()
              : Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        l10n.onboardingLoadError,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        onboardingErrorText(l10n, code),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      PrimaryButton(
                        buttonKey: const Key('onboarding_retry'),
                        label: l10n.onboardingRetry,
                        onPressed: _start,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}
