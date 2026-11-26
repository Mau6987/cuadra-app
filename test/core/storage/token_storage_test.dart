import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moneymap_app/core/storage/token_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const secure = FlutterSecureStorage();

  test('BUG-053 the pair is saved in one key', () async {
    FlutterSecureStorage.setMockInitialValues({});
    final storage = SecureTokenStorage();

    await storage.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));

    final all = await secure.readAll();
    expect(all.keys, ['session_tokens']);
    final read = await storage.read();
    expect((read?.accessToken, read?.refreshToken), ('a1', 'r1'));
  });

  test('a session saved in the two old keys is kept and moved', () async {
    FlutterSecureStorage.setMockInitialValues({
      'access_token': 'a0',
      'refresh_token': 'r0',
    });
    final storage = SecureTokenStorage();

    final read = await storage.read();

    expect((read?.accessToken, read?.refreshToken), ('a0', 'r0'));
    expect((await secure.readAll()).keys, ['session_tokens']);
  });

  test('clear leaves nothing', () async {
    FlutterSecureStorage.setMockInitialValues({'access_token': 'a0'});
    final storage = SecureTokenStorage();
    await storage.save(const AuthTokens(accessToken: 'a1', refreshToken: 'r1'));

    await storage.clear();

    expect(await secure.readAll(), isEmpty);
    expect(await storage.read(), isNull);
  });
}
