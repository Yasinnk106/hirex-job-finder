import 'package:flutter/foundation.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({AuthService? authService}) : _authService = authService ?? AuthService();

  final AuthService _authService;

  bool _isAuthenticated = false;
  bool _isLoading = false;
  String _userEmail = '';
  String _userName = 'HireX User';

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String get userEmail => _userEmail;
  String get userName => _userName;

  Future<bool> signIn({required String email, required String password}) async {
    _isLoading = true;
    notifyListeners();

    final success = await _authService.signIn(email: email, password: password);
    if (success) {
      _isAuthenticated = true;
      _userEmail = email.trim();
      _userName = _deriveUserName(_userEmail);
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    await _authService.signOut();
    _isAuthenticated = false;
    _userEmail = '';
    _userName = 'HireX User';

    _isLoading = false;
    notifyListeners();
  }

  String _deriveUserName(String email) {
    final value = email.split('@').first.trim();
    if (value.isEmpty) {
      return 'HireX User';
    }
    return value[0].toUpperCase() + value.substring(1);
  }
}
