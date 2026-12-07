---
module: Traitement de texte (Word, LibreOffice Writer)
title: Styles, titres et table des matières
minutes: 30
---
# Styles, titres et table des matières

## 1. Présentation de la notion
Dans le chapitre « Saisir et mettre en forme un document », vous avez mis en forme du texte à la main : gras, taille, couleur. Cela fonctionne pour une page, mais devient pénible pour un rapport de vingt pages : il faudrait refaire chaque titre un par un si vous changiez d'avis. Les **styles** résolvent ce problème : vous décrivez une fois l'aspect d'un titre, et il s'applique partout.

Prérequis : savoir saisir, sélectionner et mettre en forme du texte. Vous verrez ici les styles de titre, le style « Normal », la modification d'un style, la hiérarchie des titres, la table des matières automatique, la numérotation des pages et les sauts de section.

## 2. Définition simple
- Un **style** est un ensemble de réglages de mise en forme (police, taille, couleur, espacement) enregistré sous un nom et applicable en un clic.
- Un **style de titre** (Titre 1, Titre 2, Titre 3…) marque la **structure** du document : parties, sous-parties.
- La **table des matières** est une liste automatique des titres avec leur numéro de page.
- Un **saut de section** coupe le document en parties qui peuvent avoir leur propre mise en page ou numérotation.

## 3. Explication approfondie
### Pourquoi des styles ?
Sur un rapport de 40 pages avec 25 titres, passer les titres de 14 à 16 points à la main demande 25 modifications. Avec un style, **une seule modification** suffit.

### Les styles principaux
| Style | Usage |
|---|---|
| Normal | Le texte courant |
| Titre 1, 2, 3 | Parties, sous-parties, sous-sous-parties |
| Titre | Le titre du document |
| Légende | Texte sous un tableau ou une image |

Dans Word, la galerie des styles se trouve dans l'onglet **Accueil**. Dans Writer, un menu déroulant « Style de paragraphe » figure dans la barre d'outils, et F11 ouvre le panneau des styles.

### Appliquer un style
1. Cliquez dans le titre (pas besoin de tout sélectionner).
2. Dans la galerie des styles, cliquez sur **Titre 1**.
3. Répétez pour chaque titre de même niveau.

Un titre n'est donc pas « du gras en 16 points » : c'est un **élément de structure** que le logiciel reconnaît, ce qui permet la navigation et la table des matières.

### Modifier un style
- Dans Word : clic droit sur le style dans la galerie, puis **Modifier**.
- Dans Writer : clic droit sur le style dans le panneau, puis **Modifier**.
Vous choisissez la police, la taille, la couleur, l'espacement, l'alignement. Tous les paragraphes qui utilisent ce style sont mis à jour.

Principe : si un titre vous déplaît, modifiez le style, pas le paragraphe.

### La hiérarchie des titres
Respectez l'ordre : un Titre 2 n'a de sens que sous un Titre 1. Ne sautez pas de niveau (pas de Titre 3 directement après Titre 1).

```text
Titre 1  Rapport sur la coopérative
  Titre 2  Les membres
  Titre 2  Les finances
    Titre 3  Recettes
    Titre 3  Dépenses
Titre 1  Perspectives
```

### Le volet de navigation
Dans Word, l'onglet **Affichage** propose le volet **Navigation** ; dans LibreOffice, le **Navigateur** (touche F5). Il liste les titres et permet de sauter d'une partie à l'autre.

### La table des matières
Une fois les styles de titre appliqués :

1. Placez le curseur à l'endroit voulu (généralement après la page de titre).
2. Dans Word : onglet **Références**, puis **Table des matières**, puis choisissez un modèle automatique. Dans Writer : menu **Insertion**, puis **Table des matières et index**, puis **Table des matières**.
3. Elle se remplit toute seule avec les titres et les numéros de page.
4. Après modification du document, **mettez-la à jour** : clic droit sur la table, puis **Mettre à jour**.

Si un titre manque dans la table, c'est presque toujours qu'il n'a pas reçu de style de titre.

### Numérotation des pages
- Dans Word : onglet **Insertion**, puis **Numéro de page**. Dans Writer : **Insertion**, puis **Numéro de page**, ou en double-cliquant dans le pied de page.
- La **page de titre** n'est souvent pas numérotée : on coche l'option « première page différente » dans les réglages de l'en-tête et pied de page.

### En-têtes et pieds de page
L'**en-tête** est la zone du haut de chaque page, le **pied de page** celle du bas. On y met le titre, la date ou le numéro de page : double-cliquez dans la marge pour les modifier.

### Saut de section
Lorsque vous voulez, par exemple, que l'annexe soit en orientation paysage ou que la numérotation recommence, insérez un **saut de section** : onglet **Mise en page**, puis **Sauts**, puis **Page suivante**. Chaque section peut ensuite avoir sa propre orientation et son propre pied de page.

## 4. Pourquoi cette notion est-elle importante ?
- **Cohérence et rapidité** : tous les titres ont le même aspect et se modifient d'un coup.
- **Navigation** : le lecteur trouve la partie qui l'intéresse dans un long document.
- **Professionnalisme** : table des matières, numéros de page et en-têtes distinguent un vrai rapport d'un brouillon, et sont souvent exigés pour un rapport de stage.

## 5. Exemple concret de la vie quotidienne
Moussa Diarra prépare le règlement intérieur d'une coopérative agricole de 15 pages. Il applique **Titre 1** aux chapitres (« Les membres », « Les cotisations ») et **Titre 2** aux articles. Le président veut des titres en vert foncé : Moussa modifie le style Titre 1, et tout change en dix secondes. Quand deux articles sont ajoutés, il met à jour la table des matières, et les numéros de page sont corrigés d'un clic.

## 6. Schéma
Le schéma montre la chaîne de production d'un document structuré : on écrit et on applique les styles, ce qui nourrit à la fois le volet de navigation et la table des matières. Lisez de gauche à droite : un seul geste (appliquer un style) alimente plusieurs résultats.

## 7. Exemple pratique
Construisons un rapport d'activité de trois pages.

1. Tapez le texte brut : titre du rapport, trois parties, deux sous-parties.
2. Appliquez **Titre** au titre, **Titre 1** aux parties, **Titre 2** aux sous-parties.
3. Modifiez le style **Titre 1** : 16 points, gras, bleu foncé.
4. Insérez une table des matières sur une page séparée.
5. Insérez la numérotation en bas de page, sans numéro sur la page de titre.
6. Ajoutez une partie, mettez la table à jour et vérifiez que le nouveau titre apparaît.

## 8. Exercice d'application
Un document comporte les titres : « Introduction », « Activités », « Activités de formation », « Activités commerciales », « Bilan », « Conclusion ». Indiquez quel style de titre vous appliqueriez à chacun, puis les étapes pour insérer une table des matières.

## 9. Quiz de compréhension
Passez le quiz affiché après la lecture. Revoyez la différence entre un titre mis en forme à la main et un style de titre, la façon de modifier tous les titres à la fois, et le moment où il faut mettre à jour la table des matières. 60 % suffisent pour valider.

## 10. Correction expliquée
- « Introduction », « Activités », « Bilan », « Conclusion » : **Titre 1** (ce sont les grandes parties).
- « Activités de formation » et « Activités commerciales » : **Titre 2**, car elles découpent la partie « Activités ».

Pour la table des matières : placez le curseur à l'endroit voulu (après la page de titre), ouvrez le menu de la table des matières (**Références** dans Word, **Insertion** puis **Table des matières et index** dans Writer), choisissez un modèle, validez. Si vous modifiez ensuite le texte, faites un clic droit sur la table puis **Mettre à jour** pour que les pages soient exactes.

## 11. Résumé
- Un style est un ensemble de réglages réutilisable ; modifier le style modifie tous les paragraphes concernés.
- Les titres doivent utiliser Titre 1, Titre 2, Titre 3 en respectant la hiérarchie.
- La table des matières se génère à partir des styles de titre et se met à jour à la demande.
- Les numéros de page, en-têtes et pieds de page se règlent séparément, et la page de titre peut rester sans numéro.
- Un saut de section permet de varier la mise en page à l'intérieur d'un même document.

## 12. Évaluation finale
Réussissez le quiz avec au moins 60 %. Puis réfléchissez :
1. Quel document que vous avez déjà produit aurait gagné à utiliser des styles de titre ?
2. Que se passe-t-il si vous formatez un titre à la main plutôt que de lui appliquer un style ?
3. Pourquoi une table des matières doit-elle être mise à jour avant d'imprimer ?
4. Dans quel cas utiliseriez-vous un saut de section plutôt qu'un simple saut de page ?
=====DIAGRAM=====
flowchart LR
    A["Rédiger le texte"] --> B["Appliquer Titre 1, Titre 2"]
    B --> C["Volet de navigation"]
    B --> D["Table des matières automatique"]
    B --> E["Modifier un style"]
    E --> F["Tous les titres changent"]
=====EXERCISE=====
title: Structurer un rapport de coopérative
-----STATEMENT-----
Vous recevez un rapport de la coopérative « Jigiya » dont tous les titres sont écrits en gras 14 points à la main. Le rapport contient 4 parties, chacune avec 2 sous-parties.
1. Expliquez comment transformer ces titres en vrais titres.
2. Le président veut des titres de parties en bleu et en 18 points : comment faire en une seule opération ?
3. Que faire pour obtenir une table des matières ?
-----SOLUTION-----
1. Cliquez dans chaque titre de partie et appliquez **Titre 1** ; faites de même avec **Titre 2** pour les sous-parties. La mise en forme manuelle peut être effacée (outil « Effacer la mise en forme ») avant d'appliquer le style.
2. Modifiez le style **Titre 1** (clic droit sur le style, **Modifier**) : taille 18, couleur bleue. Les quatre titres de parties changent ensemble.
3. Placez le curseur après la page de titre et insérez une table des matières automatique : **Références** (Word) ou **Insertion** puis **Table des matières et index** (Writer). Elle liste alors les 4 parties et les 8 sous-parties avec leurs pages.
=====EXERCISE=====
title: Pagination d'un cahier de recettes
-----STATEMENT-----
Vous rédigez un cahier de 12 pages pour une école : une page de titre, une table des matières, puis le contenu. Vous souhaitez que la page de titre n'ait pas de numéro et que le numéro de la première page de contenu soit 1.
1. Décrivez la démarche générale.
2. Comment gérer une annexe qui doit être en paysage ?
3. Quelle vérification faire avant d'imprimer ?
-----SOLUTION-----
1. Insérez un **saut de section** (page suivante) après la page de titre. Dans la section suivante, ouvrez le pied de page, désactivez le lien avec la section précédente (« lier au précédent » dans Word), insérez le numéro de page et réglez la numérotation pour qu'elle **commence à 1**. Laissez le pied de page de la page de titre vide.
2. Insérez un saut de section avant l'annexe, puis, dans **Mise en page**, choisissez l'orientation **Paysage** pour cette section seulement.
3. Mettez à jour la table des matières (clic droit, **Mettre à jour**), puis vérifiez dans l'aperçu avant impression que tous les titres sont au bon endroit et que les numéros sont corrects.
=====QUIZ=====
Q: Qu'est-ce qu'un style ?
- Une police de caractères
* Un ensemble de réglages de mise en forme enregistré sous un nom
- Un type de fichier
- Un modèle de lettre uniquement
E: Un style regroupe police, taille, couleur et espacement ; on l'applique en un clic et on peut le modifier globalement.

Q: Quel est l'intérêt de modifier un style plutôt que chaque titre à la main ?
- Aucun
* Tous les paragraphes qui l'utilisent changent en une seule opération
- Cela réduit la taille du disque dur
- Cela corrige l'orthographe
E: Le style centralise les réglages : un changement unique est répercuté partout où le style est appliqué.

Q: À quel style appliquer une sous-partie d'une partie déjà en Titre 1 ?
- Normal
- Titre 1
* Titre 2
- Légende
E: Titre 2 découpe une partie de niveau Titre 1 ; la hiérarchie doit être respectée.

Q: Pourquoi un titre manque-t-il dans la table des matières ?
- La table est trop petite
* Il n'a probablement pas reçu de style de titre
- Il est en couleur
- Le fichier est en PDF
E: La table se construit à partir des styles de titre ; un titre mis en forme à la main n'est pas reconnu.

Q: Que faut-il faire après avoir ajouté une partie dans un document ?
- Supprimer la table des matières
* Mettre à jour la table des matières
- Changer de police
- Rien, c'est automatique en temps réel
E: La table ne se met pas toujours à jour toute seule ; il faut utiliser la commande de mise à jour pour corriger titres et pages.

Q: À quoi sert un saut de section ?
- À effacer un paragraphe
- À insérer une image
* À appliquer une mise en page différente à une partie du document
- À fermer le fichier
E: Un saut de section permet par exemple de passer une partie en paysage ou de relancer la numérotation des pages.

Q: Où place-t-on généralement le numéro de page ?
- Dans le corps du texte
* Dans l'en-tête ou le pied de page
- Dans le titre
- Dans le nom du fichier
E: L'en-tête et le pied de page se répètent sur chaque page et conviennent pour la numérotation.
