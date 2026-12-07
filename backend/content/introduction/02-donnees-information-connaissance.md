---
module: Comprendre l'informatique
title: Données, information et connaissance
minutes: 25
---
# Données, information et connaissance

## 1. Présentation de la notion

Prérequis : avoir lu le chapitre « Qu'est-ce que l'informatique ? ». Vous y avez vu que l'informatique traite l'information. Mais qu'est-ce que l'information exactement ? Et en quoi diffère-t-elle d'une simple donnée ?

Ces trois mots, **donnée**, **information** et **connaissance**, sont souvent mélangés dans la conversation. En informatique, ils ont pourtant des sens différents, et les distinguer vous aidera à comprendre tout le reste de la formation.

Vous verrez aussi comment une machine représente ces données avec seulement deux symboles, 0 et 1, et ce que sont un bit et un octet.

## 2. Définition simple

- Une **donnée** est un élément brut, sans explication : un nombre, un mot, une image, un son. Par exemple : « 15 000 ».
- Une **information** est une donnée à laquelle on ajoute un sens, un contexte. Par exemple : « Le tissu coûte 15 000 FCFA ».
- Une **connaissance** est ce que vous comprenez et retenez après avoir utilisé des informations. Par exemple : « Ce tissu est plus cher au marché central qu'au quartier, donc je vais l'acheter au quartier ».

En résumé : la donnée est la matière première, l'information est la donnée expliquée, la connaissance est l'information comprise et utilisée.

## 3. Explication approfondie

### De la donnée à la connaissance : une échelle

On peut voir ces notions comme les marches d'un escalier.

| Niveau | Question | Exemple |
|---|---|---|
| Donnée | Quoi, sans contexte ? | 38 |
| Information | Que signifie cette donnée ? | La température d'Aminata est de 38 degrés |
| Connaissance | Que faire de cette information ? | Une température de 38 est élevée : il vaut mieux consulter un professionnel de santé |

Ce dernier exemple ne remplace pas un avis médical : il sert seulement à illustrer le passage de l'information à la connaissance.

### Les types de données

Un ordinateur manipule plusieurs types de données :

- **Texte** : un nom, une phrase, un message.
- **Nombres** : un prix, un âge, une quantité.
- **Images** : une photo, un logo.
- **Sons** : un message vocal, une chanson.
- **Vidéos** : une suite d'images accompagnée de son.

Pour une machine, tout cela est finalement transformé en nombres.

### Le codage binaire : seulement 0 et 1

Un ordinateur est construit avec des composants électroniques qui ont deux états : le courant passe, ou il ne passe pas. On note ces deux états **1** et **0**. C'est le **système binaire**.

- Un **bit** (de l'anglais « binary digit ») est la plus petite unité d'information : il vaut 0 ou 1.
- Un **octet** est un groupe de 8 bits.

Avec un octet, on peut représenter 256 valeurs différentes, par exemple une lettre de l'alphabet ou un petit nombre.

Voici un exemple : en suivant un tableau de codage appelé **ASCII**, la lettre « A » est représentée par le nombre 65, qui s'écrit en binaire 01000001. Retenez l'idée : un texte devient une suite de nombres, puis une suite de 0 et de 1.

### Les unités de mesure

Pour mesurer la quantité de données, on utilise des multiples de l'octet :

| Unité | Symbole | Ordre de grandeur |
|---|---|---|
| Kilooctet | Ko | un court texte |
| Mégaoctet | Mo | une photo ou une chanson |
| Gigaoctet | Go | des films, des applications |
| Téraoctet | To | un grand disque dur |

Chaque unité est environ mille fois plus grande que la précédente. Lorsque vous achetez un forfait Internet de quelques Go, vous achetez une quantité de données à échanger. Une vidéo consomme beaucoup plus de données qu'un message texte.

### Le rôle des données dans un système

Les données se trouvent à trois endroits :

1. **À l'entrée** : ce que l'utilisateur fournit.
2. **En mémoire de travail** : ce que la machine utilise pendant qu'elle traite.
3. **En stockage** : ce que la machine garde durablement.

### Qualité des données : la règle « données fausses, résultats faux »

Si les données d'entrée sont erronées, le résultat sera faux, même si la machine calcule parfaitement. Par exemple, si un commerçant tape 2 500 au lieu de 25 000 pour un prix, son bénéfice affiché sera faux. Il faut donc vérifier ce que l'on saisit et vérifier la fiabilité d'une information avant de la partager.

### Données personnelles

Certaines données concernent des personnes : nom, numéro de téléphone, photo, code secret. Ce sont des **données personnelles**. Elles méritent une protection particulière : ne communiquez jamais votre code secret Mobile Money, même à quelqu'un qui prétend appartenir à un service client.

## 4. Pourquoi cette notion est-elle importante ?

- Elle vous apprend à **ne pas confondre** un chiffre isolé et une information fiable.
- Elle explique pourquoi un fichier prend de la **place** et pourquoi une vidéo consomme beaucoup de **connexion mobile**.
- Elle montre que la **qualité des données** conditionne la qualité des décisions.
- Elle prépare à comprendre les bases de données, la programmation et l'intelligence artificielle, qui reposent toutes sur des données.

## 5. Exemple concret de la vie quotidienne

Mariam tient une petite coopérative de femmes productrices de beurre de karité. Elle note chaque semaine le nombre de pots vendus.

- **Données** : 40, 55, 32, 60.
- **Information** : ce sont les ventes des quatre dernières semaines, en pots.
- **Connaissance** : les ventes sont plus élevées les semaines de marché ; Mariam décide de préparer plus de pots avant ces semaines.

Sans le contexte, les nombres 40, 55, 32 et 60 ne disent rien. Avec le contexte, ils deviennent une information. Avec la réflexion de Mariam, ils deviennent une connaissance utile pour décider.

## 6. Schéma

Le schéma ci-dessous montre la montée en valeur : on part des données brutes, on les organise en information, puis on les comprend pour obtenir une connaissance qui guide l'action. Lisez-le de haut en bas.

## 7. Exemple pratique

Observez un message de votre opérateur : « Solde 1 250 FCFA. Valable jusqu'à demain ».

- Les **données** : 1 250, FCFA, demain.
- L'**information** : votre crédit est de 1 250 FCFA et il expire demain.
- La **connaissance** : si vous ne l'utilisez pas aujourd'hui, vous perdez ce crédit ; vous décidez donc de passer vos appels importants.

Vous voyez qu'une même ligne peut contenir les trois niveaux, selon la façon de la lire.

## 8. Exercice d'application

Voici une donnée brute : « 18 ». Donnez-lui trois contextes différents pour la transformer en information. Puis écrivez une connaissance possible à partir d'un de ces contextes.

## 9. Quiz de compréhension

Vous pouvez maintenant passer le quiz. Revoyez d'abord trois points : la différence entre donnée, information et connaissance, le rôle du bit et de l'octet, et l'idée que de mauvaises données donnent de mauvais résultats. Relisez la section 3 si besoin.

## 10. Correction expliquée

Voici trois contextes possibles pour « 18 » :

1. « Kadiatou a 18 ans » : c'est un âge.
2. « Le sac contient 18 kg de riz » : c'est un poids.
3. « Il y a 18 élèves dans la classe » : c'est un effectif.

Une connaissance à partir du troisième contexte : « Avec 18 élèves, je peux organiser 3 groupes de 6 pour le travail pratique. »

Toute réponse qui donne un sens clair au nombre est correcte. L'important est de constater que le même nombre change de signification selon le contexte, ce qui montre qu'une donnée seule ne suffit pas.

## 11. Résumé

- Une **donnée** est brute, une **information** est une donnée avec un sens, une **connaissance** est une information comprise et utilisée.
- Les machines représentent tout avec des **bits** (0 ou 1) ; un **octet** vaut 8 bits.
- Les unités usuelles sont le Ko, le Mo, le Go et le To.
- La **qualité des données** est essentielle : des données fausses donnent des résultats faux.
- Les **données personnelles** doivent être protégées.

## 12. Évaluation finale

Pour valider ce chapitre, obtenez au moins **60 %** au quiz. En cas d'échec, relisez les sections 2, 3 et 5, puis recommencez.

Questions de réflexion :

1. Donnez un exemple tiré de votre vie où une même donnée a changé de sens selon le contexte.
2. Pourquoi une vidéo consomme-t-elle plus de connexion mobile qu'un message texte ?
3. Quelles données personnelles ne devez-vous jamais partager avec un inconnu ?
4. Comment vérifier qu'une information reçue sur un réseau social est fiable avant de la transmettre ?

=====DIAGRAM=====
flowchart TD
    A["Données brutes"] --> B["Ajout d'un contexte"]
    B --> C["Information"]
    C --> D["Compréhension et expérience"]
    D --> E["Connaissance"]
    E --> F["Décision ou action"]
=====EXERCISE=====
title: Distinguer donnée, information, connaissance
-----STATEMENT-----
Classez chaque phrase comme donnée, information ou connaissance.

1. « 12 500 »
2. « La facture d'électricité de ce mois est de 12 500 FCFA. »
3. « Ma facture augmente quand je laisse le climatiseur allumé toute la nuit, donc je vais l'éteindre après minuit. »
4. « Boubacar »
-----SOLUTION-----
1. **Donnée** : un nombre isolé, sans contexte.
2. **Information** : le nombre est accompagné d'un sens (une facture, un mois, une unité).
3. **Connaissance** : la personne a compris un lien entre une habitude et un coût, et elle en déduit une action.
4. **Donnée** : un mot seul ; on ne sait pas s'il s'agit d'un client, d'un élève ou d'un fournisseur.

Astuce : si l'on peut se demander « de quoi parle-t-on ? », c'est une donnée. Si la phrase répond à cette question, c'est une information. Si elle permet de décider ou d'agir, c'est une connaissance.
=====EXERCISE=====
title: Estimer l'espace occupé
-----STATEMENT-----
Un octet vaut 8 bits. Un message texte court occupe environ 1 Ko. Une photo prise avec un téléphone peut occuper quelques Mo.

1. Combien de bits y a-t-il dans 5 octets ?
2. Pourquoi un forfait de 2 Go ne permet-il pas de regarder autant de vidéos que d'échanger de messages texte ?
3. Citez deux conseils pour économiser sa connexion mobile.
-----SOLUTION-----
1. 5 octets × 8 bits = **40 bits**.
2. Une vidéo représente une grande quantité de données (images et son en continu), alors qu'un message texte est très léger. Avec 2 Go, on peut envoyer un nombre énorme de messages texte, mais seulement un nombre limité de vidéos.
3. Exemples de conseils : régler la qualité vidéo sur une valeur plus basse ; désactiver le téléchargement automatique des médias dans les applications de messagerie ; télécharger les gros fichiers via un réseau Wi-Fi quand il est disponible.
=====QUIZ=====
Q: Qu'est-ce qu'une donnée ?
- Une décision prise après réflexion
* Un élément brut, sans contexte, comme un nombre ou un mot
- Un programme informatique
- Un appareil électronique
E: Une donnée est un élément brut. Sans contexte, elle ne permet pas de savoir ce dont on parle.

Q: Quelle phrase est une information ?
- « 2 500 »
- « Boubacar »
* « Le trajet en taxi coûte 2 500 FCFA »
- « Je comprends comment économiser »
E: La phrase donne un sens au nombre : un trajet, un prix, une unité. C'est donc une information.

Q: Combien de bits contient un octet ?
- 2
- 4
* 8
- 16
E: Un octet est un groupe de 8 bits.

Q: Quelles valeurs un bit peut-il prendre ?
- Une lettre de l'alphabet
- Un nombre de 1 à 100
* 0 ou 1
- Une couleur
E: Un bit ne peut valoir que 0 ou 1, ce qui correspond aux deux états d'un composant électronique : le courant passe ou ne passe pas.

Q: Quelle unité est la plus grande ?
- Le Ko
- Le Mo
- L'octet
* Le Go
E: Dans l'ordre croissant : octet, Ko, Mo, Go, To. Le Go est donc la plus grande des quatre propositions.

Q: Pourquoi vérifier les données saisies ?
- Parce que l'ordinateur ne sait pas calculer
* Parce que de mauvaises données donnent de mauvais résultats
- Parce que les données se perdent toujours
- Parce que les nombres sont interdits
E: Même si la machine calcule parfaitement, un résultat basé sur des données fausses sera faux.

Q: Parmi ces éléments, lequel est une donnée personnelle à protéger ?
- Le nom d'une ville
* Le code secret de Mobile Money
- La couleur du ciel
- Le nom d'un fleuve
E: Un code secret est une donnée personnelle sensible. Il ne doit être donné à personne.
