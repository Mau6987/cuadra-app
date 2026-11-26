import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/features/auth/domain/email_verification.dart';
import 'package:moneymap_app/features/auth/presentation/login_screen.dart';

import '../../../helpers/app_harness.dart';

void main() {
  late AppHarness app;
  setUp(() => app = AppHarness());
  tearDown(() => app.dispose());

  testWidgets(
    'BUG-001 a sign-up waiting for its link goes on after a relaunch',
    (tester) async {
      app.repository.checkStatus = EmailVerificationStatus.pending;
      app.pendingSignUp.verificationId = 'v1';

      await app.pump(tester);

      expect(find.byType(LoginScreen), findsNothing);
      expect(app.repository.checks, greaterThan(0));
    },
  );

  testWidgets('without a pending sign-up it stays on the login', (
    tester,
  ) async {
    await app.pump(tester);

    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
