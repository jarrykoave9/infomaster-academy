# InfoMaster Academy — Architecture technique

## Vue d'ensemble

```
┌────────────────────┐   HTTPS/JSON    ┌──────────────────────┐   SQL/TLS   ┌────────────────────┐
│ Flutter (Android,  │ ──────────────► │ FastAPI (Python)     │ ──────────► │ PostgreSQL         │
│ iOS, desktop)      │ ◄────────────── │ - JWT Supabase       │             │ (Supabase)         │
│ Material 3, fl_chart│                │ - rôles, rate limit  │             │ RLS + contraintes  │
└────────┬───────────┘                 │ - proxy OpenAI       │             └────────────────────┘
         │ auth (email/mdp)            └──────────┬───────────┘
         ▼                                        │ HTTPS (clé côté serveur uniquement)
┌────────────────────┐                            ▼
│ Supabase Auth      │                     ┌─────────────┐
└────────────────────┘                     │ OpenAI API  │
                                           └─────────────┘
```

## Décisions clés

| Sujet | Choix | Raison |
|---|---|---|
| Authentification | Supabase Auth ; le backend **vérifie** le JWT (HS256, secret serveur) | Pas de mots de passe stockés par notre code |
| Accès données | SQLAlchemy 2 (async) + requêtes paramétrées | Protection contre l'injection SQL |
| Clés secrètes | `.env` côté serveur uniquement (OpenAI, JWT secret, DB) | Jamais dans l'app mobile |
| Sécurité DB | RLS activée sur toutes les tables utilisateur | Défense en profondeur |
| Rôles | `learner`, `instructor`, `admin` dans `users.role` | Contenu modifiable seulement par admin/instructor |
| Limitation | `slowapi` (par IP / utilisateur) ; quota plus strict pour l'IA | Coût et abus |
| Contenu | Stocké en base (Markdown + blocs Mermaid), chargé par seed | Évolutif sans republier l'app |
| Statistiques | Calculées à partir des vraies données utilisateur uniquement | Aucune donnée fictive |

## Arborescence

```
infomaster-academy/
├── README.md
├── .env.example
├── docs/ARCHITECTURE.md
├── database/
│   ├── migrations/001_schema.sql, 002_security.sql
│   └── seed/003_content.sql
├── backend/
│   ├── requirements.txt
│   └── app/ (main, config, db, security, deps, schemas, routers/*)
└── mobile/
    ├── pubspec.yaml
    └── lib/ (core, models, services, providers, screens, widgets)
```

## Endpoints (préfixe `/api/v1`)

- Auth : `POST /auth/register`, `POST /auth/login`, `GET /auth/me`
- Cours : `GET /courses`, `GET /courses/{id}`, `GET /courses/{id}/modules`, `GET /modules/{id}/lessons`, `GET /lessons/{id}`
- Progression : `GET /progress`, `PUT /progress/lessons/{id}`, `GET /progress/resume`
- Exercices/Quiz : `GET /lessons/{id}/quiz`, `POST /quizzes/{id}/submit`, `GET /quizzes/results`
- Favoris : `GET/PUT/DELETE /favorites/{course_id}`
- Statistiques : `GET /stats/overview`, `GET /stats/by-course`, `GET /stats/results-curve`
- Assistant IA : `POST /ai/chat`, `POST /ai/quiz`, `POST /ai/correct`
- Santé : `GET /health`

Documentation interactive : `/docs` (Swagger) et `/redoc`.

## Contenu pédagogique

Chaque leçon suit les 12 étapes demandées (présentation → évaluation finale),
stockées dans `lessons.content_md` (Markdown) avec un champ `diagram_mermaid` optionnel.
Les 12 modules existent dans le seed ; le chapitre pilote du Module 1 est rédigé
intégralement, les autres chapitres sont à compléter progressivement (aucun faux contenu :
un chapitre non rédigé est marqué `status = 'draft'` et n'est pas exposé aux apprenants).

## Éthique cybersécurité

Les exercices du module 6 sont défensifs et simulés (reconnaissance d'hameçonnage sur
exemples fictifs, évaluation de mots de passe, bonnes pratiques). Aucune technique
d'attaque sur des systèmes réels n'est enseignée ; le prompt système de l'assistant IA
applique la même règle.
