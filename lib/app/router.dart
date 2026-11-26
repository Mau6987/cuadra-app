import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:moneymap_app/app/tabs_shell.dart';
import 'package:moneymap_app/app/widgets/glass.dart';
import 'package:moneymap_app/features/accounts/presentation/account_form_screen.dart';
import 'package:moneymap_app/features/accounts/presentation/accounts_screen.dart';
import 'package:moneymap_app/features/affordability/presentation/scenarios_screen.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_detail_screen.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_form_screen.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_screen.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_settings_screen.dart';
import 'package:moneymap_app/features/agenda/presentation/agenda_sync_screen.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_controller.dart';
import 'package:moneymap_app/features/auth/presentation/complete_profile_screen.dart';
import 'package:moneymap_app/features/auth/presentation/forgot_password_screen.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';
import 'package:moneymap_app/features/auth/presentation/new_password_screen.dart';
import 'package:moneymap_app/features/auth/presentation/password_reset_controller.dart';
import 'package:moneymap_app/features/auth/presentation/register_details_screen.dart';
import 'package:moneymap_app/features/auth/presentation/register_screen.dart';
import 'package:moneymap_app/features/auth/presentation/reset_check_email_screen.dart';
import 'package:moneymap_app/features/auth/presentation/sign_up_controller.dart';
import 'package:moneymap_app/features/auth/presentation/unlock_screen.dart';
import 'package:moneymap_app/features/auth/presentation/verify_email_screen.dart';
import 'package:moneymap_app/features/billing/presentation/plans_screen.dart';
import 'package:moneymap_app/features/budgets/presentation/budget_form_screen.dart';
import 'package:moneymap_app/features/budgets/presentation/budget_screen.dart';
import 'package:moneymap_app/features/budgets/presentation/budgets_screen.dart';
import 'package:moneymap_app/features/categories/domain/category.dart';
import 'package:moneymap_app/features/categories/presentation/categories_screen.dart';
import 'package:moneymap_app/features/forecast/presentation/forecast_screen.dart';
import 'package:moneymap_app/features/goals/presentation/goal_form_screen.dart';
import 'package:moneymap_app/features/goals/presentation/goal_screen.dart';
import 'package:moneymap_app/features/goals/presentation/goals_screen.dart';
import 'package:moneymap_app/features/map/presentation/map_screen.dart';
import 'package:moneymap_app/features/map/presentation/safe_to_spend_screen.dart';
import 'package:moneymap_app/features/menu/presentation/all_screens_screen.dart';
import 'package:moneymap_app/features/money_flow/presentation/money_flow_screen.dart';
import 'package:moneymap_app/features/money_story/presentation/money_story_screen.dart';
import 'package:moneymap_app/features/movements/presentation/movement_screen.dart';
import 'package:moneymap_app/features/movements/presentation/movements_screen.dart';
import 'package:moneymap_app/features/notifications/presentation/inbox_screen.dart';
import 'package:moneymap_app/features/notifications/presentation/notification_settings_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_accounts_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_card_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_controller.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_country_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_currency_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_expenses_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_gate_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_income_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_period_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_ready_screen.dart';
import 'package:moneymap_app/features/onboarding/presentation/onboarding_state.dart';
import 'package:moneymap_app/features/quick_add/presentation/quick_add_screen.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_form_screen.dart';
import 'package:moneymap_app/features/recurring/presentation/recurring_screen.dart';
import 'package:moneymap_app/features/settings/presentation/delete_account_screen.dart';
import 'package:moneymap_app/features/settings/presentation/money_settings_screen.dart';
import 'package:moneymap_app/features/settings/presentation/personalization_screen.dart';
import 'package:moneymap_app/features/settings/presentation/profile_screen.dart';
import 'package:moneymap_app/features/settings/presentation/settings_screen.dart';
import 'package:moneymap_app/features/status/presentation/not_found_screen.dart';
import 'package:moneymap_app/features/transfers/presentation/transfer_screen.dart';
import 'package:moneymap_app/features/voice/domain/voice_draft.dart';
import 'package:moneymap_app/features/voice/presentation/voice_screen.dart';

abstract final class AppRoutes {
  static const login = '/login';
  static const unlock = '/unlock';
  static const register = '/register';
  static const registerVerify = '/register/verify';
  static const registerDetails = '/register/details';
  static const registerCompleteProfile = '/register/complete-profile';
  static const forgotPassword = '/forgot-password';
  static const forgotPasswordCheck = '/forgot-password/check';
  static const forgotPasswordNew = '/forgot-password/new';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const safeToSpend = '/home/safe-to-spend';
  static const movements = '/movements';
  static const agenda = '/agenda';
  static const agendaNew = '/agenda/new';
  static const agendaSync = '/agenda/sync';
  static const agendaSettings = '/agenda/settings';
  static const goals = '/goals';
  static const scenarios = '/scenarios';
  static const quickAdd = '/quick-add';
  static const transfer = '/transfer';
  static const voice = '/voice';
  static const settings = '/settings';
  static const settingsProfile = '/settings/profile';
  static const settingsPersonalization = '/settings/personalization';
  static const settingsCategories = '/settings/categories';
  static const settingsMoney = '/settings/money';
  static const settingsNotifications = '/settings/notifications';
  static const settingsDeleteAccount = '/settings/delete-account';
  static const settingsPlans = '/settings/plans';
  static const notices = '/notices';
  static const accounts = '/accounts';
  static const accountsNew = '/accounts/new';
  static const plans = '/plans';
  static const budgets = '/budgets';
  static const moneyFlow = '/money-flow';
  static const forecast = '/forecast';
  static const allScreens = '/screens';
  static const moneyStory = '/money-story';
  static const recurringIncome = '/recurring/income';
  static const recurringExpenses = '/recurring/expenses';

  static String accountEdit(String id) => '$accounts/$id';

  static String recurring(CategoryType type) =>
      type == CategoryType.income ? recurringIncome : recurringExpenses;

  static String recurringNew(CategoryType type) => '${recurring(type)}/new';

  static String recurringEdit(CategoryType type, String id) =>
      '${recurring(type)}/$id';

  static String movement(String id) => '$movements/$id';

  static String agendaEvent(String id) => '$agenda/$id';

  static String agendaEventEdit(String id) => '$agenda/$id/edit';

  static const goalsNew = '/goals/new';

  static String goal(String id) => '$goals/$id';

  static String goalEdit(String id) => '$goals/$id/edit';

  static const budgetsNew = '/budgets/new';

  static String budget(String id) => '$budgets/$id';

  static String budgetEdit(String id) => '$budgets/$id/edit';

  static String onboardingStep(OnboardingStep step) =>
      '$onboarding/${step.name}';
}

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.login,
    // MM-182: a route that does not exist shows the 404, not go_router's page.
    errorBuilder: (context, state) =>
        const GlassBackground(child: NotFoundScreen()),
    routes: [
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          final email = state.uri.queryParameters['email'];
          // A new email rebuilds the screen so it gets prefilled (RF-2).
          return LoginScreen(key: ValueKey(email), initialEmail: email);
        },
      ),
      // Spec 008, RF-14 to RF-17.
      GoRoute(
        path: AppRoutes.unlock,
        builder: (context, state) => const UnlockScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      // Without a link sent there is nothing to verify, and without a
      // verified email "Tus datos" cannot create the account.
      GoRoute(
        path: AppRoutes.registerVerify,
        redirect: (context, state) =>
            ref.read(signUpControllerProvider).verification == null
            ? AppRoutes.register
            : null,
        builder: (context, state) => const VerifyEmailScreen(),
      ),
      // Spec 001, RF-7: only after Google gave a new person.
      GoRoute(
        path: AppRoutes.registerCompleteProfile,
        redirect: (context, state) =>
            ref.read(completeProfileControllerProvider).registration == null
            ? AppRoutes.login
            : null,
        builder: (context, state) => const CompleteProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.registerDetails,
        redirect: (context, state) =>
            ref.read(signUpControllerProvider).verification?.status ==
                EmailVerificationStatus.verified
            ? null
            : AppRoutes.registerVerify,
        builder: (context, state) => const RegisterDetailsScreen(),
      ),
      // Spec 009. Without a code asked there is nothing to type, and
      // without accepted digits (or a saved password) nothing to show.
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPasswordCheck,
        redirect: (context, state) =>
            ref.read(passwordResetControllerProvider).codeSent
            ? null
            : AppRoutes.forgotPassword,
        builder: (context, state) => const ResetCheckEmailScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPasswordNew,
        redirect: (context, state) {
          final reset = ref.read(passwordResetControllerProvider);
          return reset.codeAccepted || reset.done
              ? null
              : AppRoutes.forgotPassword;
        },
        builder: (context, state) => const NewPasswordScreen(),
      ),
      // Spec 007. The gate asks the API where to resume; a step opened
      // without it (a new session, a deep link) goes through the gate first.
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingGateScreen(),
        routes: [
          for (final step in OnboardingStep.values)
            GoRoute(
              path: step.name,
              redirect: (context, state) =>
                  ref.read(onboardingControllerProvider).countries.isEmpty
                  ? AppRoutes.onboarding
                  : null,
              builder: (context, state) => switch (step) {
                OnboardingStep.country => const OnboardingCountryScreen(),
                OnboardingStep.currency => const OnboardingCurrencyScreen(),
                OnboardingStep.accounts => const OnboardingAccountsScreen(),
                OnboardingStep.card => const OnboardingCardScreen(),
                OnboardingStep.period => const OnboardingPeriodScreen(),
                OnboardingStep.income => const OnboardingIncomeScreen(),
                OnboardingStep.expenses => const OnboardingExpensesScreen(),
                OnboardingStep.ready => const OnboardingReadyScreen(),
              },
            ),
        ],
      ),
      // The four tabs of the bar. Each keeps its own stack and place while
      // another is open; the back button of a tab goes to the Map before
      // leaving the app (MM-146).
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => TabsShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              // Spec 004: the Map is the main screen.
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const MapScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // Spec 002: the history and the detail of a movement (RF-6).
              GoRoute(
                path: AppRoutes.movements,
                builder: (context, state) => const MovementsScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (context, state) =>
                        MovementScreen(movementId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // Spec 012: Agenda tab (replaces Escenarios).
              GoRoute(
                path: AppRoutes.agenda,
                builder: (context, state) => const AgendaScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) => const AgendaFormScreen(),
                  ),
                  GoRoute(
                    path: 'sync',
                    builder: (context, state) => const AgendaSyncScreen(),
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const AgendaSettingsScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) => AgendaDetailScreen(
                      eventId: state.pathParameters['id']!,
                    ),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) => AgendaFormScreen(
                          eventId: state.pathParameters['id'],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              // Spec 005: the goals tab, a new goal, one goal and its edit.
              GoRoute(
                path: AppRoutes.goals,
                builder: (context, state) => const GoalsScreen(),
                routes: [
                  GoRoute(
                    path: 'new',
                    builder: (context, state) => const GoalFormScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (context, state) =>
                        GoalScreen(goalId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'edit',
                        builder: (context, state) =>
                            GoalFormScreen(goalId: state.pathParameters['id']),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      // "Escenarios": Can I Afford It? (spec 005, RF-10 to RF-18), now
      // reached from "Más".
      GoRoute(
        path: AppRoutes.scenarios,
        builder: (context, state) => const ScenariosScreen(),
      ),
      // Spec 003, RF-3: the breakdown of the currency the Map showed.
      GoRoute(
        path: AppRoutes.safeToSpend,
        builder: (context, state) => SafeToSpendScreen(
          currencyCode: state.uri.queryParameters['currency'],
        ),
      ),
      // Spec 002: the accounts, a new one and the edit of one.
      GoRoute(
        path: AppRoutes.accounts,
        builder: (context, state) => const AccountsScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const AccountFormScreen(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                AccountFormScreen(accountId: state.pathParameters['id']),
          ),
        ],
      ),
      // Backend spec 010: the Forecast of ?currency=, the Map's one.
      GoRoute(
        path: AppRoutes.forecast,
        builder: (context, state) =>
            ForecastScreen(currencyCode: state.uri.queryParameters['currency']),
      ),
      // MM-156: every screen in one list, from the Map's header.
      GoRoute(
        path: AppRoutes.allScreens,
        builder: (context, state) => const AllScreensScreen(),
      ),
      // Spec 004, RF-6 to RF-13, in the currency of ?currency= (RF-17).
      GoRoute(
        path: AppRoutes.moneyFlow,
        builder: (context, state) => MoneyFlowScreen(
          currencyCode: state.uri.queryParameters['currency'],
        ),
      ),
      // "Ajustes" with Perfil, Personalización and Categorías (MM-112).
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
        routes: [
          GoRoute(
            path: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: 'personalization',
            builder: (context, state) => const PersonalizationScreen(),
          ),
          GoRoute(
            path: 'categories',
            builder: (context, state) => const CategoriesScreen(),
          ),
          // Spec 002, RF-13 and RF-14; spec 003, RF-4.
          GoRoute(
            path: 'money',
            builder: (context, state) => const MoneySettingsScreen(),
          ),
          // Spec 006, RF-11 and RF-12.
          GoRoute(
            path: 'notifications',
            builder: (context, state) => const NotificationSettingsScreen(),
          ),
          // Spec 001 of the API, RF-28: the stores require it.
          GoRoute(
            path: 'delete-account',
            builder: (context, state) => const DeleteAccountScreen(),
          ),
          // Backend spec 011: the plans, side by side.
          GoRoute(
            path: 'plans',
            builder: (context, state) => const PlansScreen(),
          ),
        ],
      ),
      // Backend spec 009: the budgets, a new one, one budget and its edit.
      GoRoute(
        path: AppRoutes.budgets,
        builder: (context, state) => const BudgetsScreen(),
        routes: [
          GoRoute(
            path: 'new',
            builder: (context, state) => const BudgetFormScreen(),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                BudgetScreen(budgetId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) =>
                    BudgetFormScreen(budgetId: state.pathParameters['id']),
              ),
            ],
          ),
        ],
      ),
      // Backend spec 002, RF-29 to RF-31: the fixed incomes and expenses,
      // a new one and the edit of one.
      for (final (path, type) in [
        (AppRoutes.recurringIncome, CategoryType.income),
        (AppRoutes.recurringExpenses, CategoryType.expense),
      ])
        GoRoute(
          path: path,
          builder: (context, state) => RecurringScreen(type: type),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => RecurringFormScreen(type: type),
            ),
            GoRoute(
              path: ':id',
              builder: (context, state) => RecurringFormScreen(
                type: type,
                ruleId: state.pathParameters['id'],
              ),
            ),
          ],
        ),
      // Spec 006: the Money Story of the last closed month.
      GoRoute(
        path: AppRoutes.moneyStory,
        builder: (context, state) => const MoneyStoryScreen(),
      ),
      // Spec 002, RF-4: Quick Add, over whichever tab opened it.
      GoRoute(
        path: AppRoutes.quickAdd,
        // A dictation to correct comes as extra (spec 011).
        builder: (context, state) =>
            QuickAddScreen(draft: state.extra as VoiceDraft?),
      ),
      // Spec 011: a movement dictated or written in one phrase.
      GoRoute(
        path: AppRoutes.voice,
        builder: (context, state) =>
            VoiceScreen(listen: state.extra as bool? ?? false),
      ),
      // Spec 002, RF-7: between accounts of the same currency.
      GoRoute(
        path: AppRoutes.transfer,
        builder: (context, state) => const TransferScreen(),
      ),
      // Spec 006: the notices the API sent.
      GoRoute(
        path: AppRoutes.notices,
        builder: (context, state) => const InboxScreen(),
      ),
      // Plans live in Settings (MM-119); the old link still lands there.
      GoRoute(
        path: AppRoutes.plans,
        redirect: (context, state) => AppRoutes.settingsPlans,
      ),
    ],
  );
});
