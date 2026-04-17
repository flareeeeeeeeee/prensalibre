import 'package:flutter/foundation.dart';

class PreferencesProvider extends ChangeNotifier {
  final Set<String> _selectedCategories = {};
  double _fontSize = 16.0;

  Set<String> get selectedCategories => _selectedCategories;
  List<String> get selectedCategoryList => _selectedCategories.toList();
  double get fontSize => _fontSize;

  bool isSelected(String categoryId) => _selectedCategories.contains(categoryId);

  void toggleCategory(String categoryId) {
    if (_selectedCategories.contains(categoryId)) {
      _selectedCategories.remove(categoryId);
    } else {
      _selectedCategories.add(categoryId);
    }
    notifyListeners();
  }

  void setCategories(List<String> categories) {
    _selectedCategories.clear();
    _selectedCategories.addAll(categories);
    notifyListeners();
  }

  void increaseFontSize() {
    if (_fontSize < 24) {
      _fontSize += 2;
      notifyListeners();
    }
  }

  void decreaseFontSize() {
    if (_fontSize > 12) {
      _fontSize -= 2;
      notifyListeners();
    }
  }

  void resetFontSize() {
    _fontSize = 16.0;
    notifyListeners();
  }
}
