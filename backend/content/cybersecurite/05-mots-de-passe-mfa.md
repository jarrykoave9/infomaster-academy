---
module: Se protéger
title: Mots de passe, gestionnaires et authentification multifacteur
minutes: 25
---
# Mots de passe, gestionnaires et authentification multifacteur

## 1. Présentation de la notion

Votre mot de passe est la clé de votre maison numérique : messagerie, réseaux sociaux, application d'argent, stockage de photos. Si un inconnu la détient, il peut entrer, lire, changer ou verrouiller.

Ce chapitre explique comment **créer des mots de passe solides**, comment **les retenir sans les réutiliser**, et comment ajouter une seconde protection avec l'**authentification multifacteur**.

**Prérequis :** « Les principes de la sécurité » et « Phishing et ingénierie sociale » (beaucoup de mots de passe sont volés par tromperie).

## 2. Définition simple

- **Mot de passe** : secret que vous seul devez connaître, pour prouver votre identité.
- **Phrase de passe** : mot de passe composé de plusieurs mots, long et facile à retenir.
- **Gestionnaire de mots de passe** : application qui stocke vos mots de passe de manière chiffrée, derrière un seul mot de passe principal.
- **Authentification multifacteur (MFA)** : exiger au moins deux preuves différentes pour se connecter. La version à deux preuves s'appelle aussi **vérification en deux étapes**.

## 3. Explication approfondie

### Ce qui fait un bon mot de passe

La **longueur** compte plus que la complexité. Un mot de passe long est bien plus difficile à deviner qu'un mot court rempli de symboles.

| Faible | Meilleur |
|---|---|
| `123456` | Phrase de passe de 4 mots ou plus, sans lien évident |
| `bamako2024` | Mots sans rapport entre eux, plus un chiffre |
| Votre prénom ou date de naissance | Texte que personne ne peut déduire de vos réseaux |

À éviter : prénoms, dates de naissance, numéro de téléphone, suites de touches, mot de passe identique partout.

### Pourquoi ne pas réutiliser un mot de passe

Quand un service est victime d'une fuite, les mots de passe volés sont essayés ailleurs. Si vous utilisez le même partout, **une fuite compromet tous vos comptes**. Chaque compte important doit avoir son mot de passe unique.

### Le gestionnaire de mots de passe

Retenir des dizaines de mots de passe longs est impossible. Un gestionnaire :
- génère des mots de passe uniques et solides ;
- les remplit à votre place ;
- les protège derrière un **mot de passe principal** que vous seul connaissez et que vous ne réutilisez nulle part ;
- aide à repérer un faux site (il ne remplit pas sur un site qui n'est pas le bon).

Si vous préférez ne pas en utiliser, les solutions de repli sont : phrases de passe différentes pour vos comptes importants, et un carnet papier gardé en lieu sûr à la maison (pas dans le sac).

### L'authentification multifacteur

Trois grandes familles de preuves :

| Facteur | Exemple |
|---|---|
| Ce que vous **savez** | Mot de passe, PIN |
| Ce que vous **avez** | Téléphone, clé de sécurité, application génératrice de codes |
| Ce que vous **êtes** | Empreinte, visage |

La MFA combine **au moins deux familles**. Même si votre mot de passe est volé, le pirate n'a pas votre téléphone.

Les moyens de seconde étape, du plus au moins protecteur :
1. **Clé de sécurité physique** ou application de validation des connexions.
2. **Application génératrice de codes** (codes qui changent toutes les 30 secondes environ).
3. **Code par SMS** : mieux que rien, mais plus exposé (changement de carte SIM frauduleux, hameçonnage).

Règle importante : **un code de seconde étape ne se donne jamais**, même à un « support technique ».

### Les codes de secours

Quand vous activez la MFA, le service fournit souvent des **codes de secours** à usage unique. Gardez-les hors du téléphone (papier rangé en lieu sûr). Ils vous sauvent si le téléphone est perdu.

### Quand changer un mot de passe ?

- Si le service a annoncé une fuite.
- Si vous avez cliqué sur un lien suspect ou donné un identifiant.
- Si vous l'avez partagé ou saisi sur un appareil public.
- Il n'est pas nécessaire de le changer toutes les semaines sans raison : mieux vaut un mot de passe long et unique.

### Vérifier la qualité de son propre mot de passe

Voici un petit outil pédagogique en Python, qui contrôle seulement la longueur et la variété. Il ne remplace pas un vrai gestionnaire, mais montre les critères.

```python
def verifier(mot):
    problemes = []
    if len(mot) < 12:
        problemes.append("moins de 12 caracteres")
    if mot.isdigit():
        problemes.append("uniquement des chiffres")
    if mot.lower() in ("password", "motdepasse", "123456"):
        problemes.append("mot de passe trop courant")
    return problemes or ["aucun probleme detecte"]

print(verifier("123456"))
print(verifier("cheval-lune-mangue-village"))
```

Résultat attendu :

```text
['moins de 12 caracteres', 'uniquement des chiffres', 'mot de passe trop courant']
['aucun probleme detecte']
```

## 4. Pourquoi cette notion est-elle importante ?

Un compte de messagerie piraté permet souvent de réinitialiser tous les autres comptes. Un mot de passe faible ou réutilisé est l'une des causes les plus fréquentes de perte de compte. La MFA bloque beaucoup de tentatives, même quand le mot de passe est connu.

Ce sont des gestes peu coûteux, qui offrent un grand gain de sécurité.

## 5. Exemple concret de la vie quotidienne

Awa gère la page de vente de sa boutique et utilise le même mot de passe « awa1990 » partout. Un petit site qu'elle avait utilisé subit une fuite. Quelques jours plus tard, elle ne peut plus se connecter à sa page. Elle récupère le compte avec difficulté.

Après cet incident, Awa crée une phrase de passe différente pour sa messagerie, active la vérification en deux étapes et note ses codes de secours sur papier. Même si un site est de nouveau touché, ses autres comptes restent protégés.

## 6. Schéma

Le schéma montre la connexion avec MFA : le mot de passe est la première étape, la seconde preuve est demandée ensuite. Sans la seconde preuve, l'accès est refusé même si le mot de passe est correct.

## 7. Exemple pratique

Plan en 20 minutes pour sécuriser ses comptes :

1. Lister les comptes vitaux : messagerie, mobile money, réseaux sociaux, stockage de photos.
2. Commencer par la **messagerie principale** : nouveau mot de passe long et unique.
3. Activer la **vérification en deux étapes** sur ce compte.
4. Noter les codes de secours sur papier, rangés chez soi.
5. Passer aux autres comptes dans l'ordre d'importance.
6. Ne jamais saisir un mot de passe depuis un lien reçu : ouvrir l'application ou le site soi-même.

## 8. Exercice d'application

Classez ces mots de passe du plus faible au plus solide, et justifiez : `bamako`, `Moussa2005`, `cheval-lune-mangue-village-pluie`, `A9#k`.

## 9. Quiz de compréhension

Passez le quiz affiché après la lecture. Pensez à : longueur plus importante que complexité, un mot de passe par compte, les trois familles de facteurs, et le fait qu'un code MFA ne se partage jamais. Visez au moins 60 %.

## 10. Correction expliquée

Du plus faible au plus solide :
1. `A9#k` : très court malgré les symboles.
2. `bamako` : un mot courant, facile à deviner.
3. `Moussa2005` : nom plus année, deux informations personnelles.
4. `cheval-lune-mangue-village-pluie` : long, sans lien avec vous, facile à retenir.

La longueur et l'imprévisibilité sont les critères clés.

## 11. Résumé

- Mot de passe long, unique par compte important.
- Un gestionnaire retient les mots de passe à votre place.
- La MFA ajoute une seconde preuve : savoir, avoir, être.
- Les codes de secours se gardent hors du téléphone.
- Un code de seconde étape ne se donne jamais.

## 12. Évaluation finale

Obtenez au moins 60 % au quiz. Puis réfléchissez :

1. Quels comptes utilisent actuellement le même mot de passe chez vous ?
2. Quel est le compte « maître » dont dépendent les autres ?
3. Où rangeriez-vous vos codes de secours ?
4. Comment aideriez-vous un parent à créer une phrase de passe ?

=====DIAGRAM=====
flowchart TD
    A["Saisie du mot de passe"] --> B{"Mot de passe correct ?"}
    B -->|"Non"| C["Accès refusé"]
    B -->|"Oui"| D["Seconde preuve demandée"]
    D --> E{"Code ou empreinte valide ?"}
    E -->|"Non"| C
    E -->|"Oui"| F["Accès accordé"]
=====EXERCISE=====
title: Créer et évaluer des phrases de passe
-----STATEMENT-----
1. Proposez une méthode pour construire une phrase de passe de quatre mots mémorisable.
2. Dites pourquoi `Hawa1998!` est un mauvais choix malgré la majuscule, le chiffre et le symbole.
3. Donnez deux règles pour utiliser un gestionnaire en sécurité.
-----SOLUTION-----
1. **Méthode** : choisir quatre mots sans lien avec vous ni entre eux, par exemple « cheval, lune, mangue, village », les relier par des tirets, et se faire une image mentale de la scène. Ne pas utiliser un proverbe célèbre ni une phrase de vos publications.
2. `Hawa1998!` contient un prénom et une année, des informations souvent publiques, et suit un schéma très prévisible (mot + année + symbole). Son aspect compliqué est trompeur.
3. **Règles** : un mot de passe principal long, unique et jamais réutilisé ; activer la MFA sur le gestionnaire lui-même et garder une méthode de récupération hors ligne.
=====EXERCISE=====
title: Plan MFA d'une petite entreprise
-----STATEMENT-----
Une boutique en ligne fictive compte trois personnes : la gérante Rokia, un vendeur et une comptable. Les comptes importants sont : la messagerie de l'entreprise, la page de vente, le compte de paiement.

Proposez un plan : quels comptes protéger en premier, quel type de seconde étape choisir, comment gérer les codes de secours et que faire si le téléphone de Rokia est volé.
-----SOLUTION-----
- **Ordre** : 1) messagerie (elle permet de réinitialiser les autres), 2) compte de paiement, 3) page de vente.
- **Seconde étape** : application de codes ou de validation plutôt que SMS lorsque c'est possible ; SMS en dernier recours.
- **Accès** : un compte par personne, pas de mot de passe partagé ; droits limités (le vendeur n'a pas accès au paiement).
- **Codes de secours** : imprimés ou notés sur papier, rangés dans un endroit sûr chez Rokia, pas dans son téléphone.
- **Vol du téléphone** : depuis un autre appareil, changer les mots de passe de la messagerie en premier, révoquer les sessions ouvertes, déclarer le vol à l'opérateur et utiliser les codes de secours pour reprendre l'accès. Voir « Réagir à un incident ».
=====QUIZ=====
Q: Qu'est-ce qui rend un mot de passe plus solide ?
- Un mot court avec un symbole
- Votre date de naissance
* Une grande longueur et une imprévisibilité
- La réutilisation du même partout
E: La longueur et l'imprévisibilité augmentent la difficulté à deviner.

Q: Pourquoi éviter le même mot de passe sur plusieurs sites ?
- Parce que c'est interdit
* Parce qu'une fuite sur un site compromet tous les autres comptes
- Parce qu'il s'use
- Parce que les sites se disputent
E: Les mots de passe volés sont essayés sur d'autres services.

Q: Quels sont les trois grands facteurs d'authentification ?
- Nom, prénom, âge
* Ce que l'on sait, ce que l'on a, ce que l'on est
- Ordinateur, téléphone, tablette
- Lettres, chiffres, symboles
E: La MFA combine au moins deux de ces familles.

Q: Un « support technique » vous demande le code de vérification reçu. Que faire ?
- Le donner s'il est poli
* Refuser : ce code ne se partage jamais
- Le donner à moitié
- Le publier dans le groupe
E: Ce code valide une connexion en votre nom : le donner équivaut à donner l'accès.

Q: À quoi servent les codes de secours ?
- À accélérer la connexion
- À partager l'accès
* À récupérer l'accès si le téléphone est perdu
- À supprimer le compte
E: Ils sont à garder hors du téléphone, en lieu sûr.

Q: Quel compte sécuriser en priorité ?
- Un jeu occasionnel
* La messagerie principale
- Un site oublié
- Une application de lampe
E: La messagerie permet souvent de réinitialiser les autres comptes.

Q: Un gestionnaire de mots de passe protège ses données par :
- Aucun secret
- Le nom de l'utilisateur
* Un mot de passe principal fort et unique
- Un mot de passe partagé avec les amis
E: Tout repose sur le mot de passe principal, qui doit être long et jamais réutilisé.
