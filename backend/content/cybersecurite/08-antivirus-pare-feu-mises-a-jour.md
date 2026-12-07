---
module: Se protéger
title: Antivirus, pare-feu et mises à jour
minutes: 25
---
# Antivirus, pare-feu et mises à jour

## 1. Présentation de la notion

Un téléphone ou un ordinateur sans protection ressemble à une boutique dont la porte ne ferme pas. Trois outils forment la base de la défense d'un appareil : l'**antivirus**, le **pare-feu** et les **mises à jour**. Ils ne remplacent pas la prudence de l'utilisateur, mais ils arrêtent beaucoup de menaces avant qu'elles ne fassent des dégâts.

Ce chapitre suppose que vous connaissez les types de logiciels malveillants (voir « Virus, ransomwares et autres logiciels malveillants ») et les réglages de base d'un téléphone (voir « Sécuriser son téléphone et ses comptes »). Nous verrons ce que chaque outil fait, ce qu'il ne fait pas, et comment les combiner sans ralentir un appareil modeste ni consommer toutes vos données mobiles.

## 2. Définition simple

- **Antivirus** : un logiciel qui analyse les fichiers et les applications pour repérer ceux qui sont dangereux, puis les bloque ou les met en quarantaine. On parle aussi d'**anti-malware**.
- **Pare-feu** (en anglais *firewall*) : un filtre qui décide quelles communications réseau peuvent entrer dans un appareil ou en sortir. C'est comme un gardien à l'entrée d'un marché : il laisse passer certains visiteurs et en refuse d'autres selon des règles.
- **Mise à jour** : une nouvelle version d'un logiciel qui corrige des défauts. Quand elle corrige un défaut de sécurité, on l'appelle un **correctif** (*patch*).
- **Faille** (ou **vulnérabilité**) : une erreur de conception ou de programmation qu'un logiciel malveillant peut exploiter.

## 3. Explication approfondie

### 1. Comment fonctionne un antivirus

Un antivirus utilise en général plusieurs méthodes combinées :

- **La détection par signature** : le logiciel compare un fichier à une liste de « empreintes » de logiciels malveillants déjà connus. C'est efficace contre les menaces répandues, mais il faut que la liste soit à jour.
- **L'analyse du comportement** : le logiciel observe ce que fait une application. Une application qui se met à chiffrer des centaines de fichiers en quelques secondes, par exemple, est suspecte même si elle est inconnue.
- **La protection en temps réel** : chaque fichier téléchargé ou application installée est examiné au moment où il arrive.
- **L'analyse planifiée** : un examen complet de l'appareil, à lancer de temps en temps, de préférence quand le téléphone est en charge.

### 2. Ce qu'un antivirus ne peut pas faire

Un antivirus n'est pas magique :

| Situation | L'antivirus aide-t-il ? |
|---|---|
| Fichier infecté connu | Oui, en général |
| Menace toute nouvelle | Parfois, par le comportement |
| Message qui vous convainc de donner votre code | Non |
| Mot de passe faible ou réutilisé | Non |
| Application que vous avez vous-même autorisée | Pas toujours |

Le point essentiel : la plupart des arnaques visent la **personne**, pas la machine. Un antivirus ne vous empêchera pas de communiquer votre code secret à quelqu'un qui vous le demande poliment (voir « Phishing et ingénierie sociale »).

### 3. Choisir et installer une protection

- Sur Android, le système possède déjà une **protection intégrée** contre les applications nuisibles, liée à la boutique officielle. Gardez-la activée.
- Sur un ordinateur Windows, une protection de base est fournie avec le système dans les versions récentes. Elle suffit souvent pour un usage ordinaire si elle reste activée et à jour.
- Installez **un seul** antivirus à la fois : deux programmes de ce type peuvent se gêner et ralentir l'appareil.
- Téléchargez-le uniquement depuis le site officiel de l'éditeur ou la boutique officielle. De faux « antivirus » sont eux-mêmes des logiciels malveillants : un message qui affiche « Votre téléphone est infecté, cliquez ici » est presque toujours une fausse alerte.
- Méfiez-vous des versions « gratuites » téléchargées sur des sites douteux ou des copies piratées.

### 4. Le pare-feu

Chaque appareil communique par des **ports**, des sortes de portes numérotées dédiées à des services. Un pare-feu applique des règles : « autoriser le navigateur à aller sur Internet », « refuser les connexions entrantes que je n'ai pas demandées ».

- Sur un ordinateur, le pare-feu du système est activé par défaut : **ne le désactivez pas** pour « gagner de la vitesse » ou parce qu'un logiciel le demande.
- Sur un téléphone, le rôle du pare-feu est largement tenu par le système et par le réseau mobile ; certaines applications permettent de bloquer l'accès à Internet pour une application précise, utile pour limiter une application gourmande en données.
- Le routeur Wi-Fi de la maison ou de la boutique joue aussi un rôle de filtre (voir « Sécuriser son Wi-Fi et naviguer sur un réseau public »).

Règle simple : si une application vous demande de « désactiver le pare-feu » ou « l'antivirus » pour fonctionner, soupçonnez un problème.

### 5. Les mises à jour : la défense la plus rentable

Quand un chercheur ou l'éditeur découvre une faille, un correctif est publié. À partir de ce moment, la faille devient **connue de tous** : ceux qui n'ont pas mis à jour restent exposés à des attaques automatisées. Mettre à jour est donc l'une des actions de sécurité les plus efficaces.

À mettre à jour :
- le **système** (Android, Windows…) ;
- les **applications** (messagerie, navigateur, mobile money) ;
- le **navigateur** en priorité, car il traite du contenu venant d'Internet toute la journée ;
- le **routeur Wi-Fi**, souvent oublié.

### 6. Mettre à jour avec une connexion limitée

Au Mali, les données mobiles coûtent cher et les coupures d'électricité sont fréquentes. Quelques habitudes aident :

- Activer les mises à jour automatiques **uniquement en Wi-Fi**.
- Prévoir les mises à jour importantes quand le téléphone est chargé, pour éviter une interruption en pleine installation.
- Ne pas interrompre une mise à jour du système.
- Utiliser les mises à jour du cybercafé ou du Wi-Fi de confiance, jamais d'un réseau public inconnu.

### 7. Les logiciels qui ne reçoivent plus de mises à jour

Quand un fabricant arrête de soutenir un modèle, les failles découvertes ensuite ne sont plus corrigées. Il faut alors réduire les risques : éviter les applications d'argent sur cet appareil, n'installer que le strict nécessaire et envisager un remplacement quand c'est possible.

## 4. Pourquoi cette notion est-elle importante ?

Les logiciels malveillants exploitent surtout des failles **déjà corrigées** que les utilisateurs n'ont pas installé. Une mise à jour repoussée de plusieurs mois laisse la porte ouverte longtemps. L'antivirus et le pare-feu servent de filets de sécurité quand l'erreur humaine arrive malgré tout. Ensemble, ils réduisent fortement le risque, pour un coût très faible.

## 5. Exemple concret de la vie quotidienne

Adama tient une petite boutique de fournitures scolaires à Ségou. Son ordinateur sert à la comptabilité et à imprimer des factures. Un matin, un employé branche une clé USB trouvée dans la rue « pour voir ce qu'il y a dedans ». L'antivirus en temps réel signale un fichier dangereux et le met en quarantaine avant son ouverture. Adama peut ensuite supprimer la clé sans conséquence.

Le mois précédent, il avait pris le temps d'installer les mises à jour en Wi-Fi à la maison. Ces deux habitudes, antivirus actif et système à jour, ont évité l'arrêt de la boutique.

## 6. Schéma

Le schéma montre les couches de défense d'un appareil, de l'extérieur vers l'intérieur : le réseau et le pare-feu filtrent les connexions, les mises à jour ferment les failles, l'antivirus surveille les fichiers, et l'utilisateur vigilant garde la décision finale.

## 7. Exemple pratique

Vérification de dix minutes sur un ordinateur de bureau :

1. Ouvrez les paramètres de sécurité du système et vérifiez que la protection antivirus est **active** et que sa dernière mise à jour est récente.
2. Vérifiez que le **pare-feu** est activé pour les réseaux privés et publics.
3. Lancez la recherche des mises à jour du système et installez-les.
4. Ouvrez le navigateur, vérifiez sa version et mettez-le à jour si nécessaire.
5. Lancez une analyse complète pendant que vous faites autre chose.
6. Notez la date du contrôle : refaites-le chaque mois.

## 8. Exercice d'application

Kadiatou reçoit un message sur son téléphone : « ALERTE ! Votre appareil est infecté par 7 virus. Installez notre nettoyeur immédiatement. » Elle hésite. Expliquez en trois ou quatre phrases ce qu'elle doit faire et pourquoi.

## 9. Quiz de compréhension

Passez le quiz affiché après la lecture. Revoyez : ce que fait (et ne fait pas) un antivirus, le rôle du pare-feu, l'importance des correctifs et les précautions à prendre avec une connexion limitée. Visez au moins 60 %.

## 10. Correction expliquée

Kadiatou ne doit **pas** cliquer ni installer l'application proposée. Ce type de message est une fausse alerte : un site ou un message ne peut pas voir « 7 virus » sur un téléphone. Son but est de faire installer un programme malveillant ou d'obtenir de l'argent. Elle doit fermer la page, ne rien installer, vérifier l'état de la protection intégrée de son téléphone depuis les paramètres, et prévenir ses proches si le message circule. Si un doute persiste, elle peut demander l'avis d'une personne de confiance.

## 11. Résumé

- L'antivirus détecte des menaces connues et des comportements suspects, mais il ne protège pas contre la tromperie.
- Le pare-feu filtre les communications : ne le désactivez pas.
- Les mises à jour ferment les failles : c'est la défense la plus rentable.
- Un seul antivirus, installé depuis une source officielle.
- Avec une connexion limitée, mettez à jour en Wi-Fi de confiance et téléphone chargé.

## 12. Évaluation finale

Obtenez au moins 60 % au quiz. Puis réfléchissez :

1. Quand avez-vous mis à jour votre système et votre navigateur pour la dernière fois ?
2. Quelle protection est active sur votre téléphone ou ordinateur aujourd'hui ?
3. Quelle fausse alerte avez-vous déjà vue ? Comment l'avez-vous reconnue ?
4. Quel appareil de votre entourage n'est plus mis à jour, et que pourriez-vous faire ?

=====DIAGRAM=====
flowchart LR
    A["Internet"] --> B["Pare-feu"]
    B --> C["Système à jour"]
    C --> D["Antivirus"]
    D --> E["Fichiers et applications"]
    F["Utilisateur vigilant"] --> D
    F --> E
=====EXERCISE=====
title: Choisir la bonne réaction
-----STATEMENT-----
Pour chaque situation, dites si c'est une bonne ou une mauvaise pratique, et pourquoi.

1. Installer deux antivirus différents sur le même ordinateur « pour être plus protégé ».
2. Désactiver le pare-feu parce qu'un jeu téléchargé sur un site inconnu le demande.
3. Activer les mises à jour automatiques en Wi-Fi uniquement.
4. Télécharger un antivirus gratuit depuis un lien reçu par message.
-----SOLUTION-----
1. **Mauvaise pratique** : deux antivirus peuvent entrer en conflit, ralentir l'appareil et se gêner. Un seul, bien configuré et à jour, suffit.
2. **Mauvaise pratique** : un logiciel légitime n'exige pas de désactiver la protection. Le jeu venant d'une source inconnue est lui-même suspect.
3. **Bonne pratique** : cela protège l'appareil sans consommer de données mobiles chères.
4. **Mauvaise pratique** : un lien reçu par message peut mener à un faux logiciel. On télécharge depuis le site officiel ou la boutique officielle.
=====EXERCISE=====
title: Plan de protection d'un cybercafé
-----STATEMENT-----
Le cybercafé de Seydou compte six ordinateurs partagés. Les systèmes ne sont pas mis à jour depuis longtemps, l'antivirus est « expiré », des clients branchent leurs clés USB, et le routeur n'a jamais été mis à jour.

1. Citez quatre risques.
2. Proposez un plan d'action en cinq mesures, classées par priorité.
-----SOLUTION-----
1. **Risques** : infection par une clé USB, exploitation de failles non corrigées, absence de détection de nouvelles menaces, routeur vulnérable qui expose tout le réseau du cybercafé.
2. **Plan** :
   1. Réactiver une protection antivirus à jour sur les six postes (la protection intégrée du système peut suffire).
   2. Installer les mises à jour du système et des navigateurs, d'abord sur le poste de comptabilité.
   3. Mettre à jour le routeur et changer son mot de passe d'administration.
   4. Analyser automatiquement toute clé USB branchée, et ne jamais ouvrir de fichier exécutable venant d'un client.
   5. Utiliser des comptes clients limités (sans droits d'administrateur) et planifier une vérification mensuelle.
=====QUIZ=====
Q: Que fait principalement un antivirus ?
- Il augmente la vitesse d'Internet
* Il repère et bloque des fichiers ou des comportements dangereux
- Il remplace les mots de passe
- Il sauvegarde les photos automatiquement
E: Un antivirus analyse les fichiers et les applications pour détecter les logiciels malveillants connus ou suspects.

Q: Un antivirus peut-il empêcher de donner son code secret à un faux agent au téléphone ?
- Oui, toujours
- Oui, s'il est payant
* Non, car c'est une tromperie qui vise la personne
- Oui, avec le pare-feu
E: L'ingénierie sociale vise l'humain ; seule la vigilance et la connaissance des arnaques protègent.

Q: Quel est le rôle d'un pare-feu ?
- Effacer les virus des fichiers
* Filtrer les communications réseau entrantes et sortantes
- Mettre à jour les applications
- Chiffrer les photos
E: Le pare-feu applique des règles pour autoriser ou refuser des connexions.

Q: Pourquoi les mises à jour sont-elles si importantes ?
- Elles changent l'apparence des applications
* Elles corrigent des failles connues que des attaques automatisées exploitent
- Elles augmentent la mémoire
- Elles remplacent l'antivirus
E: Une faille corrigée est connue de tous ; ne pas mettre à jour laisse la porte ouverte.

Q: Une page affiche « 7 virus détectés, installez ce nettoyeur ». Que faire ?
- Installer rapidement
- Partager l'alerte à tous les contacts
* Fermer la page et ne rien installer
- Payer pour le nettoyage
E: C'est une fausse alerte destinée à vous faire installer un programme malveillant ou payer.

Q: Combien d'antivirus faut-il installer sur un même ordinateur ?
- Autant que possible
* Un seul, à jour
- Trois pour être sûr
- Aucun, jamais
E: Plusieurs antivirus peuvent se gêner et ralentir l'appareil ; un seul bien configuré suffit.

Q: Comment mettre à jour un téléphone avec peu de données mobiles ?
- Désactiver toutes les mises à jour
* Utiliser le Wi-Fi de confiance, téléphone chargé
- Se connecter à n'importe quel Wi-Fi public
- Éteindre le téléphone pendant l'installation
E: Le Wi-Fi de confiance évite la consommation de données et les risques d'un réseau inconnu, et la charge évite une interruption.

Q: Un logiciel vous demande de désactiver votre pare-feu pour fonctionner. Votre réaction ?
- Le faire immédiatement
* Se méfier de ce logiciel
- Désinstaller le système
- Changer de mot de passe
E: Un logiciel légitime n'a généralement pas besoin que vous coupiez la protection.
