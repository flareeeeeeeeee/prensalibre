import 'package:flutter/foundation.dart';
import '../utils/constants.dart';

class PaywallProvider extends ChangeNotifier {
  int _articlesRead = 0;
  bool _bypassed = false;

  int get articlesRead => _articlesRead;
  int get freeLimit => AppConstants.freeArticleLimit;
  bool get isPaywallActive =>
      _articlesRead >= AppConstants.freeArticleLimit && !_bypassed;
  bool get bypassed => _bypassed;
  int get remaining =>
      (AppConstants.freeArticleLimit - _articlesRead).clamp(0, AppConstants.freeArticleLimit);

  void recordArticleRead() {
    _articlesRead++;
    notifyListeners();
  }

  void bypassPaywall() {
    _bypassed = true;
    notifyListeners();
  }

  void reset() {
    _articlesRead = 0;
    _bypassed = false;
    notifyListeners();
  }
}
