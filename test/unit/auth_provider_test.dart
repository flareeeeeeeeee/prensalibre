import 'package:flutter_test/flutter_test.dart';
import 'package:prensa_libre_app/providers/auth_provider.dart';

void main() {
  late AuthProvider provider;

  setUp(() {
    provider = AuthProvider();
  });

  group('AuthProvider', () {
    test('starts logged out', () {
      expect(provider.isLoggedIn, false);
      expect(provider.user, null);
    });

    test('register logs in user with correct data', () {
      provider.register(
        name: 'Juan Pérez',
        email: 'juan@test.com',
        password: '123456',
      );

      expect(provider.isLoggedIn, true);
      expect(provider.user?.name, 'Juan Pérez');
      expect(provider.user?.email, 'juan@test.com');
    });

    test('loginAsGuest creates guest user', () {
      provider.loginAsGuest();

      expect(provider.isLoggedIn, true);
      expect(provider.user?.name, 'Invitado');
    });

    test('logout clears user', () {
      provider.register(
        name: 'Test',
        email: 'test@test.com',
        password: '123456',
      );
      provider.logout();

      expect(provider.isLoggedIn, false);
      expect(provider.user, null);
    });

    test('updateInterests updates user interests', () {
      provider.register(
        name: 'Test',
        email: 'test@test.com',
        password: '123456',
      );
      provider.updateInterests(['deportes', 'politica']);

      expect(provider.user?.interests, ['deportes', 'politica']);
    });

    test('updateInterests does nothing when not logged in', () {
      provider.updateInterests(['deportes']);
      expect(provider.user, null);
    });
  });
}
