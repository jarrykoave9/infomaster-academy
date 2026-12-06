class AppConfig {
  /// Adresse de l'API. Se règle au lancement :
  /// flutter run --dart-define=API_BASE=https://api.exemple.com/api/v1
  /// (émulateur Android → machine hôte : http://10.0.2.2:8000/api/v1)
  static const apiBase = String.fromEnvironment(
    'API_BASE',
    defaultValue: 'https://infomaster-api.onrender.com/api/v1',
  );
}
