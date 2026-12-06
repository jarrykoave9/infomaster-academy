# InfoMaster Academy

Application d'apprentissage de l'informatique (Android en priorité, iOS et ordinateur) :
Flutter + FastAPI + PostgreSQL/Supabase + OpenAI. Architecture détaillée : [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## État actuel (honnête)

| Élément | État |
|---|---|
| Schéma SQL, contraintes, index, RLS | Écrit |
| Backend FastAPI (auth, cours, progression, quiz, favoris, stats, IA, limitation de débit) | Écrit |
| Frontend Flutter (connexion, accueil, formations, chapitre avec reprise, quiz, assistant IA, stats avec fl_chart, profil, paramètres, thème clair/sombre) | Écrit |
| Contenu pédagogique | **1 chapitre rédigé** (Module 1 : « Qu'est-ce que l'informatique ? ») avec exercice et quiz. Les 11 autres formations existent mais restent en brouillon (invisibles) tant que leurs chapitres ne sont pas écrits |
| Vidéos, certificat PDF, examens finaux, tableau d'administration du contenu | **À faire** |
| Tests automatisés, exécution réelle de l'app | **Non exécuté** : le code n'a pas pu être lancé dans l'environnement de création ; prévoyez une première session de test et de corrections |

## Prérequis

- Python 3.11+, Flutter 3.24+ (Dart 3.4+), Android Studio (SDK Android)
- Un projet [Supabase](https://supabase.com) (gratuit au départ)
- Une clé [OpenAI](https://platform.openai.com) (pour l'assistant ; le reste fonctionne sans)

## 1. Base de données

Dans Supabase → SQL Editor, exécutez dans l'ordre :

1. `database/migrations/001_schema.sql`
2. `database/migrations/002_security.sql`
3. `database/seed/003_content.sql`

Pour créer un administrateur : inscrivez-vous dans l'app, puis
`update users set role = 'admin' where email = 'votre@email';`

## 2. Backend

```bash
cd backend
python -m venv .venv && source .venv/bin/activate      # Windows : .venv\Scripts\activate
pip install -r requirements.txt
cp ../.env.example .env                                  # puis remplissez les valeurs
uvicorn app.main:app --reload --port 8000
```

Documentation interactive : <http://localhost:8000/docs>

## 3. Application Flutter

Le dépôt contient `lib/` et `pubspec.yaml`. Générez les dossiers de plateformes une fois :

```bash
cd mobile
flutter create --org com.infomaster --project-name infomaster_academy --platforms=android,ios,windows,linux,macos .
flutter pub get
```

Android : dans `android/app/src/main/AndroidManifest.xml`, vérifiez la présence de
`<uses-permission android:name="android.permission.INTERNET"/>` et, **pour les tests en HTTP local
uniquement**, ajoutez `android:usesCleartextTraffic="true"` sur `<application>` (à retirer en production, qui doit utiliser HTTPS).

Lancement (émulateur Android, API sur la machine hôte) :

```bash
flutter run --dart-define=API_BASE=http://10.0.2.2:8000/api/v1
```

## 4. Générer l'APK Android

```bash
cd mobile
flutter build apk --release --dart-define=API_BASE=https://VOTRE-API/api/v1
# Résultat : build/app/outputs/flutter-apk/app-release.apk
```

Pour publier sur le Play Store : créez une clé de signature (`keytool`), configurez
`android/key.properties`, puis `flutter build appbundle --release ...`.

## Règles de gamification

+10 points par chapitre terminé (première fois), +20 par quiz réussi (première réussite).
Niveaux : débutant < 200 points ≤ intermédiaire < 800 points ≤ avancé.
Certificat délivré quand tous les chapitres publiés d'une formation sont terminés.

## Sécurité en bref

Jetons Supabase vérifiés côté serveur (signature, expiration, audience) · requêtes SQL paramétrées ·
RLS sur toutes les tables · bonnes réponses des quiz jamais envoyées avant correction · clés (OpenAI, JWT)
uniquement dans `.env` côté serveur · limitation de débit (stricte sur l'IA) · erreurs journalisées sans fuite de détails ·
cybersécurité enseignée en mode défensif et simulé uniquement. Pensez aussi à activer les sauvegardes
automatiques Supabase (Database → Backups) et à servir l'API en HTTPS.

## Ajouter du contenu

Insérez des lignes dans `modules`, `lessons` (`content_md` en Markdown, `diagram_mermaid` optionnel),
`exercises`, `quizzes`, `quiz_questions`, puis passez la leçon et la formation en `status = 'published'`.
Chaque chapitre doit suivre la structure en 12 étapes (voir le chapitre pilote dans `003_content.sql`).
