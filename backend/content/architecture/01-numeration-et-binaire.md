---
module: Représentation de l'information
title: Systèmes de numération et binaire
minutes: 30
---
# Systèmes de numération et binaire

## 1. Présentation de la notion

Quand Awa compte les billets de sa recette au marché, elle utilise dix chiffres : 0, 1, 2, 3, 4, 5, 6, 7, 8 et 9. Cette façon de compter nous semble naturelle. Pourtant, votre téléphone, lui, ne connaît que **deux** symboles : 0 et 1. Tout ce qu'il stocke ou affiche (un message, une photo, un transfert Orange Money) est finalement écrit avec ces deux seuls symboles.

Ce chapitre ouvre la formation. Il n'exige aucun prérequis, sinon savoir faire des additions et des multiplications simples. Vous allez comprendre ce qu'est un **système de numération**, pourquoi l'ordinateur utilise le **binaire**, et comment convertir un nombre de l'un à l'autre.

## 2. Définition simple

- Un **système de numération** est une règle pour écrire les nombres avec un nombre limité de symboles.
- La **base** est le nombre de symboles disponibles. En base 10 (décimal), il y en a dix. En base 2 (binaire), il y en a deux.
- Un **bit** (de l'anglais *binary digit*, « chiffre binaire ») est un seul chiffre binaire : 0 ou 1.
- Un **octet** est un groupe de 8 bits. Nous y reviendrons au chapitre « Unités de mesure et codage des caractères ».

## 3. Explication approfondie

### La position donne la valeur
Dans le nombre 253, le chiffre 2 ne vaut pas « deux » : il vaut deux centaines. Chaque position a un **poids**, qui est une puissance de la base :

| Position | Centaines | Dizaines | Unités |
|---|---|---|---|
| Poids | 10² = 100 | 10¹ = 10 | 10⁰ = 1 |
| Chiffre | 2 | 5 | 3 |

Donc 253 = 2 × 100 + 5 × 10 + 3 × 1. C'est la **numération de position**.

### Le même principe en base 2
En binaire, les poids ne sont plus des puissances de 10 mais des puissances de 2 : 1, 2, 4, 8, 16, 32, 64, 128…

| Poids | 8 | 4 | 2 | 1 |
|---|---|---|---|---|
| Bit | 1 | 0 | 1 | 1 |

Le nombre binaire 1011 vaut 1 × 8 + 0 × 4 + 1 × 2 + 1 × 1 = **11**. Pour éviter la confusion, on note parfois la base en indice : 1011₂ = 11₁₀. Sans indice, 101 pourrait être « cent un » ou « cinq ».

### Convertir du binaire vers le décimal
Méthode : écrire les poids au-dessus des bits, puis additionner les poids placés sur un 1.

Exemple avec 1101 0110 (on regroupe par 4 pour lire facilement) :

| Poids | 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
|---|---|---|---|---|---|---|---|---|
| Bit | 1 | 1 | 0 | 1 | 0 | 1 | 1 | 0 |

Somme : 128 + 64 + 16 + 4 + 2 = **214**.

### Convertir du décimal vers le binaire
Méthode des divisions successives par 2 : on divise le nombre par 2, on note le reste (0 ou 1), puis on recommence avec le quotient jusqu'à obtenir 0. On lit les restes **de bas en haut**.

Convertissons 25 :

| Division | Quotient | Reste |
|---|---|---|
| 25 ÷ 2 | 12 | 1 |
| 12 ÷ 2 | 6 | 0 |
| 6 ÷ 2 | 3 | 0 |
| 3 ÷ 2 | 1 | 1 |
| 1 ÷ 2 | 0 | 1 |

En lisant les restes de bas en haut : 11001. Vérification : 16 + 8 + 1 = 25. Correct.

### Combien de valeurs avec n bits ?
Avec 1 bit, on a 2 valeurs. Avec 2 bits : 00, 01, 10, 11, soit 4 valeurs. À chaque bit ajouté, le nombre de combinaisons double. Avec **n bits**, on obtient 2ⁿ valeurs :

| Bits | Valeurs possibles | Plus grand nombre |
|---|---|---|
| 4 | 16 | 15 |
| 8 | 256 | 255 |
| 16 | 65 536 | 65 535 |

Un octet (8 bits) représente donc les nombres de 0 à 255.

### Addition en binaire
Les règles sont simples : 0+0=0, 0+1=1, 1+0=1, et 1+1=10 (on écrit 0 et on retient 1). Exemple : 0110 + 0011.

```
  0110   (6)
+ 0011   (3)
  ----
  1001   (9)
```

## 4. Pourquoi cette notion est-elle importante ?

Un circuit électronique distingue très facilement deux états : le courant passe ou ne passe pas, une tension haute ou basse. Distinguer dix niveaux différents serait fragile : une petite perturbation, comme une coupure d'électricité ou de la chaleur, ferait confondre un 6 et un 7. Avec deux états, la fiabilité est excellente. C'est pourquoi tout ordinateur, du téléphone Android bon marché au gros serveur, calcule en binaire.

Comprendre le binaire vous aide aussi à saisir les capacités (pourquoi une valeur maximale de 255 ?), les adresses réseau, les couleurs des images et les limites des mémoires que nous verrons plus loin.

## 5. Exemple concret de la vie quotidienne

Pensez à un tableau de huit ampoules dans une boutique : chaque ampoule est allumée (1) ou éteinte (0). Moussa, le commerçant, décide d'un code : l'ampoule de droite vaut 1, la suivante 2, puis 4, 8, 16, 32, 64 et 128. S'il allume les ampoules valant 64, 4 et 1, il signale le nombre 64 + 4 + 1 = 69, soit 01000101. Avec ses huit ampoules, il peut afficher n'importe quel nombre de 0 à 255, par exemple le numéro d'un casier de rangement.

## 6. Schéma

Le schéma montre le chemin de la conversion d'un nombre binaire vers un nombre décimal : on écrit les poids, on repère les bits à 1, puis on additionne leurs poids. Lisez-le de gauche à droite.

## 7. Exemple pratique

Fanta veut ranger 45 articles dans un système à 6 bits. Peut-elle écrire 45 en binaire ?

1. Le plus grand poids avec 6 bits est 32. Or 45 ≥ 32, donc le bit 32 vaut 1. Reste 45 − 32 = 13.
2. Poids 16 : 13 < 16, donc 0.
3. Poids 8 : 13 ≥ 8, donc 1. Reste 5.
4. Poids 4 : 5 ≥ 4, donc 1. Reste 1.
5. Poids 2 : 1 < 2, donc 0.
6. Poids 1 : 1 ≥ 1, donc 1. Reste 0.

Résultat : 101101. Vérification : 32 + 8 + 4 + 1 = 45. Oui, 6 bits suffisent, car 2⁶ = 64 valeurs (de 0 à 63).

## 8. Exercice d'application

Convertissez 37 en binaire sur 8 bits, puis convertissez 00101010 en décimal.

## 9. Quiz de compréhension

Vous avez lu les notions essentielles. Passez maintenant le quiz affiché après la lecture. Avant de commencer, revoyez trois points : la valeur d'un chiffre dépend de sa position, les poids binaires sont des puissances de 2, et n bits donnent 2ⁿ valeurs.

## 10. Correction expliquée

**Partie 1 : 37 en binaire.** Divisions successives : 37 ÷ 2 = 18 reste 1 ; 18 ÷ 2 = 9 reste 0 ; 9 ÷ 2 = 4 reste 1 ; 4 ÷ 2 = 2 reste 0 ; 2 ÷ 2 = 1 reste 0 ; 1 ÷ 2 = 0 reste 1. En lisant de bas en haut : 100101. Sur 8 bits, on complète par des zéros à gauche : **00100101**. Vérification : 32 + 4 + 1 = 37.

**Partie 2 : 00101010.** Les bits à 1 sont aux poids 32, 8 et 2. Somme : 32 + 8 + 2 = **42**.

## 11. Résumé

- Un système de numération utilise une base ; le décimal est en base 10, le binaire en base 2.
- La valeur d'un chiffre dépend de sa position, selon des puissances de la base.
- Un bit vaut 0 ou 1 ; un octet regroupe 8 bits et représente 256 valeurs (0 à 255).
- Binaire vers décimal : additionner les poids des bits à 1.
- Décimal vers binaire : divisions successives par 2, restes lus de bas en haut.
- L'ordinateur utilise le binaire car deux états sont faciles et fiables à distinguer électriquement.

## 12. Évaluation finale

Réussissez le quiz avec au moins 60 % de bonnes réponses avant de passer au chapitre suivant. Puis réfléchissez :

1. Pourquoi un circuit électronique préfère-t-il deux états plutôt que dix ?
2. Combien de valeurs peut-on représenter avec 10 bits, et comment le retrouvez-vous ?
3. Comment expliqueriez-vous à un ami la différence entre 101 en décimal et 101 en binaire ?
4. Où, autour de vous, voyez-vous un système à deux états (interrupteur, feu, etc.) ?

=====DIAGRAM=====
flowchart LR
    A["Nombre binaire 1011"] --> B["Écrire les poids 8 4 2 1"]
    B --> C["Repérer les bits à 1"]
    C --> D["Additionner 8 + 2 + 1"]
    D --> E["Résultat décimal 11"]
=====EXERCISE=====
title: Binaire vers décimal
-----STATEMENT-----
Convertissez en décimal les nombres binaires suivants : a) 1010 ; b) 11111 ; c) 10000001.
-----SOLUTION-----
a) 1010 : poids 8 et 2 sont à 1, donc 8 + 2 = **10**.

b) 11111 : poids 16, 8, 4, 2, 1, donc 16 + 8 + 4 + 2 + 1 = **31**. On remarque que 31 = 2⁵ − 1.

c) 10000001 : poids 128 et 1, donc 128 + 1 = **129**.
=====EXERCISE=====
title: Décimal vers binaire et addition
-----STATEMENT-----
a) Convertissez 100 en binaire par divisions successives. b) Additionnez en binaire 1011 et 0110, puis vérifiez le résultat en décimal.
-----SOLUTION-----
a) 100 ÷ 2 = 50 reste 0 ; 50 ÷ 2 = 25 reste 0 ; 25 ÷ 2 = 12 reste 1 ; 12 ÷ 2 = 6 reste 0 ; 6 ÷ 2 = 3 reste 0 ; 3 ÷ 2 = 1 reste 1 ; 1 ÷ 2 = 0 reste 1. Lecture de bas en haut : **1100100**. Vérification : 64 + 32 + 4 = 100.

b) On additionne colonne par colonne en partant de la droite : 1+0=1 ; 1+1=10, on écrit 0 et on retient 1 ; 0+1+retenue 1=10, on écrit 0 et on retient 1 ; 1+0+retenue 1=10, on écrit 0 et on retient 1, qui devient le bit de gauche. Résultat : **10001**. Vérification : 11 + 6 = 17, et 10001 = 16 + 1 = 17.
=====QUIZ=====
Q: Combien de symboles différents utilise le système binaire ?
- Dix
* Deux
- Huit
- Seize
E: Le binaire est en base 2 : il n'utilise que les symboles 0 et 1.

Q: Que vaut le nombre binaire 1001 en décimal ?
- 7
- 10
* 9
- 11
E: Les poids sont 8, 4, 2, 1. Les bits à 1 sont 8 et 1, donc 8 + 1 = 9.

Q: Combien de valeurs différentes peut-on représenter avec un octet (8 bits) ?
- 8
- 128
* 256
- 1 000
E: Chaque bit double le nombre de combinaisons : 2⁸ = 256 valeurs, de 0 à 255.

Q: Dans la méthode des divisions par 2, comment lit-on le nombre binaire obtenu ?
* Les restes, de bas en haut
- Les quotients, de haut en bas
- Les restes, de haut en bas
- Seulement le dernier reste
E: Le premier reste obtenu est le bit de poids le plus faible : on lit donc les restes en remontant, du dernier au premier.

Q: Pourquoi les ordinateurs utilisent-ils le binaire ?
- Parce que les humains ne savent pas compter en décimal
- Parce que le binaire est plus court à écrire
- Parce que le décimal est interdit
* Parce que deux états électriques sont simples et fiables à distinguer
E: Un circuit distingue facilement courant présent ou absent. Cela rend le binaire robuste face aux perturbations.

Q: Que donne 1 + 1 en binaire ?
- 2
- 11
* 10
- 0
E: Le chiffre 2 n'existe pas en binaire. 1 + 1 s'écrit 10 : on écrit 0 et on retient 1.

Q: Quel est le plus grand nombre représentable avec 4 bits ?
- 16
- 8
- 14
* 15
E: Avec 4 bits on a 16 valeurs, de 0 à 15. Le plus grand nombre est donc 1111, soit 15.
