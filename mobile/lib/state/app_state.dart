import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api.dart';

class AuthState extends ChangeNotifier {
  AuthState(this.api);
  final Api api;
  Map<String, dynamic>? user;

  bool get loggedIn => user != null;

  /// Vrai tant que l'on vérifie une session enregistrée (affiche un écran de chargement).
  bool booting = true;

  Future<void> bootstrap() async {
    try {
      if (api.hasSession) await refreshUser();
    } catch (_) {
      // on retombe sur l'écran de connexion
    } finally {
      booting = false;
      notifyListeners();
    }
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
          e.status == null
              ? 'Le serveur ne répond pas. Réessayez dans une minute.'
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
