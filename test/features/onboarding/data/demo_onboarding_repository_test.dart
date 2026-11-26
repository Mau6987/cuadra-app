import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/money/money.dart';
import 'package:moneymap_app/features/auth/data/demo_auth_repository.dart';
import 'package:moneymap_app/features/auth/domain/login_request.dart';
import 'package:moneymap_app/features/onboarding/data/demo_onboarding_repository.dart';
import 'package:moneymap_app/features/onboarding/domain/onboarding_models.dart';

void main() {
  late DemoOnboardingRepository onboarding;
  late DemoAuthRepository auth;

  setUp(() {
    onboarding = DemoOnboardingRepository(latency: Duration.zero);
    auth = DemoAuthRepository(
      latency: Duration.zero,
      onSignedIn: onboarding.startSession,
    );
  });

  Money bob(String amount) => Money(Decimal.parse(amount), 'BOB');

  test('a returning user already finished the onboarding', () async {
    await auth.login(
      const LoginRequest(email: 'ana@demo.com', password: 'secreta123'),
    );

    expect((await onboarding.status()).completed, isTrue);
  });

  test('nuevo@demo.com resumes an unfinished onboarding', () async {
    await auth.login(
      const LoginRequest(email: 'nuevo@demo.com', password: 'secreta123'),
    );

    final status = await onboarding.status();
    expect(status.completed, isFalse);
    expect(status.mainCurrency, isNull);
  });

  test('the summary adds up what was saved', () async {
    onboarding.startSession(isNew: true);
    await onboarding.saveMainCurrency('BOB');
    await onboarding.createAccount(
      NewAccount.cash(name: 'Efectivo', openingBalance: bob('2500')),
    );
    final categories = await onboarding.categories();
    String id(String key) =>
        categories.firstWhere((c) => c.templateKey == key).id;
    await onboarding.createRecurringRule(
      NewRecurringRule(
        categoryId: id(CategoryKeys.salary),
        amount: bob('3000'),
        description: 'Salario',
      ),
    );
    await onboarding.createRecurringRule(
      NewRecurringRule(
        categoryId: id(CategoryKeys.housing),
        amount: bob('700'),
        description: 'Alquiler',
      ),
    );

    final summary = await onboarding.complete(decimals: 2);

    expect(summary.income, bob('3000'));
    expect(summary.committed, bob('700'));
    expect(summary.safeToSpend, bob('1800'));
    expect((await onboarding.status()).completed, isTrue);
  });

  test('categories can be filtered by type', () async {
    final income = await onboarding.categories(type: 'income');

    expect(income.map((c) => c.type).toSet(), {'income'});
  });
}
