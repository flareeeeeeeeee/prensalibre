import 'package:flutter_test/flutter_test.dart';
import 'package:prensa_libre_app/providers/preferences_provider.dart';

void main() {
  late PreferencesProvider provider;

  setUp(() {
    provider = PreferencesProvider();
  });

  group('PreferencesProvider', () {
    test('starts with no categories selected', () {
      expect(provider.selectedCategories.isEmpty, true);
    });

    test('toggleCategory adds category', () {
      provider.toggleCategory('deportes');
      expect(provider.isSelected('deportes'), true);
    });

    test('toggleCategory removes already selected category', () {
      provider.toggleCategory('deportes');
      provider.toggleCategory('deportes');
      expect(provider.isSelected('deportes'), false);
    });

    test('setCategories replaces all selections', () {
      provider.toggleCategory('deportes');
      provider.setCategories(['politica', 'economia']);

      expect(provider.isSelected('deportes'), false);
      expect(provider.isSelected('politica'), true);
      expect(provider.isSelected('economia'), true);
    });

    test('selectedCategoryList returns list', () {
      provider.toggleCategory('deportes');
      provider.toggleCategory('cultura');

      expect(provider.selectedCategoryList, containsAll(['deportes', 'cultura']));
    });

    test('fontSize starts at 16', () {
      expect(provider.fontSize, 16.0);
    });

    test('increaseFontSize increases by 2', () {
      provider.increaseFontSize();
      expect(provider.fontSize, 18.0);
    });

    test('decreaseFontSize decreases by 2', () {
      provider.decreaseFontSize();
      expect(provider.fontSize, 14.0);
    });

    test('fontSize does not exceed 24', () {
      for (var i = 0; i < 10; i++) {
        provider.increaseFontSize();
      }
      expect(provider.fontSize, 24.0);
    });

    test('fontSize does not go below 12', () {
      for (var i = 0; i < 10; i++) {
        provider.decreaseFontSize();
      }
      expect(provider.fontSize, 12.0);
    });

    test('resetFontSize returns to 16', () {
      provider.increaseFontSize();
      provider.increaseFontSize();
      provider.resetFontSize();
      expect(provider.fontSize, 16.0);
    });
  });
}
