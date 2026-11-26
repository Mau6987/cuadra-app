import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/app/widgets/primary_button.dart';
import 'package:moneymap_app/app/widgets/retry_card.dart';
import 'package:moneymap_app/app/widgets/screen_header.dart';
import 'package:moneymap_app/core/api/api_exception.dart';
import 'package:moneymap_app/core/l10n/gen/app_localizations.dart';
import 'package:moneymap_app/features/accounts/presentation/account_error_text.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/inline_message.dart';
import 'package:moneymap_app/features/auth/presentation/widgets/labeled_field.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';
import 'package:moneymap_app/features/settings/data/profile_repository.dart';
import 'package:moneymap_app/features/settings/domain/profile.dart';
import 'package:moneymap_app/features/settings/presentation/settings_providers.dart';

final FutureProvider<List<Country>> _countriesProvider =
    FutureProvider.autoDispose<List<Country>>(
      (ref) => ref.watch(onboardingRepositoryProvider).countries(),
      retry: (retryCount, error) => null,
    );

/// "Perfil": names, how the app calls the user, country, city and
/// occupation; the email is read only. Saves only what changed (spec 001,
/// RF-10 and RF-11). The photo (RF-12) waits for the upload URL.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(profileProvider);
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            ScreenHeader(
              title: l10n.settingsProfile,
              backKey: const Key('profile_back'),
            ),
            const SizedBox(height: 16),
            switch (profile) {
              AsyncData(:final value) => _ProfileForm(profile: value),
              AsyncError(:final error) => RetryCard(
                message: accountErrorText(l10n, error),
                retryKey: const Key('profile_retry'),
                onRetry: () => ref.invalidate(profileProvider),
              ),
              _ => const LoadingBlock(),
            },
          ],
        ),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const _ProfileForm({required this.profile});

  final Profile profile;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late String _first = widget.profile.firstName;
  late String _last = widget.profile.lastName;
  late String _display = widget.profile.displayName;
  late String? _country = widget.profile.countryCode;
  late String _city = widget.profile.city ?? '';
  late Occupation? _occupation = widget.profile.occupation;
  bool _saving = false;
  String? _errorCode;

  Profile get _edited => Profile(
    email: widget.profile.email,
    firstName: _first,
    lastName: _last,
    displayName: _display,
    countryCode: _country,
    city: _city,
    occupation: _occupation,
  );

  bool get _valid => _first.trim().isNotEmpty && _last.trim().isNotEmpty;

  Future<void> _save() async {
    final changes = _edited.changesFrom(widget.profile);
    if (changes.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _saving = true;
      _errorCode = null;
    });
    try {
      await ref.read(profileRepositoryProvider).update(changes);
      ref.invalidate(profileProvider);
      if (mounted) Navigator.of(context).pop();
    } on ApiException catch (error) {
      if (mounted) {
        setState(() {
          _saving = false;
          _errorCode = error.code;
        });
      }
    }
  }

  Widget _text(
    String id,
    String label,
    String value,
    ValueChanged<String> onChanged, {
    int maxLength = 60,
    TextInputType? keyboard,
    String? error,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: LabeledField(
      label: label,
      child: TextFormField(
        key: Key('profile_$id'),
        initialValue: value,
        maxLength: maxLength,
        keyboardType: keyboard,
        onChanged: (v) => setState(() => onChanged(v)),
        decoration: InputDecoration(counterText: '', errorText: error),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final countries = ref.watch(_countriesProvider).value ?? const [];
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _text(
            'first_name',
            l10n.profileFirstName,
            _first,
            (v) => _first = v,
            error: _first.trim().isEmpty ? l10n.profileRequired : null,
          ),
          _text(
            'last_name',
            l10n.profileLastName,
            _last,
            (v) => _last = v,
            error: _last.trim().isEmpty ? l10n.profileRequired : null,
          ),
          _text(
            'display_name',
            l10n.profileDisplayName,
            _display,
            (v) => _display = v,
            maxLength: 120,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: LabeledField(
              label: l10n.profileEmail,
              child: TextFormField(
                key: const Key('profile_email'),
                initialValue: widget.profile.email,
                enabled: false,
              ),
            ),
          ),
          // BUG-015: no phone; the API stopped keeping it (migration 0013).
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: LabeledField(
              label: l10n.profileCountry,
              child: DropdownButtonFormField<String>(
                key: const Key('profile_country'),
                initialValue: countries.any((c) => c.code == _country)
                    ? _country
                    : null,
                isExpanded: true,
                items: [
                  for (final c in countries)
                    DropdownMenuItem(value: c.code, child: Text(c.name)),
                ],
                onChanged: (v) => setState(() => _country = v),
              ),
            ),
          ),
          _text(
            'city',
            l10n.profileCity,
            _city,
            (v) => _city = v,
            maxLength: 80,
          ),
          LabeledField(
            label: l10n.profileOccupation,
            child: DropdownButtonFormField<Occupation>(
              key: const Key('profile_occupation'),
              initialValue: _occupation,
              isExpanded: true,
              items: [
                for (final o in Occupation.values)
                  DropdownMenuItem(
                    value: o,
                    child: Text(occupationLabel(l10n, o)),
                  ),
              ],
              onChanged: (v) => setState(() => _occupation = v),
            ),
          ),
          if (_errorCode != null) ...[
            const SizedBox(height: 12),
            InlineMessage(accountErrorText(l10n, ApiException(_errorCode!))),
          ],
          const SizedBox(height: 18),
          PrimaryButton(
            label: l10n.profileSave,
            buttonKey: const Key('profile_save'),
            busy: _saving,
            onPressed: _valid && !_saving ? _save : null,
          ),
        ],
      ),
    );
  }
}

String occupationLabel(AppLocalizations l10n, Occupation occupation) =>
    switch (occupation) {
      Occupation.student => l10n.occupationStudent,
      Occupation.employee => l10n.occupationEmployee,
      Occupation.selfEmployed => l10n.occupationSelfEmployed,
      Occupation.entrepreneur => l10n.occupationEntrepreneur,
      Occupation.unemployed => l10n.occupationUnemployed,
      Occupation.retired => l10n.occupationRetired,
      Occupation.other => l10n.occupationOther,
    };
