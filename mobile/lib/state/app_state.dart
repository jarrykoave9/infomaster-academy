import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api.dart';

class AuthState extends ChangeNotifier {
  AuthState(this.api);
  final Api api;
  Map<String, dynamic>? user;

  bool get loggedIn => user != null;

  Future<void> bootstrap() async {
    if (!api.hasSession) return;
    await refreshUser();
  }

  Future<void> refreshUser({bool throwOnError = false}) async {
    try {
      user = Map<String, dynamic>.from(await api.get('/auth/me') as Map);
    } on ApiException catch (e) {
      if (e.status == 401) {
        await api.clear();
        user = null;
      }
      if (throwOnError) {
        notifyListeners();
        throw ApiException(
          e.status == null || e.status! >= 500
              ? 'Le serveur n\'arrive pas à lire votre profil (erreur ${e.status ?? "réseau"}). Réessayez dans une minute.'
              : e.message,
          e.status,
        );
      }
    }
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    await api.login(email, password);
    await refreshUser(throwOnError: true);
  }

  Future<void> logout() async {
    await api.clear();
    user = null;
    notifyListeners();
  }
}

class ThemeState extends ChangeNotifier {
  ThemeMode mode = ThemeMode.system;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    mode = switch (p.getString('theme')) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> set(ThemeMode m) async {
    mode = m;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString('theme', m.name);
  }
}
