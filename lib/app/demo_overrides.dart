import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:moneymap_app/core/storage/receipt_reminder_storage.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';
import 'package:moneymap_app/features/accounts/data/accounts_repository.dart';
import 'package:moneymap_app/features/accounts/data/demo_accounts_repository.dart';
import 'package:moneymap_app/features/affordability/data/affordability_repository.dart';
import 'package:moneymap_app/features/affordability/data/demo_affordability_repository.dart';
import 'package:moneymap_app/features/agenda/data/agenda_repository.dart';
import 'package:moneymap_app/features/agenda/data/demo_agenda_repository.dart';
import 'package:moneymap_app/features/auth/data/apple_identity.dart';
import 'package:moneymap_app/features/auth/data/auth_repository.dart';
import 'package:moneymap_app/features/auth/data/biometric_unlock.dart';
import 'package:moneymap_app/features/auth/data/demo_auth_repository.dart';
import 'package:moneymap_app/features/auth/data/demo_password_reset_repository.dart';
import 'package:moneymap_app/features/auth/data/google_identity.dart';
import 'package:moneymap_app/features/auth/data/password_reset_repository.dart';
import 'package:moneymap_app/features/auth/data/pending_sign_up_store.dart';
import 'package:moneymap_app/features/billing/data/plans_repository.dart';
import 'package:moneymap_app/features/budgets/data/budgets_repository.dart';
import 'package:moneymap_app/features/budgets/data/demo_budgets_repository.dart';
import 'package:moneymap_app/features/categories/data/categories_repository.dart';
import 'package:moneymap_app/features/forecast/data/forecast_repository.dart';
import 'package:moneymap_app/features/goals/data/demo_goals_repository.dart';
import 'package:moneymap_app/features/goals/data/goals_repository.dart';
import 'package:moneymap_app/features/map/data/map_repository.dart';
import 'package:moneymap_app/features/map/data/static_map_repository.dart';
import 'package:moneymap_app/features/money_flow/data/money_flow_repository.dart';
import 'package:moneymap_app/features/money_story/data/demo_money_story_repository.dart';
import 'package:moneymap_app/features/money_story/data/money_story_repository.dart';
import 'package:moneymap_app/features/movements/data/demo_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/goal_movements_repository.dart';
import 'package:moneymap_app/features/movements/data/movements_repository.dart';
import 'package:moneymap_app/features/notifications/data/inbox_repository.dart';
import 'package:moneymap_app/features/notifications/data/notification_settings_repository.dart';
import 'package:moneymap_app/features/onboarding/data/demo_onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/data/onboarding_repository.dart';
import 'package:moneymap_app/features/preferences/data/preferences_repository.dart';
import 'package:moneymap_app/features/quick_add/data/quick_add_repository.dart';
import 'package:moneymap_app/features/recurring/data/demo_recurring_repository.dart';
import 'package:moneymap_app/features/recurring/data/recurring_repository.dart';
import 'package:moneymap_app/features/settings/data/demo_money_settings_repository.dart';
import 'package:moneymap_app/features/settings/data/money_settings_repository.dart';
import 'package:moneymap_app/features/settings/data/profile_repository.dart';
import 'package:moneymap_app/features/transfers/data/transfers_repository.dart';
import 'package:moneymap_app/features/voice/data/voice_recorder.dart';
import 'package:moneymap_app/features/voice/data/voice_repository.dart';
import 'package:moneymap_app/features/what_if/data/what_if_repository.dart';

/// Swaps the API and secure storage for fakes so every run starts clean.
List<Override> demoOverrides() {
  final onboarding = DemoOnboardingRepository();
  final accounts = DemoAccountsRepository();
  final movements = DemoMovementsRepository();
  return [
    authRepositoryProvider.overrideWithValue(
      DemoAuthRepository(onSignedIn: onboarding.startSession),
    ),
    passwordResetRepositoryProvider.overrideWithValue(
      DemoPasswordResetRepository(),
    ),
    googleIdentityProvider.overrideWithValue(const DemoGoogleIdentity()),
    appleIdentityProvider.overrideWithValue(const DemoAppleIdentity()),
    tokenStorageProvider.overrideWithValue(InMemoryTokenStorage()),
    // Each demo run starts without a session, so there is nothing to unlock.
    pendingSignUpStoreProvider.overrideWithValue(InMemoryPendingSignUpStore()),
    unlockStoreProvider.overrideWithValue(InMemoryUnlockStore()),
    receiptReminderStorageProvider.overrideWithValue(
      InMemoryReceiptReminderStorage(),
    ),
    onboardingRepositoryProvider.overrideWithValue(onboarding),
    accountsRepositoryProvider.overrideWithValue(accounts),
    moneySettingsRepositoryProvider.overrideWithValue(
      DemoMoneySettingsRepository(accounts),
    ),
    categoriesRepositoryProvider.overrideWithValue(DemoCategoriesRepository()),
    // The Map uses the API by default (MM-184); the demo keeps the mockup's.
    mapRepositoryProvider.overrideWithValue(const StaticMapRepository()),
    // What Quick Add registers shows up in the demo history, newest first.
    quickAddRepositoryProvider.overrideWithValue(
      DemoQuickAddRepository(
        onRegistered: (id, transaction) => movements.rows.insert(0, {
          ...transaction.toJson(),
          'id': id,
          'currency': transaction.amount.currency,
          'transfer_account_id': null,
        }),
      ),
    ),
    voiceRepositoryProvider.overrideWithValue(DemoVoiceRepository()),
    voiceRecorderProvider.overrideWithValue(DemoVoiceRecorder()),
    transfersRepositoryProvider.overrideWithValue(DemoTransfersRepository()),
    recurringRepositoryProvider.overrideWithValue(DemoRecurringRepository()),
    movementsRepositoryProvider.overrideWithValue(movements),
    goalMovementsRepositoryProvider.overrideWithValue(
      DemoGoalMovementsRepository(),
    ),
    goalsRepositoryProvider.overrideWithValue(DemoGoalsRepository()),
    agendaRepositoryProvider.overrideWithValue(DemoAgendaRepository()),
    budgetsRepositoryProvider.overrideWithValue(DemoBudgetsRepository()),
    plansRepositoryProvider.overrideWithValue(DemoPlansRepository()),
    moneyFlowRepositoryProvider.overrideWithValue(
      const DemoMoneyFlowRepository(),
    ),
    affordabilityRepositoryProvider.overrideWithValue(
      const DemoAffordabilityRepository(),
    ),
    forecastRepositoryProvider.overrideWithValue(
      const DemoForecastRepository(),
    ),
    whatIfRepositoryProvider.overrideWithValue(const DemoWhatIfRepository()),
    moneyStoryRepositoryProvider.overrideWithValue(
      const DemoMoneyStoryRepository(),
    ),
    preferencesRepositoryProvider.overrideWithValue(
      InMemoryPreferencesRepository(),
    ),
    profileRepositoryProvider.overrideWithValue(DemoProfileRepository()),
    inboxRepositoryProvider.overrideWithValue(DemoInboxRepository()),
    notificationSettingsRepositoryProvider.overrideWithValue(
      DemoNotificationSettingsRepository(),
    ),
  ];
}
