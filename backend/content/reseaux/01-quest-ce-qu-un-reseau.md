---
module: Fondamentaux des réseaux
title: Qu'est-ce qu'un réseau ?
minutes: 25
---
# Qu'est-ce qu'un réseau ?

## 1. Présentation de la notion

Bienvenue dans la formation « Réseaux informatiques ». Aucun prérequis technique n'est exigé, mais il est utile d'avoir suivi les premiers chapitres de la formation « Introduction à l'informatique » : vous y avez vu ce qu'est un ordinateur, une donnée et un logiciel.

Quand vous envoyez un message à un parent, quand vous consultez votre solde Orange Money ou quand un cybercafé imprime un document depuis plusieurs postes, des appareils se parlent. Ils ne le font pas par magie : ils sont **reliés entre eux**, par des câbles, des ondes radio ou des fibres, et ils suivent des règles communes pour se comprendre.

Dans ce chapitre, vous allez découvrir ce qu'est un réseau, à quoi il sert, comment on classe les réseaux selon leur taille (PAN, LAN, MAN, WAN) et ce qu'est exactement Internet.

## 2. Définition simple

Un **réseau informatique** est un ensemble d'appareils (ordinateurs, téléphones, imprimantes, serveurs) **reliés entre eux** pour **échanger des données** et **partager des ressources**.

Quelques mots à connaître dès maintenant :

- **Un hôte** (ou machine) : tout appareil connecté au réseau.
- **Un serveur** : une machine qui fournit un service aux autres (par exemple, stocker des fichiers).
- **Un client** : une machine qui demande ce service.
- **Un support de transmission** : ce qui transporte les signaux (câble, fibre optique, ondes radio).
- **Un protocole** : un ensemble de règles de communication, comme une langue commune.

## 3. Explication approfondie

### Pourquoi relier des machines ?

Un réseau permet de :

- **partager du matériel** : une seule imprimante pour tout un bureau ;
- **partager des fichiers** : un même document accessible à plusieurs personnes ;
- **partager une connexion Internet** : un seul abonnement pour plusieurs appareils ;
- **communiquer** : messagerie, appels, visioconférence ;
- **centraliser les données** : une base de clients stockée à un seul endroit.

### Classification par taille

On classe les réseaux selon la distance qu'ils couvrent.

| Type | Nom complet | Portée | Exemple |
|---|---|---|---|
| PAN | Personal Area Network | Quelques mètres | Téléphone et écouteurs Bluetooth |
| LAN | Local Area Network | Un local, un bâtiment | Réseau d'une école ou d'un cybercafé |
| MAN | Metropolitan Area Network | Une ville | Réseau reliant plusieurs agences d'une banque à Bamako |
| WAN | Wide Area Network | Pays, continents | Réseau d'un opérateur télécom |

Le **LAN** (réseau local) est le plus important à comprendre pour débuter. Il appartient en général à une seule organisation, qui le gère elle-même.

### Le WAN et Internet

Un **WAN** relie des réseaux éloignés, souvent grâce à des liaisons louées à des opérateurs. **Internet** est un cas particulier : c'est **le réseau des réseaux**. Il relie des millions de réseaux (LAN, MAN, WAN) appartenant à des entreprises, des écoles, des États et des opérateurs, qui acceptent tous d'utiliser les mêmes protocoles.

Attention à une confusion fréquente : **Internet n'est pas le Web**. Le Web (les sites que vous visitez dans un navigateur) n'est qu'un service qui fonctionne sur Internet. La messagerie, les appels par application et le transfert de fichiers sont d'autres services.

### Réseau filaire et réseau sans fil

- **Filaire** : câble en cuivre (paires torsadées) ou fibre optique. Plus stable et plus rapide en général.
- **Sans fil** : ondes radio (Wi-Fi, Bluetooth, réseau mobile). Plus pratique, mais sensible aux obstacles et aux interférences.

### Deux grands modèles d'organisation

- **Client-serveur** : un ou plusieurs serveurs centralisent les services. Exemple : une coopérative stocke ses fichiers sur un ordinateur central.
- **Poste à poste** (peer-to-peer) : chaque machine peut être ccliente et serveuse. Exemple : deux téléphones qui s'échangent un fichier directement.

### Les ressources partagées en pratique

Dans un petit réseau local, plusieurs choses sont partagées sans que l'on y pense : l'imprimante, un dossier commun, la connexion Internet et parfois une base de données. Chaque ressource partagée a un coût de gestion : il faut décider qui y a accès, qui peut la modifier et qui la surveille. Un réseau bien conçu ne sert donc pas seulement à relier des machines ; il organise aussi les droits des utilisateurs.

## 4. Pourquoi cette notion est-elle importante ?

Presque tous les services numériques modernes reposent sur un réseau : mobile money, vente en ligne, école à distance, administration. Comprendre les réseaux vous aide à :

- choisir le bon matériel pour une boutique ou une école ;
- comprendre pourquoi une connexion est lente ou coupée ;
- sécuriser vos appareils ;
- évoluer vers des métiers comme technicien réseau ou administrateur système.

## 5. Exemple concret de la vie quotidienne

Moussa tient un cybercafé à Bamako avec huit ordinateurs et une imprimante. Tous les postes sont reliés à un petit boîtier qui distribue la connexion. Voici ce que cela permet :

1. Les huit postes partagent **une seule imprimante** : c'est un **LAN**.
2. Le boîtier est relié à un opérateur : le cybercafé accède à Internet, donc à un **WAN**.
3. Le téléphone de Moussa est relié à ses écouteurs Bluetooth : c'est un **PAN**.

Sans réseau, Moussa aurait besoin de huit abonnements Internet et de huit imprimantes.

## 6. Schéma

Le schéma montre un réseau local relié à Internet. Lisez-le de gauche à droite : les postes du cybercafé se connectent au boîtier, qui est relié à l'opérateur, puis à Internet. Les services (sites, messagerie) se trouvent de l'autre côté.

## 7. Exemple pratique

Observez votre téléphone. Allez dans les réglages et regardez comment il est connecté :

- connecté au **Wi-Fi** : vous êtes sur un LAN (la maison, le cybercafé), qui lui-même accède à Internet ;
- connecté en **données mobiles** : vous passez directement par le réseau de l'opérateur (un grand WAN), puis Internet ;
- **Bluetooth** actif avec un casque : vous utilisez un PAN.

Un même téléphone peut donc appartenir à plusieurs réseaux en même temps.

## 8. Exercice d'application

Une école de Ségou possède une salle informatique de 10 ordinateurs reliés entre eux, un directeur qui synchronise son téléphone avec ses écouteurs et un lien vers le ministère de l'éducation dans une autre région. Classez chacune de ces trois situations : PAN, LAN ou WAN.

## 9. Quiz de compréhension

Vous avez lu les bases : définition d'un réseau, classification PAN, LAN, MAN, WAN et nature d'Internet. Avant de passer au quiz affiché après cette lecture, revoyez la différence entre Internet et le Web, ainsi que la différence entre client et serveur. Visez au moins 60 % de réussite.

## 10. Correction expliquée

- La salle de 10 ordinateurs reliés entre eux dans un seul bâtiment est un **LAN**.
- Les écouteurs reliés au téléphone du directeur, sur quelques mètres, forment un **PAN**.
- Le lien vers le ministère, dans une autre région, relie des réseaux éloignés : c'est un **WAN**.

Le critère est toujours la **portée** : quelques mètres, un bâtiment, une ville ou un pays.

## 11. Résumé

- Un réseau relie des appareils pour échanger des données et partager des ressources.
- PAN (quelques mètres), LAN (bâtiment), MAN (ville), WAN (pays et au-delà).
- Internet est le réseau des réseaux ; le Web n'en est qu'un service.
- Client-serveur et poste à poste sont deux façons d'organiser un réseau.
- Un protocole est un ensemble de règles communes de communication.

## 12. Évaluation finale

Réussissez le quiz avec **60 % au minimum** pour valider ce chapitre. Si ce n'est pas le cas, relisez les étapes 2 et 3, puis recommencez.

Questions de réflexion :

1. Quels réseaux utilisez-vous dans une journée ordinaire ?
2. Dans votre quartier, qui possède un LAN ? Quels bénéfices en tire-t-il ?
3. Pourquoi dit-on qu'Internet est un « réseau de réseaux » ?
4. Quel serait l'inconvénient d'un réseau poste à poste pour une grande entreprise ?

=====DIAGRAM=====
flowchart LR
    A["Postes du cybercafe"] --> B["Boitier reseau"]
    C["Imprimante"] --> B
    B --> D["Operateur"]
    D --> E["Internet"]
    E --> F["Sites web"]
    E --> G["Messagerie"]
=====EXERCISE=====
title: Classer des réseaux
-----STATEMENT-----
Pour chaque situation, indiquez s'il s'agit d'un PAN, d'un LAN, d'un MAN ou d'un WAN :

1. Un téléphone qui envoie une photo à un autre téléphone par Bluetooth.
2. Les trois ordinateurs d'un atelier de couture reliés à une même imprimante.
3. Les agences d'une banque réparties dans les communes de Bamako.
4. Le réseau d'un opérateur télécom qui couvre tout le pays.
-----SOLUTION-----
1. **PAN** : portée de quelques mètres, appareils d'une seule personne.
2. **LAN** : un seul local, une seule organisation.
3. **MAN** : plusieurs sites répartis dans une même ville.
4. **WAN** : couverture étendue à tout un pays.

Méthode : demandez-vous d'abord quelle distance le réseau couvre, puis qui le gère.
=====EXERCISE=====
title: Client ou serveur ?
-----STATEMENT-----
Dans une coopérative, un ordinateur central stocke les fichiers de tous les membres. Aïssata, depuis son poste, ouvre un fichier de comptabilité. Identifiez le client et le serveur, puis expliquez en deux phrases l'avantage de ce modèle et un inconvénient possible.
-----SOLUTION-----
Le **serveur** est l'ordinateur central, qui détient les fichiers et fournit le service. Le **client** est le poste d'Aïssata, qui demande le fichier.

Avantage : les fichiers sont centralisés, donc tout le monde voit la même version et on peut faire une sauvegarde unique.

Inconvénient : si le serveur tombe en panne ou si l'électricité est coupée, plus personne n'accède aux fichiers. Il faut donc prévoir une sauvegarde et, si possible, un onduleur.
=====QUIZ=====
Q: Qu'est-ce qu'un réseau informatique ?
- Un logiciel de traitement de texte
* Un ensemble d'appareils reliés pour échanger des données et partager des ressources
- Un seul ordinateur très puissant
- Un type de câble électrique
E: Un réseau relie plusieurs appareils afin qu'ils puissent communiquer et partager imprimantes, fichiers ou connexion Internet.

Q: Quel type de réseau couvre un seul bâtiment comme une école ?
- PAN
- WAN
* LAN
- MAN
E: Le LAN (réseau local) couvre un local ou un bâtiment, et appartient en général à une seule organisation.

Q: Quelle affirmation sur Internet est exacte ?
- Internet et le Web sont exactement la même chose
- Internet est un réseau unique appartenant à une seule entreprise
* Internet est un réseau de réseaux sur lequel fonctionne le Web
- Internet est un logiciel installé sur le téléphone
E: Internet relie des millions de réseaux ; le Web n'est qu'un des services qui fonctionnent dessus, avec la messagerie par exemple.

Q: Des écouteurs Bluetooth reliés à un téléphone forment généralement :
* Un PAN
- Un MAN
- Un WAN
- Un LAN d'entreprise
E: Le Bluetooth sert à relier quelques appareils personnels sur quelques mètres : c'est un réseau personnel, ou PAN.

Q: Dans le modèle client-serveur, que fait le serveur ?
- Il demande toujours les services
- Il fournit un service aux clients
- Il remplace le câble
- Il n'existe que sur téléphone
E: Le serveur fournit un service (fichiers, pages web, impression) aux machines clientes qui le demandent.

Q: Qu'est-ce qu'un protocole ?
- Un type d'ordinateur
- Un câble à fibre optique
- Un abonnement à un opérateur
* Un ensemble de règles de communication communes
E: Un protocole est comme une langue commune : il définit comment les appareils échangent leurs données pour se comprendre.
