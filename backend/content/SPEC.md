# Rédaction du contenu d'InfoMaster Academy — cahier des charges

Public : apprenants francophones (surtout au Mali / Afrique de l'Ouest), du débutant complet à l'avancé,
qui lisent sur **téléphone**. L'application est **éducative** : chaque chapitre doit réellement enseigner,
avec de la profondeur, des exemples concrets et des exercices corrigés. Pas de remplissage, pas de généralités.

## Où écrire
`backend/content/<slug>/_course.md` (déjà créé) puis un fichier par chapitre : `01-titre-court.md`, `02-...md`…
(numérotation sur 2 chiffres, l'ordre des fichiers = l'ordre des chapitres). Les chapitres d'un même module
doivent se suivre. Contrôle : `python3 backend/content/validate.py <slug>` (doit afficher 0 erreur) puis
`python3 backend/content/check_mermaid.py <slug>` (0 diagramme invalide).
Ne modifie aucun fichier hors de `backend/content/<slug>/`.

## Format d'un chapitre (strict)
```
---
module: Titre du module (identique pour tous les chapitres du module)
title: Titre du chapitre
minutes: 25
---
# Titre du chapitre

## 1. Présentation de la notion
...
## 12. Évaluation finale
...
=====DIAGRAM=====
flowchart LR
    A["Entrée"] --> B["Traitement"]
=====EXERCISE=====
title: Titre de l'exercice
-----STATEMENT-----
Énoncé en Markdown…
-----SOLUTION-----
Solution détaillée et expliquée en Markdown…
=====EXERCISE=====
title: Deuxième exercice
-----STATEMENT-----
…
-----SOLUTION-----
…
=====QUIZ=====
Q: Première question ?
- Mauvaise réponse
* Bonne réponse (une seule, marquée par « * »)
- Mauvaise réponse
- Mauvaise réponse
E: Explication de la bonne réponse (au moins une phrase complète).

Q: Deuxième question ?
...
```
- Les 12 titres d'étapes sont **obligatoires, exacts et dans cet ordre** :
  1. Présentation de la notion · 2. Définition simple · 3. Explication approfondie ·
  4. Pourquoi cette notion est-elle importante ? · 5. Exemple concret de la vie quotidienne · 6. Schéma ·
  7. Exemple pratique · 8. Exercice d'application · 9. Quiz de compréhension · 10. Correction expliquée ·
  11. Résumé · 12. Évaluation finale
- Écris `## 6. Schéma` avec une courte explication de lecture du schéma (le diagramme `=====DIAGRAM=====` est affiché
  par l'application sous le texte) ; si aucun diagramme ne convient, présente un schéma sous forme de tableau Markdown
  ou de bloc de texte, et laisse la section `=====DIAGRAM=====` absente.
- Étape 8 : énonce 1 exercice court dans le texte (le même type que ceux des blocs EXERCISE). Étape 9 : 2 à 3 phrases qui
  invitent à passer le quiz affiché après la lecture, et rappellent 2-3 points à revoir. Étape 10 : correction détaillée
  de l'exercice de l'étape 8. Étape 12 : consigne d'auto-évaluation (réussir le quiz à 60 % minimum) + 3-4 questions de
  réflexion ouvertes.
- **Longueur : 900 à 1 400 mots par chapitre** (minimum absolu 750), hors exercices et quiz. L'étape 3 est la plus longue
  (explication approfondie en plusieurs sous-parties `###`, listes, tableaux, exemples progressifs).
- 2 exercices (blocs EXERCISE) minimum, de difficulté croissante, avec solution complète. 6 à 8 questions de quiz, 4 options,
  la bonne réponse à une position variable, distracteurs plausibles.
- Markdown simple lisible sur téléphone : `###`, listes, **gras**, tableaux courts (3-4 colonnes max), blocs de code ``` avec
  langage. Pas de HTML, pas d'images, pas de liens externes.
- Diagramme Mermaid : simple et lisible sur petit écran (flowchart TD/LR, sequenceDiagram, stateDiagram-v2, erDiagram, mindmap…),
  10 nœuds maximum, **texte des nœuds toujours entre guillemets** : `A["Texte"]`, sans caractères spéciaux risqués.
  Pas de balises ``` autour du code Mermaid.

## Règles de qualité et de contenu
- Exactitude d'abord : n'écris que ce dont tu es sûr. Ni statistiques, ni dates précises, ni prix, ni versions de logiciels, ni
  citations que tu ne peux pas garantir. Pour tout ce qui change vite (versions, interfaces, tarifs), reste générique
  (« dans les versions récentes… »).
- Progression pédagogique : chaque chapitre s'appuie sur les précédents de la formation, définit chaque terme technique à sa
  première apparition, et va du simple au complexe. Annonce les prérequis au début.
- Exemples ancrés dans le quotidien local : téléphones Android, mobile money (Orange Money, Moov Money), boutiques et
  marchés, atelier de couture, école, coopérative, cybercafé, coupures d'électricité, connexion mobile limitée, montants en
  FCFA, noms maliens/ouest-africains pour les personnages fictifs. Sans clichés, avec précision.
- Aucun contenu offensif : la cybersécurité est enseignée **uniquement en mode défensif** (reconnaître, prévenir, réagir) ;
  aucune instruction d'attaque, d'intrusion, de contournement, de malware ou de fraude. Pas de conseil financier ni médical.
- Ton : clair, bienveillant, tutoiement évité → utilise le **vouvoiement** (« vous »). Phrases courtes. Français correct, accents.
- Texte 100 % original (pas de copie de manuels ou de sites). Pas de faux témoignages, pas de fausses statistiques.
- Les exemples de code doivent être corrects et exécutables ; indique le résultat attendu.
- Chaque chapitre est autonome mais renvoie, si utile, à d'autres chapitres par leur titre.

## Fichier `_course.md`
Déjà créé pour chaque formation (title, description, level, position). Ne pas le modifier.
