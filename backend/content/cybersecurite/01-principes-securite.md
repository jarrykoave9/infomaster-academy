---
module: Comprendre les menaces
title: Les principes de la sécurité
minutes: 25
---
# Les principes de la sécurité

## 1. Présentation de la notion

Chaque jour, vous confiez des informations à votre téléphone : vos contacts, vos photos, vos messages, votre argent sur Orange Money ou Moov Money. Si quelqu'un lit vos messages, modifie le montant d'un transfert ou bloque l'accès à votre compte, vous perdez quelque chose d'important.

La cybersécurité, c'est l'ensemble des moyens qui évitent ces pertes. Ce premier chapitre pose les bases de toute la formation : les trois principes qui permettent de savoir **ce que l'on protège** et **pourquoi**.

**Prérequis :** aucun. Il suffit d'utiliser un téléphone ou un ordinateur. Toute la formation est **défensive** : vous apprendrez à reconnaître, prévenir et réagir, jamais à attaquer.

## 2. Définition simple

La **cybersécurité** est la protection des appareils, des comptes et des informations numériques contre les usages non autorisés, les modifications non voulues et les pannes.

On la résume par trois objectifs, appelés la **triade CIA** (ou « DIC » en français) :

- **Confidentialité** : seules les personnes autorisées peuvent voir l'information.
- **Intégrité** : l'information n'est pas modifiée sans autorisation ; elle reste exacte.
- **Disponibilité** : l'information et les services sont utilisables quand on en a besoin.

## 3. Explication approfondie

### La confidentialité

Une information est confidentielle quand son accès est limité. Votre code secret de mobile money doit être connu de vous seul. Les notes d'une école ne doivent être vues que par la direction, l'élève et ses parents.

On protège la confidentialité par :
- des **mots de passe** et des codes PIN (voir le chapitre « Mots de passe, gestionnaires et authentification multifacteur ») ;
- le **chiffrement**, qui rend un message illisible pour ceux qui n'ont pas la clé (voir « Chiffrement et hachage ») ;
- la règle du **moindre privilège** : chacun n'a accès qu'à ce dont il a besoin.

### L'intégrité

Une information est intègre quand elle est **exacte et complète**. Si un commerçant écrit 25 000 FCFA dans son cahier et qu'une main inconnue change le chiffre en 52 000, l'intégrité est perdue, même si personne n'a « volé » quoi que ce soit.

On protège l'intégrité par :
- les **droits d'écriture** limités (peu de personnes peuvent modifier) ;
- les **journaux** qui gardent la trace de qui a changé quoi ;
- la **vérification** : comparer une copie avec l'original, contrôler un total.

### La disponibilité

Une information est disponible quand vous pouvez l'utiliser **au bon moment**. Une boutique dont le terminal de paiement est en panne, un site d'école inaccessible la veille des inscriptions, un téléphone dont les fichiers sont bloqués : tout cela est un problème de disponibilité.

La disponibilité est menacée par :
- les pannes (coupure d'électricité, disque abîmé) ;
- les accidents (téléphone tombé à l'eau, perdu ou volé) ;
- les logiciels malveillants qui bloquent les fichiers ;
- la surcharge d'un service.

On la protège par les **sauvegardes**, l'**énergie de secours** (onduleur, batterie externe), la **maintenance** et des plans de reprise.

### Un même événement, trois angles

| Événement | Principe touché |
|---|---|
| Un voisin lit vos SMS de confirmation | Confidentialité |
| Un montant est modifié dans un fichier | Intégrité |
| Un virus bloque vos photos | Disponibilité |

### Les termes de base

- **Actif** : ce qui a de la valeur (données, téléphone, compte).
- **Menace** : ce qui peut causer un dommage (un message piégé, une panne).
- **Vulnérabilité** : une faiblesse (mot de passe simple, téléphone jamais mis à jour).
- **Risque** : la possibilité qu'une menace exploite une vulnérabilité et touche un actif.

Ces termes seront approfondis dans « Évaluer les risques ».

### Les principes complémentaires

- **Authentification** : prouver qui l'on est (mot de passe, empreinte).
- **Autorisation** : ce que l'on a le droit de faire une fois identifié.
- **Non-répudiation** : on ne peut pas nier avoir fait une action (un reçu de transfert, par exemple).

### Défense en profondeur

Aucune protection n'est parfaite. On empile donc plusieurs couches : un verrouillage du téléphone, un code PIN, des mises à jour, une sauvegarde. Si une couche cède, les autres limitent les dégâts.

## 4. Pourquoi cette notion est-elle importante ?

Sans ces trois principes, on protège « au hasard ». Avec eux, on se pose les bonnes questions : *Qui peut voir ? Qui peut modifier ? Puis-je encore y accéder si tout tombe en panne ?*

Il y a aussi un équilibre à trouver. Trop de confidentialité (mille codes à chaque action) rend le système pénible et pousse les gens à contourner les règles. Trop de facilité met les données en danger. Une bonne sécurité est **adaptée à la valeur** de ce qu'elle protège.

Enfin, la sécurité concerne tout le monde : un particulier, un tailleur, une coopérative, une école, une banque. Les attaques visent souvent les personnes, pas seulement les machines.

## 5. Exemple concret de la vie quotidienne

Mariam tient une boutique à Bamako. Elle enregistre ses ventes dans un cahier numérique sur son téléphone et reçoit des paiements par mobile money.

- **Confidentialité** : son téléphone est verrouillé par un code, et elle ne donne jamais son code PIN, même à un « agent » qui l'appelle.
- **Intégrité** : elle compare chaque soir son cahier avec les messages de confirmation de paiement.
- **Disponibilité** : elle copie son cahier chaque semaine sur une carte mémoire et chez sa sœur, au cas où le téléphone serait volé.

Un jour, son téléphone tombe dans l'eau. Elle perd l'appareil, mais pas ses données. Sa préparation a protégé la disponibilité.

## 6. Schéma

Le schéma montre les trois principes comme trois branches autour de l'objectif central : protéger l'information. Lisez-le de gauche à droite : chaque branche donne la question à se poser, puis une mesure type.

## 7. Exemple pratique

Analysons un cas : l'atelier de couture de Seydou garde sur un téléphone les mesures de ses clients et les commandes.

| Question | Constat | Mesure |
|---|---|---|
| Qui peut voir les mesures ? | Le téléphone n'a pas de verrouillage | Mettre un code ou une empreinte |
| Peut-on modifier une commande sans trace ? | Oui, par n'importe qui | Seul Seydou modifie, il note les changements |
| Que se passe-t-il si le téléphone est perdu ? | Tout est perdu | Sauvegarde hebdomadaire |

Chaque ligne correspond à un principe : confidentialité, intégrité, disponibilité. En dix minutes, Seydou a amélioré sa sécurité sans acheter aucun logiciel.

## 8. Exercice d'application

Un enseignant garde les notes de sa classe dans un fichier sur une clé USB. Il la prête à un collègue qui, par erreur, efface plusieurs notes. Plus tard, la clé est perdue.

Pour chaque événement (lecture possible par d'autres, notes effacées, clé perdue), indiquez quel principe est touché et proposez une mesure.

## 9. Quiz de compréhension

Vous allez maintenant passer le quiz affiché après cette lecture. Avant de commencer, revoyez les trois principes (confidentialité, intégrité, disponibilité), la différence entre menace et vulnérabilité, et l'idée de défense en profondeur. Visez au moins 60 %.

## 10. Correction expliquée

- **Clé prêtée, contenu lisible par d'autres** : confidentialité. Mesure : ne prêter qu'une copie, protéger le fichier par un mot de passe.
- **Notes effacées par erreur** : intégrité (les données ne sont plus exactes) et aussi disponibilité (elles ne sont plus utilisables). Mesure : droits en lecture seule pour le collègue et copie de sauvegarde.
- **Clé perdue** : disponibilité (plus d'accès aux notes) et confidentialité (quelqu'un peut trouver la clé). Mesure : sauvegarde sur un autre support et protection du fichier.

Retenez qu'un seul incident touche souvent plusieurs principes à la fois.

## 11. Résumé

- La cybersécurité protège appareils, comptes et informations.
- Trois principes : **confidentialité**, **intégrité**, **disponibilité**.
- Actif, menace, vulnérabilité et risque sont les mots de base.
- La **défense en profondeur** empile plusieurs protections.
- La sécurité doit rester adaptée à la valeur de ce qui est protégé.

## 12. Évaluation finale

Réussissez le quiz avec au moins 60 % de bonnes réponses. Puis réfléchissez à ces questions :

1. Quel est l'actif le plus précieux sur votre téléphone, et quel principe le protège le mieux aujourd'hui ?
2. Citez une vulnérabilité de votre quotidien numérique (par exemple un code trop simple).
3. Que se passerait-il pour vous si votre téléphone disparaissait demain ?
4. Où la sécurité vous semble-t-elle trop lourde, et comment l'alléger sans perdre en protection ?

=====DIAGRAM=====
mindmap
  root(("Protéger l'information"))
    ["Confidentialité"]
      ["Qui peut voir ?"]
      ["Codes et chiffrement"]
    ["Intégrité"]
      ["Est-ce exact ?"]
      ["Droits et journaux"]
    ["Disponibilité"]
      ["Puis-je y accéder ?"]
      ["Sauvegardes"]
=====EXERCISE=====
title: Classer des incidents selon la triade
-----STATEMENT-----
Pour chaque incident, indiquez le principe principalement touché (confidentialité, intégrité ou disponibilité) :

1. Un inconnu lit les messages d'un téléphone laissé déverrouillé.
2. Un employé change par erreur le prix d'un article dans le fichier de la boutique.
3. Une coupure d'électricité prolongée rend l'ordinateur du cybercafé inutilisable.
4. Une photo de carte d'identité est envoyée à la mauvaise personne.
-----SOLUTION-----
1. **Confidentialité** : une personne non autorisée accède à des informations privées.
2. **Intégrité** : une donnée a été modifiée et n'est plus exacte, même sans mauvaise intention.
3. **Disponibilité** : le service n'est plus utilisable au moment voulu. Un onduleur ou une batterie de secours aide.
4. **Confidentialité** : l'information est divulguée à quelqu'un qui n'aurait pas dû la recevoir.
=====EXERCISE=====
title: Petit audit d'une boutique
-----STATEMENT-----
Fanta vend des tissus. Elle note ses ventes sur un seul téléphone, sans code de verrouillage. Elle partage son code PIN de mobile money avec son apprentie « pour aller plus vite ». Elle n'a jamais copié ses données.

1. Relevez trois vulnérabilités.
2. Associez chacune à un principe de la triade.
3. Proposez une mesure par vulnérabilité.
-----SOLUTION-----
1. **Pas de verrouillage du téléphone** : confidentialité. Mesure : activer un code ou une empreinte.
2. **PIN partagé** : confidentialité et intégrité (l'apprentie peut faire ou modifier des opérations). Mesure : ne jamais partager le PIN ; si l'apprentie doit encaisser, utiliser un autre moyen sans donner l'accès au compte de Fanta.
3. **Aucune sauvegarde** : disponibilité. Mesure : copier le cahier chaque semaine sur un autre support.

Bonus : les trois mesures sont gratuites ou peu coûteuses. La sécurité commence par des gestes simples.
=====QUIZ=====
Q: Quel principe garantit que seules les personnes autorisées peuvent voir une information ?
- L'intégrité
- La disponibilité
* La confidentialité
- La traçabilité
E: La confidentialité limite l'accès à l'information aux personnes autorisées.

Q: Un virus bloque tous vos fichiers. Quel principe est principalement touché ?
* La disponibilité
- La confidentialité
- L'authentification
- La non-répudiation
E: Si vous ne pouvez plus utiliser vos fichiers au moment voulu, c'est la disponibilité qui est atteinte.

Q: Qu'est-ce qu'une vulnérabilité ?
- Une personne qui attaque
- Un objet de valeur à protéger
- Un message reçu par SMS
* Une faiblesse qui peut être exploitée
E: Une vulnérabilité est une faiblesse, comme un mot de passe trop simple ou un téléphone jamais mis à jour.

Q: Le prix d'un article est modifié par erreur dans un fichier. Quel principe est atteint ?
- La confidentialité
* L'intégrité
- La disponibilité
- L'anonymat
E: Une donnée qui n'est plus exacte signifie que l'intégrité n'est plus respectée, même sans intention de nuire.

Q: Que signifie « défense en profondeur » ?
- Utiliser un seul très bon mot de passe
- Acheter l'appareil le plus cher
* Empiler plusieurs protections complémentaires
- Cacher son téléphone
E: Si une protection échoue, les autres limitent les dégâts.

Q: La règle du moindre privilège consiste à :
- Donner tous les accès à tout le monde
* Donner à chacun uniquement les accès dont il a besoin
- Retirer tous les accès
- Partager les mots de passe pour gagner du temps
E: Limiter les droits réduit les dégâts en cas d'erreur ou de compromission.

Q: Quelle mesure protège le mieux la disponibilité de vos photos ?
- Un code PIN de 4 chiffres
- Un fond d'écran discret
* Une sauvegarde sur un autre support
- Désactiver le Wi-Fi
E: Une sauvegarde permet de retrouver les données après une perte, une panne ou un vol.
