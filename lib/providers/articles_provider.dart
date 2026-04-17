import 'package:flutter/foundation.dart';
import '../models/article.dart';
import '../data/demo_articles.dart';

class ArticlesProvider extends ChangeNotifier {
  List<Article> _articles = [];
  final Set<String> _bookmarkedIds = {};
  bool _isLoading = false;

  List<Article> get articles => _articles;
  bool get isLoading => _isLoading;
  Set<String> get bookmarkedIds => _bookmarkedIds;

  ArticlesProvider() {
    loadArticles();
  }

  void loadArticles() {
    _isLoading = true;
    notifyListeners();

    // Simulate network delay
    Future.delayed(const Duration(milliseconds: 800), () {
      _articles = List.from(demoArticles);
      _isLoading = false;
      notifyListeners();
    });
  }

  List<Article> getByCategory(String categoryId) {
    return _articles.where((a) => a.categoryId == categoryId).toList();
  }

  List<Article> getForYou(List<String> interests) {
    if (interests.isEmpty) return _articles;
    return _articles.where((a) => interests.contains(a.categoryId)).toList();
  }

  List<Article> getRelated(Article article) {
    return _articles
        .where((a) => a.categoryId == article.categoryId && a.id != article.id)
        .take(3)
        .toList();
  }

  Article? getById(String id) {
    try {
      return _articles.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  bool isBookmarked(String id) => _bookmarkedIds.contains(id);

  void toggleBookmark(String id) {
    if (_bookmarkedIds.contains(id)) {
      _bookmarkedIds.remove(id);
    } else {
      _bookmarkedIds.add(id);
    }
    notifyListeners();
  }

  Future<void> refresh() async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    _articles = List.from(demoArticles);
    _isLoading = false;
    notifyListeners();
  }
}
