import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _user;
  bool _isLoggedIn = false;

  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  void register({
    required String name,
    required String email,
    required String password,
  }) {
    _user = User(name: name, email: email);
    _isLoggedIn = true;
    notifyListeners();
  }

  void loginAsGuest() {
    _user = const User(name: 'Invitado', email: '');
    _isLoggedIn = true;
    notifyListeners();
  }

  void updateInterests(List<String> interests) {
    if (_user != null) {
      _user = _user!.copyWith(interests: interests);
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }
}
