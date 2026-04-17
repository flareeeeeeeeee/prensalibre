import 'package:flutter_test/flutter_test.dart';
import 'package:prensa_libre_app/providers/paywall_provider.dart';

void main() {
  late PaywallProvider provider;

  setUp(() {
    provider = PaywallProvider();
  });

  group('PaywallProvider', () {
    test('starts with 0 articles read', () {
      expect(provider.articlesRead, 0);
      expect(provider.isPaywallActive, false);
    });

    test('increments article count', () {
      provider.recordArticleRead();
      expect(provider.articlesRead, 1);
      provider.recordArticleRead();
      expect(provider.articlesRead, 2);
    });

    test('activates paywall at 5 articles', () {
      for (var i = 0; i < 5; i++) {
        provider.recordArticleRead();
      }
      expect(provider.articlesRead, 5);
      expect(provider.isPaywallActive, true);
    });

    test('does not activate paywall before 5 articles', () {
      for (var i = 0; i < 4; i++) {
        provider.recordArticleRead();
      }
      expect(provider.isPaywallActive, false);
    });

    test('bypass disables paywall', () {
      for (var i = 0; i < 5; i++) {
        provider.recordArticleRead();
      }
      expect(provider.isPaywallActive, true);

      provider.bypassPaywall();
      expect(provider.isPaywallActive, false);
      expect(provider.bypassed, true);
    });

    test('remaining count is correct', () {
      expect(provider.remaining, 5);
      provider.recordArticleRead();
      expect(provider.remaining, 4);
      for (var i = 0; i < 10; i++) {
        provider.recordArticleRead();
      }
      expect(provider.remaining, 0);
    });

    test('reset restores initial state', () {
      for (var i = 0; i < 5; i++) {
        provider.recordArticleRead();
      }
      provider.bypassPaywall();
      provider.reset();

      expect(provider.articlesRead, 0);
      expect(provider.bypassed, false);
      expect(provider.isPaywallActive, false);
    });
  });
}
