---
module: Python
title: Premiers pas en Python
minutes: 30
---
# Premiers pas en Python

## 1. Présentation de la notion

Dans les chapitres précédents, vous avez appris à raisonner avec des algorithmes écrits en pseudo-code : variables, conditions, boucles, fonctions. Le pseudo-code est utile pour réfléchir, mais un ordinateur ne le comprend pas. Il faut le traduire dans un **langage de programmation**.

**Prérequis** : avoir lu les chapitres « Variables, types et opérateurs », « Les conditions » et « Les boucles ».

Dans ce chapitre, vous écrivez vos premiers vrais programmes en **Python**. Ce langage est réputé pour sa lisibilité : il ressemble beaucoup au pseudo-code que vous connaissez déjà. Vous verrez comment afficher du texte, mémoriser des valeurs, lire ce que tape l'utilisateur, prendre des décisions et répéter des actions.

Bonne nouvelle : vous pouvez pratiquer sur un téléphone Android, avec une application d'éditeur ou de terminal Python, ou sur n'importe quel ordinateur d'un cybercafé où Python est installé.

## 2. Définition simple

**Python** est un langage de programmation de haut niveau : il se lit presque comme de l'anglais simple. Un **programme** est un fichier texte contenant des instructions que l'**interpréteur** Python lit et exécute ligne par ligne, de haut en bas.

Quelques mots à connaître :
- **Variable** : un nom qui désigne une valeur gardée en mémoire.
- **Type** : la nature d'une valeur (entier, texte, etc.).
- **Instruction** : un ordre donné à l'ordinateur.
- **Indentation** : le décalage de début de ligne, obligatoire en Python pour marquer les blocs.

## 3. Explication approfondie

### Afficher et commenter

La fonction `print()` affiche un message. Un commentaire commence par `#` et est ignoré par Python.

```python
# Mon premier programme
print("Bonjour Bamako")
print("Total :", 2500, "FCFA")
```

Résultat attendu :
```
Bonjour Bamako
Total : 2500 FCFA
```

### Variables et types

En Python, on crée une variable en lui donnant une valeur avec `=`. Il n'y a pas de déclaration de type : Python le devine.

| Type | Nom Python | Exemple |
|---|---|---|
| Entier | `int` | `stock = 40` |
| Décimal | `float` | `taille = 1.75` |
| Texte | `str` | `nom = "Awa"` |
| Vrai/faux | `bool` | `ouvert = True` |

La fonction `type()` révèle le type d'une valeur :

```python
prix = 1500
print(type(prix))
```

Résultat : `<class 'int'>`

Les noms de variables s'écrivent en minuscules, sans espace ni accent de préférence : `prix_unitaire`, pas `Prix unitaire`.

### Opérateurs

| Opérateur | Rôle | Exemple | Résultat |
|---|---|---|---|
| `+` `-` `*` | opérations de base | `3 * 4` | `12` |
| `/` | division décimale | `7 / 2` | `3.5` |
| `//` | division entière | `7 // 2` | `3` |
| `%` | reste | `7 % 2` | `1` |
| `**` | puissance | `2 ** 3` | `8` |

Le texte aussi a des opérateurs : `"Ba" + "mako"` donne `"Bamako"`.

### Lire une saisie

La fonction `input()` demande une saisie et renvoie toujours un **texte**. Pour calculer, il faut convertir avec `int()` ou `float()`.

```python
nom = input("Votre nom : ")
age = int(input("Votre âge : "))
print("Bonjour", nom, "- dans 5 ans vous aurez", age + 5, "ans")
```

Si l'utilisateur tape `Moussa` puis `20`, le programme affiche : `Bonjour Moussa - dans 5 ans vous aurez 25 ans`.

Une erreur fréquente : oublier la conversion. `"20" + 5` provoque une erreur, car on ne peut pas additionner du texte et un nombre.

### Conditions

```python
solde = 3000
if solde >= 5000:
    print("Retrait possible")
elif solde > 0:
    print("Solde faible")
else:
    print("Compte vide")
```

Résultat : `Solde faible`. Remarquez les deux-points `:` et l'indentation de 4 espaces. Les comparateurs sont `==`, `!=`, `<`, `>`, `<=`, `>=`, et on combine avec `and`, `or`, `not`.

### Boucles

```python
for i in range(1, 4):
    print("Client numéro", i)

compteur = 3
while compteur > 0:
    print(compteur)
    compteur = compteur - 1
```

`range(1, 4)` produit 1, 2, 3 (la borne de fin est exclue). La boucle `while` affiche 3, 2, 1 puis s'arrête. Attention : si la condition ne devient jamais fausse, la boucle est infinie.

### Les chaînes de texte

Les f-strings insèrent des valeurs dans un texte :

```python
produit = "Savon"
quantite = 4
print(f"{produit} : {quantite} pièces")
```

Résultat : `Savon : 4 pièces`.

## 4. Pourquoi cette notion est-elle importante ?

Python est utilisé pour l'automatisation de tâches, l'analyse de données, les sites web et l'intelligence artificielle. Sa syntaxe simple permet de se concentrer sur la logique plutôt que sur les détails. Savoir lire et écrire ces premières instructions est la base de tout le reste de la formation : listes, fonctions, fichiers, objets.

Pour une personne qui veut automatiser les comptes d'une boutique ou créer un petit outil pour une coopérative, Python est un excellent premier choix.

## 5. Exemple concret de la vie quotidienne

Fanta tient une boutique de pagnes. Chaque soir, elle calcule la recette : nombre de pagnes vendus multiplié par le prix, moins la commission Orange Money. Au lieu de refaire le calcul à la main, elle écrit un petit programme qui lui demande les chiffres et affiche le résultat. Un calcul fait à la main peut contenir une erreur ; le programme, lui, applique toujours la même règle.

## 6. Schéma

Le schéma montre le cycle d'un programme simple : l'utilisateur saisit, Python convertit, calcule, puis affiche. Lisez-le de gauche à droite.

## 7. Exemple pratique

Programme de caisse : il calcule le montant à payer avec une remise de 10 % à partir de 10 000 FCFA.

```python
prix = int(input("Prix unitaire (FCFA) : "))
quantite = int(input("Quantité : "))
total = prix * quantite
if total >= 10000:
    total = total - total * 10 // 100
    print("Remise de 10 % appliquée")
print(f"À payer : {total} FCFA")
```

Avec 2500 et 5 : le total brut est 12500, la remise vaut 1250, le programme affiche `Remise de 10 % appliquée` puis `À payer : 11250 FCFA`.

## 8. Exercice d'application

Écrivez un programme qui demande une note sur 20 et affiche « Admis » si la note est au moins 10, « Rattrapage » si elle est entre 8 et 9, sinon « Ajourné ».

## 9. Quiz de compréhension

Passez maintenant le quiz affiché après la lecture. Avant de le commencer, revoyez trois points : `input()` renvoie toujours du texte, l'indentation délimite les blocs, et `range(a, b)` exclut `b`.

## 10. Correction expliquée

```python
note = float(input("Note sur 20 : "))
if note >= 10:
    print("Admis")
elif note >= 8:
    print("Rattrapage")
else:
    print("Ajourné")
```

On convertit d'abord la saisie avec `float()`. Les conditions sont testées dans l'ordre : si la note est 9, le premier test échoue, le second réussit et affiche « Rattrapage ». Le `elif` n'a pas besoin de vérifier « inférieur à 10 », car on y arrive seulement si le premier test a échoué.

## 11. Résumé

- Python exécute les instructions de haut en bas.
- `print()` affiche, `input()` lit du texte.
- Les types de base : `int`, `float`, `str`, `bool`.
- On convertit avec `int()`, `float()`, `str()`.
- `if / elif / else`, `for` et `while` reprennent la logique du pseudo-code.
- L'indentation fait partie de la syntaxe.

## 12. Évaluation finale

Réussissez le quiz avec au moins 60 % de bonnes réponses. Puis réfléchissez :
1. Pourquoi `input()` renvoie-t-il du texte et quelle conséquence cela a-t-il ?
2. Quelle différence faites-vous entre `/` et `//` ?
3. Quel petit calcul de votre quotidien pourriez-vous automatiser avec un programme ?
4. Que se passe-t-il si on oublie l'indentation après un `if` ?

=====DIAGRAM=====
flowchart LR
    A["Saisie input"] --> B["Conversion int ou float"]
    B --> C["Calcul"]
    C --> D{"Condition ?"}
    D -->|"oui"| E["Cas A"]
    D -->|"non"| F["Cas B"]
    E --> G["Affichage print"]
    F --> G
=====EXERCISE=====
title: Calculer la monnaie à rendre
-----STATEMENT-----
Un client achète des articles pour un montant `total` en FCFA et donne un montant `donne`. Écrivez un programme qui lit ces deux entiers et affiche la monnaie à rendre. Si la somme donnée est insuffisante, affichez « Somme insuffisante ».
-----SOLUTION-----
```python
total = int(input("Total : "))
donne = int(input("Somme donnée : "))
if donne >= total:
    print("Monnaie :", donne - total, "FCFA")
else:
    print("Somme insuffisante")
```

Avec total = 3750 et donne = 5000, le programme affiche `Monnaie : 1250 FCFA`. Avec donne = 3000, il affiche `Somme insuffisante`. Les deux saisies sont converties en entiers pour permettre la soustraction.
=====EXERCISE=====
title: Table de multiplication et somme
-----STATEMENT-----
Écrivez un programme qui demande un entier `n`, affiche la table de multiplication de `n` de 1 à 10, puis affiche la somme de tous les résultats.
-----SOLUTION-----
```python
n = int(input("n : "))
somme = 0
for i in range(1, 11):
    resultat = n * i
    print(f"{n} x {i} = {resultat}")
    somme = somme + resultat
print("Somme :", somme)
```

Avec n = 3, les lignes vont de `3 x 1 = 3` à `3 x 10 = 30` et la somme est 165. La variable `somme` démarre à 0 et accumule chaque résultat. `range(1, 11)` est nécessaire pour inclure 10.
=====QUIZ=====
Q: Que renvoie toujours la fonction input() ?
- Un entier
- Un nombre décimal
* Un texte
- Un booléen
E: input() renvoie toujours une chaîne de caractères ; il faut la convertir avec int() ou float() pour calculer.

Q: Quel est le résultat de 7 // 2 ?
- 3.5
* 3
- 1
- 4
E: L'opérateur // donne le quotient entier de la division, soit 3 ; 3.5 serait le résultat de 7 / 2.

Q: Que produit range(1, 4) ?
- 1, 2, 3, 4
- 0, 1, 2, 3
* 1, 2, 3
- 2, 3, 4
E: range exclut toujours la borne de fin, donc range(1, 4) donne 1, 2 et 3.

Q: À quoi sert l'indentation en Python ?
- Elle rend le code plus joli sans effet
* Elle délimite les blocs d'instructions
- Elle sert à écrire des commentaires
- Elle déclare le type des variables
E: En Python, l'indentation fait partie de la syntaxe : elle indique quelles lignes appartiennent à un if, un for ou un while.

Q: Quel symbole commence un commentaire ?
- //
- --
* #
- /*
E: En Python, tout ce qui suit # sur une ligne est ignoré par l'interpréteur.

Q: Que vaut 7 % 2 ?
- 3
- 0
- 3.5
* 1
E: L'opérateur % donne le reste de la division entière : 7 = 3 x 2 + 1.

Q: Que se passe-t-il avec "20" + 5 ?
* Une erreur de type, car on mélange texte et nombre
- Le résultat est 25
- Le résultat est "205"
- Le résultat est 20.5
E: Python refuse d'additionner une chaîne et un entier ; il faut convertir avec int("20") + 5 pour obtenir 25.
