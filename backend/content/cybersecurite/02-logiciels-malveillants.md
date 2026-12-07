---
module: Comprendre les menaces
title: Virus, ransomwares et autres logiciels malveillants
minutes: 25
---
# Virus, ransomwares et autres logiciels malveillants

## 1. Présentation de la notion

Un téléphone qui devient très lent, des publicités qui surgissent partout, des photos impossibles à ouvrir : ces signes viennent parfois d'un logiciel malveillant. Ce chapitre explique ce que sont ces logiciels, comment ils arrivent chez vous et surtout comment s'en protéger.

**Prérequis :** le chapitre « Les principes de la sécurité » (confidentialité, intégrité, disponibilité). Ici, on étudie uniquement la **défense** : aucun détail de fabrication n'est donné.

## 2. Définition simple

Un **logiciel malveillant** (en anglais *malware*) est un programme conçu pour nuire : voler des informations, endommager des fichiers, espionner ou bloquer un appareil.

Un **virus** n'est qu'une famille de malwares. Dans le langage courant, on dit « virus » pour tout programme malveillant, mais les types sont différents.

## 3. Explication approfondie

### Les principaux types

| Type | Ce qu'il fait | Principe touché |
|---|---|---|
| Virus | S'attache à un fichier ou programme et se copie quand on l'ouvre | Intégrité |
| Ver | Se propage seul d'un appareil à un autre, via un réseau | Disponibilité |
| Cheval de Troie | Se présente comme un programme utile mais cache une fonction nuisible | Confidentialité |
| Logiciel espion | Observe ce que vous faites et envoie des informations | Confidentialité |
| Publiciel agressif | Affiche des publicités envahissantes | Disponibilité |
| Ransomware (rançongiciel) | Bloque ou chiffre vos fichiers et exige un paiement | Disponibilité |

### Le ransomware

Un **ransomware** rend vos fichiers inutilisables et affiche un message demandant de l'argent pour les « débloquer ». Payer ne garantit jamais la récupération et encourage les fraudeurs. La meilleure parade est **préventive** : des sauvegardes hors de l'appareil (voir « Sauvegardes : la règle 3-2-1 »).

### Comment les malwares arrivent chez vous

Les voies d'entrée les plus fréquentes :
- **Pièces jointes et liens** dans des messages piégés (voir « Phishing et ingénierie sociale »).
- **Applications téléchargées hors boutique officielle**, par exemple un fichier d'installation reçu sur WhatsApp ou un « jeu gratuit modifié ».
- **Logiciels piratés** : un programme payant offert gratuitement cache souvent autre chose.
- **Clés USB** partagées entre ordinateurs, très courantes dans les cybercafés.
- **Failles non corrigées** : un appareil jamais mis à jour reste vulnérable.
- **Sites douteux** qui poussent à installer un « lecteur » ou une « mise à jour » inutile.

Dans presque tous les cas, **une action humaine** (cliquer, installer, autoriser) ouvre la porte. C'est pourquoi la vigilance compte autant que la technique.

### Les signes d'infection

- L'appareil devient anormalement lent ou chauffe sans raison.
- La batterie ou les données mobiles se vident très vite.
- Des applications inconnues apparaissent.
- Des fenêtres publicitaires s'ouvrent même hors navigateur.
- Des messages sont envoyés depuis vos comptes sans que vous l'ayez fait.
- Des fichiers changent d'extension ou un message réclame de l'argent.

Un seul signe ne prouve rien : il justifie une vérification.

### Se protéger : les habitudes qui comptent

1. **Installer seulement depuis la boutique officielle** (par exemple Google Play sur Android) et vérifier l'éditeur et les avis.
2. **Ne jamais installer** un fichier d'application (.apk) reçu par message.
3. **Mettre à jour** le système et les applications.
4. **Ne pas ouvrir** de pièce jointe inattendue, même venant d'un contact : son compte peut avoir été piraté.
5. **Limiter les permissions** : une lampe de poche n'a pas besoin de lire vos SMS.
6. **Sauvegarder** régulièrement, hors de l'appareil.
7. **Utiliser un antivirus fiable** si l'appareil le permet (voir « Antivirus, pare-feu et mises à jour »).
8. Sur ordinateur partagé : **analyser les clés USB** avant ouverture.

### Que faire si l'on suspecte une infection ?

Le détail se trouve dans « Réagir à un incident ». En bref : couper la connexion, ne pas payer, changer ses mots de passe depuis un appareil sain, demander de l'aide.

## 4. Pourquoi cette notion est-elle importante ?

Un malware peut transformer un téléphone en espion de vos codes, vider un compte ou bloquer l'atelier pendant des jours. Pour un petit commerce, perdre ses données clients ou ses fichiers de comptabilité peut être aussi grave qu'une panne de courant prolongée.

Comprendre les types permet aussi de choisir la bonne réaction : un publiciel gênant ne demande pas la même réponse qu'un ransomware.

## 5. Exemple concret de la vie quotidienne

Ibrahima reçoit sur WhatsApp un fichier « Jeu_Foot_Gratuit.apk » envoyé par un ami. Le message dit : « Installe, c'est le nouveau jeu avec des bonus ! » Android avertit que l'installation vient d'une source inconnue. Ibrahima appelle son ami : celui-ci n'a rien envoyé, son compte avait été utilisé par un tiers.

Ibrahima n'installe pas le fichier, le supprime et prévient ses contacts. Il a évité un cheval de Troie probable. Sa règle : **jamais d'.apk reçu par message**.

## 6. Schéma

Le schéma suit le chemin d'une infection : un fichier ou lien piégé arrive, une action humaine l'active, puis il agit. Chaque étape est aussi un point où l'on peut dire « non » ou bloquer.

## 7. Exemple pratique

Fiche de contrôle avant d'installer une application sur Android :

| Vérification | Bon signe | Mauvais signe |
|---|---|---|
| Source | Boutique officielle | Fichier reçu par message |
| Éditeur | Connu, cohérent | Nom étrange ou imitation |
| Permissions | Liées à la fonction | Demande SMS, contacts sans raison |
| Avis | Nombreux et variés | Peu d'avis très enthousiastes |
| Promesse | Réaliste | « Argent gratuit », « version payante offerte » |

Un seul mauvais signe suffit pour renoncer à l'installation.

## 8. Exercice d'application

Un employé de cybercafé trouve sur un ordinateur : des publicités qui s'ouvrent toutes seules, une barre d'outils inconnue dans le navigateur et un programme « Super Accelerator » que personne n'a installé sciemment. Il pense aussi qu'un client a branché une clé USB.

Identifiez les signes d'infection, la voie d'entrée probable et trois actions de protection pour l'avenir.

## 9. Quiz de compréhension

Passez le quiz affiché après la lecture. Revoyez les différences entre virus, ver, cheval de Troie et ransomware, les voies d'infection les plus courantes et la règle sur les applications hors boutique officielle. Visez 60 % ou plus.

## 10. Correction expliquée

- **Signes** : publicités intempestives (publiciel), barre d'outils inconnue, programme inconnu installé.
- **Voie probable** : installation d'un logiciel gratuit ou clé USB d'un client. Dans un cybercafé, les clés sont une voie fréquente.
- **Protection** : (1) comptes d'utilisateur sans droit d'installation pour les clients, (2) analyse des clés USB, (3) mises à jour régulières et antivirus à jour. Ajouter une sauvegarde des fichiers de gestion.

L'important est de relier signe, cause et mesure.

## 11. Résumé

- Malware = logiciel conçu pour nuire ; virus n'en est qu'un type.
- Ver, cheval de Troie, espion, publiciel et ransomware ont des effets différents.
- Les infections viennent surtout d'une action humaine : lien, pièce jointe, installation douteuse.
- Défenses : boutique officielle, mises à jour, permissions limitées, sauvegardes, antivirus.
- On ne paie jamais en comptant sur la restitution des fichiers.

## 12. Évaluation finale

Réussissez le quiz à 60 % minimum. Puis réfléchissez :

1. Quelles applications de votre téléphone ont des permissions que vous ne comprenez pas ?
2. Avez-vous déjà reçu un fichier à installer ? Qu'avez-vous fait ?
3. Si vos fichiers étaient bloqués demain, de quelle sauvegarde disposeriez-vous ?
4. Comment expliqueriez-vous la règle « pas d'.apk reçu par message » à un proche ?

=====DIAGRAM=====
flowchart LR
    A["Message ou fichier piégé"] --> B["Action : clic ou installation"]
    B --> C["Le malware s'active"]
    C --> D["Vol, blocage ou espionnage"]
    B -.-> E["Défense : refuser et vérifier"]
    C -.-> F["Défense : antivirus et mises à jour"]
    D -.-> G["Défense : sauvegarde"]
=====EXERCISE=====
title: Associer type de malware et comportement
-----STATEMENT-----
Associez chaque description au bon type (virus, ver, cheval de Troie, logiciel espion, ransomware) :

1. Une application « lampe de poche » qui envoie en secret vos contacts.
2. Un programme qui se copie seul d'un ordinateur à l'autre du réseau de l'école.
3. Un message affiché : « Vos fichiers sont chiffrés, payez 50 000 FCFA ».
4. Un programme qui note ce que vous tapez et le transmet.
5. Un fichier qui infecte d'autres fichiers quand on l'ouvre.
-----SOLUTION-----
1. **Cheval de Troie** : il se présente comme utile mais cache une fonction nuisible.
2. **Ver** : il se propage seul via le réseau.
3. **Ransomware** : il bloque les fichiers et demande une rançon.
4. **Logiciel espion** : il observe et transmet des informations.
5. **Virus** : il s'attache à des fichiers et se copie à leur ouverture.

La distinction aide à choisir la réaction : le ransomware appelle la sauvegarde, l'espion le changement de mots de passe depuis un appareil sain.
=====EXERCISE=====
title: Décider devant un fichier suspect
-----STATEMENT-----
Aïssata reçoit d'un numéro inconnu : « Bonjour, voici la facture de votre commande » avec un fichier « facture.zip ». Elle n'a rien commandé. Elle hésite. Une amie lui conseille de l'ouvrir « juste pour voir ».

1. Listez trois éléments suspects.
2. Dites ce qu'elle doit faire et ne pas faire.
3. Si elle a déjà ouvert le fichier, quels premiers gestes ?
-----SOLUTION-----
1. **Suspects** : expéditeur inconnu ; commande jamais passée ; fichier compressé (.zip) qui peut cacher un programme ; message générique sans nom.
2. **À faire** : ne pas ouvrir, supprimer le message, bloquer le numéro. **À ne pas faire** : ouvrir « pour voir », transférer le fichier à d'autres.
3. **Si ouvert** : couper les données mobiles et le Wi-Fi, lancer une analyse antivirus, vérifier les applications installées, changer ses mots de passe depuis un autre appareil sain et prévenir son entourage. Si des comptes d'argent sont concernés, contacter le service client officiel de l'opérateur.
=====QUIZ=====
Q: Quel type de malware bloque vos fichiers et réclame de l'argent ?
- Le ver
- Le logiciel espion
* Le ransomware
- Le publiciel
E: Le ransomware (rançongiciel) rend les fichiers inaccessibles et demande un paiement.

Q: Quelle habitude réduit le plus le risque lié aux applications Android ?
- Installer les fichiers .apk reçus d'amis
* Installer depuis la boutique officielle et vérifier les permissions
- Désactiver les mises à jour pour gagner des données
- Installer des versions « gratuites » de logiciels payants
E: Les boutiques officielles filtrent une partie des applications dangereuses, et les permissions révèlent les comportements suspects.

Q: Qu'est-ce qui distingue un ver d'un virus ?
- Le ver ne cause jamais de dégâts
* Le ver se propage seul via un réseau
- Le ver n'existe que sur téléphone
- Le ver est un antivirus
E: Un ver se déplace de lui-même d'un appareil à l'autre, alors qu'un virus a besoin qu'on ouvre un fichier infecté.

Q: Un ami vous envoie un fichier inattendu avec un message bizarre. Que faire ?
- L'ouvrir pour vérifier
* Le contacter par un autre moyen pour confirmer, sans ouvrir le fichier
- Le transférer à d'autres amis
- Répondre en donnant votre mot de passe
E: Le compte de votre ami peut avoir été utilisé par un tiers. La confirmation par un autre canal est sûre.

Q: Pourquoi ne faut-il pas compter sur le paiement d'une rançon ?
- Parce que c'est toujours moins cher
* Parce que la restitution n'est pas garantie et que cela encourage la fraude
- Parce que la loi l'interdit toujours
- Parce que le paiement détruit le téléphone
E: Aucun engagement n'est fiable, et le paiement finance de nouvelles fraudes.

Q: Quelle mesure protège le mieux contre la perte de données due à un ransomware ?
- Un fond d'écran sécurisé
- Un mot de passe sur le Wi-Fi uniquement
* Une sauvegarde régulière stockée hors de l'appareil
- Éteindre le téléphone la nuit
E: Avec une copie hors de l'appareil, on restaure ses fichiers sans payer.

Q: Une application de lampe de poche demande l'accès à vos SMS et contacts. Que penser ?
- C'est normal
- C'est obligatoire pour l'éclairage
* La demande est incohérente et peut être un signe de malveillance
- Cela accélère la lampe
E: Les permissions doivent correspondre à la fonction de l'application.
