import 'package:flutter/foundation.dart';

import '../models/app_user.dart';

/// DEMO authentication. Accounts live in memory and vanish on app restart.
/// Real login (Express + MongoDB + JWT + bcrypt) is planned, not built.
class AuthProvider extends ChangeNotifier {
  AuthProvider() {
    // A ready-made account so you can demo quickly after a restart.
    _users.add(
      const AppUser(
        name: 'Demo Gamer',
        email: 'demo@topupcenter.com',
        password: 'demo123',
      ),
    );
  }

  final List<AppUser> _users = [];
  AppUser? _currentUser;

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  /// Returns null on success, or an error message to show the user.
  String? register({
    required String name,
    required String email,
    required String password,
  }) {
    final cleanEmail = email.trim().toLowerCase();
    if (_users.any((u) => u.email == cleanEmail)) {
      return 'An account with this email already exists.';
    }
    final user = AppUser(
      name: name.trim(),
      email: cleanEmail,
      password: password,
    );
    _users.add(user);
    _currentUser = user; // log the new user in straight away
    notifyListeners();
    return null;
  }

  /// Returns null on success, or an error message to show the user.
  String? login({required String email, required String password}) {
    final cleanEmail = email.trim().toLowerCase();
    final matches = _users.where(
      (u) => u.email == cleanEmail && u.password == password,
    );
    if (matches.isEmpty) return 'Wrong email or password.';
    _currentUser = matches.first;
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
