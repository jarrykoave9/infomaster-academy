---
module: Logique et algorithmique
title: Qu'est-ce qu'un algorithme ?
minutes: 25
---
# Qu'est-ce qu'un algorithme ?

## 1. Présentation de la notion
Avant d'écrire la moindre ligne de code, un programmeur réfléchit. Il décide **quelles étapes** suivre pour résoudre un problème. Cette suite d'étapes s'appelle un **algorithme**.

Vous utilisez déjà des algorithmes sans le savoir. Quand Awa prépare le thé, elle suit toujours le même ordre : faire bouillir l'eau, ajouter le thé, sucrer, verser. Quand Moussa rend la monnaie à un client de sa boutique, il suit aussi une méthode précise.

**Prérequis :** aucun. Ce chapitre ouvre le module « Logique et algorithmique », qui prépare tout le reste de la formation.

## 2. Définition simple
Un **algorithme** est une suite finie d'instructions claires et ordonnées qui permet de résoudre un problème ou d'atteindre un résultat.

Trois mots comptent :
- **finie** : l'algorithme se termine un jour ;
- **claire** : chaque instruction n'a qu'un seul sens ;
- **ordonnée** : l'ordre des instructions change le résultat.

Un **programme** est un algorithme écrit dans un langage compris par l'ordinateur (Python, Java, C...). Le **pseudo-code** est un algorithme écrit en français structuré, sans les règles strictes d'un vrai langage.

## 3. Explication approfondie
### Les trois étapes de tout algorithme
Un algorithme suit presque toujours le même schéma :
1. **Entrées** : les données dont on part (par exemple deux nombres).
2. **Traitement** : les calculs et décisions effectués.
3. **Sorties** : le résultat fourni (par exemple la somme).

### Les qualités d'un bon algorithme
- **Correct** : il donne le bon résultat dans tous les cas prévus.
- **Précis** : aucune instruction vague comme « ajouter un peu de sucre ».
- **Fini** : il s'arrête. Un algorithme qui tourne sans fin est un défaut.
- **Efficace** : il n'utilise pas plus d'étapes que nécessaire.

### Le pseudo-code
Dans cette formation, nous écrivons les algorithmes en pseudo-code français. Voici sa structure de base :

```
ALGORITHME NomDeLAlgorithme
VARIABLES
    ... (les données utilisées)
DEBUT
    ... (les instructions)
FIN
```

Les instructions de base sont :

| Instruction | Rôle |
|---|---|
| LIRE x | demander une valeur à l'utilisateur |
| ECRIRE "texte" | afficher un message ou un résultat |
| x ← 5 | ranger la valeur 5 dans x (affectation) |

Le symbole **←** se lit « reçoit ». Écrire `total ← prix1 + prix2` signifie : calculer la somme puis la ranger dans `total`.

### Un premier algorithme complet
Problème : calculer le prix total de deux articles achetés au marché.

```
ALGORITHME PrixTotal
VARIABLES
    prix1, prix2, total : ENTIER
DEBUT
    ECRIRE "Prix du premier article (FCFA) ?"
    LIRE prix1
    ECRIRE "Prix du second article (FCFA) ?"
    LIRE prix2
    total ← prix1 + prix2
    ECRIRE "Total à payer : ", total, " FCFA"
FIN
```

Si l'utilisateur saisit 1500 puis 2500, l'écran affiche : `Total à payer : 4000 FCFA`.

### Les organigrammes
Un **organigramme** (ou logigramme) dessine l'algorithme avec des formes :
- un ovale pour le début et la fin ;
- un parallélogramme pour lire ou écrire ;
- un rectangle pour un calcul ;
- un losange pour une question (oui/non).

Les flèches indiquent l'ordre d'exécution. Dessiner avant de coder aide à repérer les erreurs de raisonnement.

### La trace d'exécution
Pour vérifier un algorithme, on le « fait tourner à la main » avec un exemple, et on note la valeur des variables à chaque ligne. C'est la **trace**.

| Ligne | prix1 | prix2 | total |
|---|---|---|---|
| LIRE prix1 | 1500 | ? | ? |
| LIRE prix2 | 1500 | 2500 | ? |
| total ← ... | 1500 | 2500 | 4000 |

Le point d'interrogation signifie « pas encore de valeur ». Cette habitude vous servira dans tous les chapitres suivants.

### Les erreurs fréquentes
- Oublier une étape (par exemple lire `prix2` avant de l'additionner).
- Utiliser une variable qui n'a jamais reçu de valeur.
- Mélanger l'ordre : calculer le total **avant** de lire les prix donne un résultat faux.

## 4. Pourquoi cette notion est-elle importante ?
Un ordinateur est très rapide mais ne comprend rien tout seul : il exécute exactement ce qu'on lui demande. Si votre raisonnement est faux, le programme sera faux, quel que soit le langage choisi.

Savoir écrire un algorithme permet de :
- **réfléchir avant de coder**, donc gagner du temps ;
- **changer de langage** facilement, car la logique reste la même ;
- **expliquer** sa solution à d'autres personnes ;
- **trouver les erreurs** plus vite.

Un bon programmeur passe souvent plus de temps à penser qu'à taper.

## 5. Exemple concret de la vie quotidienne
Prenons le **retrait d'argent par Orange Money** chez un agent :
1. Vous donnez votre numéro et le montant.
2. Le système vérifie que votre solde couvre le montant et les frais.
3. Si oui, il demande votre code secret.
4. Si le code est bon, l'agent remet l'argent et votre solde diminue.
5. Sinon, l'opération est refusée.

C'est un algorithme : des entrées (numéro, montant, code), des décisions, des sorties (argent remis ou refus). Chaque étape a un ordre et un sens précis. Si le système payait avant de vérifier le solde, ce serait une grave erreur.

## 6. Schéma
Le schéma ci-dessous montre l'organigramme de l'algorithme `PrixTotal`. Lisez-le de haut en bas, en suivant les flèches : on part du début, on lit les deux prix, on calcule le total, on l'affiche, puis on termine.

## 7. Exemple pratique
Problème : une couturière, Mariam, veut calculer le coût d'une robe. Le tissu coûte 3500 FCFA le mètre, il en faut 2, et la façon coûte 5000 FCFA.

```
ALGORITHME CoutRobe
VARIABLES
    prixMetre, nbMetres, facon, cout : ENTIER
DEBUT
    prixMetre ← 3500
    nbMetres ← 2
    facon ← 5000
    cout ← prixMetre * nbMetres + facon
    ECRIRE "Coût de la robe : ", cout, " FCFA"
FIN
```

Trace :

| Instruction | prixMetre | nbMetres | facon | cout |
|---|---|---|---|---|
| après les trois affectations | 3500 | 2 | 5000 | ? |
| cout ← ... | 3500 | 2 | 5000 | 12000 |

Affichage : `Coût de la robe : 12000 FCFA`. Remarquez que la multiplication est faite avant l'addition, comme en mathématiques.

## 8. Exercice d'application
Écrivez en pseudo-code un algorithme qui lit le prix d'un sac de riz et le nombre de sacs achetés par une coopérative, puis affiche le montant total. Faites ensuite la trace avec 18000 FCFA et 3 sacs.

## 9. Quiz de compréhension
Vous pouvez maintenant passer le quiz affiché après la lecture. Avant de commencer, revoyez ces points : un algorithme est **fini et ordonné**, il se décompose en **entrées, traitement, sorties**, et le symbole **←** signifie « reçoit ». Prenez votre temps pour chaque question.

## 10. Correction expliquée
```
ALGORITHME TotalRiz
VARIABLES
    prix, nombre, total : ENTIER
DEBUT
    ECRIRE "Prix d'un sac (FCFA) ?"
    LIRE prix
    ECRIRE "Nombre de sacs ?"
    LIRE nombre
    total ← prix * nombre
    ECRIRE "Montant total : ", total, " FCFA"
FIN
```

Trace avec 18000 et 3 :

| Instruction | prix | nombre | total |
|---|---|---|---|
| LIRE prix | 18000 | ? | ? |
| LIRE nombre | 18000 | 3 | ? |
| total ← prix * nombre | 18000 | 3 | 54000 |

Le résultat affiché est `Montant total : 54000 FCFA`. L'ordre est essentiel : le calcul vient après les deux lectures.

## 11. Résumé
- Un algorithme est une suite **finie, claire et ordonnée** d'instructions.
- Il suit le schéma **entrées, traitement, sorties**.
- Le **pseudo-code** décrit un algorithme en français structuré ; l'**organigramme** le dessine.
- LIRE, ECRIRE et ← sont les instructions de base.
- La **trace d'exécution** permet de vérifier un algorithme à la main.
- Penser avant de coder évite beaucoup d'erreurs.

## 12. Évaluation finale
Réussissez le quiz avec **60 % minimum** de bonnes réponses. Si ce n'est pas le cas, relisez les parties 3 et 7, puis recommencez.

Questions de réflexion :
1. Décrivez en étapes numérotées un algorithme de la vie courante (acheter du crédit téléphonique, par exemple).
2. Pourquoi l'ordre des instructions est-il si important ?
3. Que se passerait-il si un algorithme n'était pas fini ?
4. Dans votre travail ou vos études, quelle tâche répétitive pourrait être décrite par un algorithme ?
=====DIAGRAM=====
flowchart TD
    A(["Début"]) --> B["Lire prix1"]
    B --> C["Lire prix2"]
    C --> D["total reçoit prix1 + prix2"]
    D --> E["Écrire total"]
    E --> F(["Fin"])
=====EXERCISE=====
title: Moyenne de deux notes
-----STATEMENT-----
Écrivez un algorithme en pseudo-code qui lit deux notes sur 20 d'un élève de l'école de Kalaban Coura, puis affiche leur moyenne. Faites la trace avec les notes 12 et 15.
-----SOLUTION-----
```
ALGORITHME Moyenne
VARIABLES
    note1, note2, moyenne : REEL
DEBUT
    LIRE note1
    LIRE note2
    moyenne ← (note1 + note2) / 2
    ECRIRE "Moyenne : ", moyenne
FIN
```

Les parenthèses sont indispensables : sans elles, seule `note2` serait divisée par 2.

Trace : après les lectures, note1 = 12 et note2 = 15. Puis moyenne = (12 + 15) / 2 = 13,5. L'écran affiche `Moyenne : 13.5`.
=====EXERCISE=====
title: Monnaie à rendre
-----STATEMENT-----
Un client de la boutique d'Oumar paie avec un billet de 5000 FCFA. Écrivez un algorithme qui lit le prix total des achats, calcule la monnaie à rendre et l'affiche. Faites la trace pour des achats de 3250 FCFA. Quel défaut possède cet algorithme si les achats dépassent 5000 FCFA ?
-----SOLUTION-----
```
ALGORITHME Monnaie
VARIABLES
    achats, monnaie : ENTIER
DEBUT
    ECRIRE "Total des achats (FCFA) ?"
    LIRE achats
    monnaie ← 5000 - achats
    ECRIRE "Monnaie à rendre : ", monnaie, " FCFA"
FIN
```

Trace avec 3250 : achats = 3250, puis monnaie = 5000 - 3250 = 1750. Affichage : `Monnaie à rendre : 1750 FCFA`.

Défaut : si les achats valent 6000, la monnaie devient -1000, ce qui n'a pas de sens. L'algorithme ne vérifie pas ce cas. Il faudra une **condition**, étudiée dans le chapitre « Les conditions ».
=====QUIZ=====
Q: Qu'est-ce qu'un algorithme ?
- Un langage de programmation comme Python
* Une suite finie d'instructions claires et ordonnées pour résoudre un problème
- Un logiciel installé sur le téléphone
- Un composant électronique de l'ordinateur
E: Un algorithme est une méthode de résolution, indépendante de tout langage ou matériel.

Q: Quelles sont les trois parties d'un algorithme ?
- Début, milieu, fin
* Entrées, traitement, sorties
- Variables, boucles, fonctions
- Lecture, mémoire, écran
E: Un algorithme reçoit des données en entrée, les traite, puis fournit un résultat en sortie.

Q: Que signifie le symbole ← dans le pseudo-code ?
- L'égalité mathématique
- Une comparaison entre deux valeurs
- Un retour au début de l'algorithme
* L'affectation : la variable de gauche reçoit la valeur de droite
E: Le symbole ← range dans la variable à gauche le résultat de l'expression à droite.

Q: Quel est le rôle d'une trace d'exécution ?
* Suivre la valeur des variables ligne par ligne pour vérifier l'algorithme
- Accélérer le programme
- Traduire le pseudo-code en Python
- Sauvegarder le programme sur le disque
E: La trace est un tableau fait à la main qui montre comment les variables évoluent pendant l'exécution.

Q: Quelle forme représente une décision (question oui/non) dans un organigramme ?
- Le rectangle
- L'ovale
* Le losange
- Le parallélogramme
E: Le losange pose une question et possède deux sorties, oui et non.

Q: Pourquoi un algorithme doit-il être fini ?
- Pour occuper moins de mémoire
- Pour être plus joli
* Pour qu'il s'arrête un jour et fournisse un résultat
- Pour fonctionner sans électricité
E: Un algorithme qui ne s'arrête jamais ne produit aucun résultat utilisable.

Q: Après les instructions prix1 ← 200 puis prix2 ← 300 puis total ← prix1 + prix2, quelle est la valeur de total ?
- 200
- 300
* 500
- 5000
E: On additionne les valeurs contenues dans prix1 et prix2 : 200 + 300 = 500.
