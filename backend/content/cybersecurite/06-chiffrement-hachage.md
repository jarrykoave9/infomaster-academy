---
module: Se protéger
title: Chiffrement et hachage
minutes: 25
---
# Chiffrement et hachage

## 1. Présentation de la notion

Quand vous envoyez un message ou payez en ligne, vos données traversent des réseaux que vous ne contrôlez pas : la connexion mobile, le Wi-Fi du cybercafé, les serveurs des opérateurs. Comment s'assurer que personne ne peut les lire en route ? Grâce au **chiffrement**.

Ce chapitre explique le chiffrement et le hachage, deux outils différents, puis le sens du **cadenas** dans le navigateur. Il prolonge « Les principes de la sécurité » (confidentialité et intégrité) et « Mots de passe, gestionnaires et authentification multifacteur ».

## 2. Définition simple

- **Chiffrer** : transformer une information lisible (texte clair) en une forme illisible (texte chiffré), à l'aide d'une **clé**. Avec la bonne clé, on **déchiffre** pour retrouver l'original.
- **Hacher** : calculer une **empreinte** de longueur fixe à partir d'une donnée. On ne peut pas retrouver la donnée à partir de l'empreinte.

Différence essentielle : le chiffrement est **réversible** (avec la clé), le hachage est **à sens unique**.

## 3. Explication approfondie

### Le chiffrement symétrique

Une **même clé** sert à chiffrer et à déchiffrer. C'est rapide, adapté aux grandes quantités de données. Problème : comment transmettre la clé en sécurité à l'autre personne ?

Image : un cadenas avec une seule clé en plusieurs exemplaires. Si vous donnez la clé en main propre, tout va bien ; si elle est interceptée, le cadenas est inutile.

### Le chiffrement asymétrique

Il utilise **deux clés liées** :
- une **clé publique**, que l'on peut diffuser ;
- une **clé privée**, que l'on garde secrète.

Ce qui est chiffré avec la clé publique ne peut être déchiffré qu'avec la clé privée correspondante. Image : une boîte aux lettres : tout le monde peut y déposer un courrier (clé publique), mais seul le propriétaire possède la clé pour l'ouvrir (clé privée).

| | Symétrique | Asymétrique |
|---|---|---|
| Clés | Une seule | Une paire (publique, privée) |
| Vitesse | Rapide | Plus lent |
| Usage typique | Chiffrer les données | Échanger des clés, prouver une identité |

Dans la pratique, les deux sont combinés : l'asymétrique sert à se mettre d'accord sur une clé, puis la clé symétrique chiffre le reste.

### Le hachage

Une **fonction de hachage** transforme n'importe quelle donnée en une empreinte de taille fixe. Propriétés utiles :
- la même donnée donne toujours la même empreinte ;
- une petite modification change complètement l'empreinte ;
- on ne peut pas reconstituer la donnée à partir de l'empreinte.

Usages défensifs :
- **vérifier l'intégrité** d'un fichier téléchargé : on compare son empreinte à celle publiée par l'éditeur ;
- **stocker les mots de passe** : un service sérieux ne garde pas votre mot de passe mais son empreinte (avec des protections supplémentaires). Il compare l'empreinte de ce que vous saisissez.

Exemple exécutable en Python :

```python
import hashlib

def empreinte(texte):
    return hashlib.sha256(texte.encode("utf-8")).hexdigest()

print(empreinte("facture 25000"))
print(empreinte("facture 52000"))
print(len(empreinte("a")), len(empreinte("un texte beaucoup plus long")))
```

Résultat attendu : deux empreintes complètement différentes pour deux textes presque identiques, puis `64 64`. Peu importe la taille du texte, l'empreinte SHA-256 en écriture hexadécimale fait 64 caractères.

### Chiffrement ou hachage : quel outil pour quoi ?

| Besoin | Outil |
|---|---|
| Garder un message secret mais le relire | Chiffrement |
| Vérifier qu'un fichier n'a pas été modifié | Hachage |
| Stocker un mot de passe côté serveur | Hachage (avec protections) |
| Protéger une connexion | Chiffrement |

### HTTPS et le cadenas

**HTTP** est le protocole du web. **HTTPS** ajoute une couche de chiffrement : les échanges entre votre navigateur et le site sont chiffrés. Le **cadenas** à côté de l'adresse indique que la connexion est chiffrée et que le site a présenté un **certificat**, un justificatif d'identité délivré par une autorité de confiance.

Attention à ce que le cadenas **ne garantit pas** :
- Il ne signifie pas que le site est honnête : un site frauduleux peut aussi avoir HTTPS.
- Il garantit que la connexion est chiffrée et que l'adresse correspond au certificat.

Donc : vérifiez **toujours l'adresse** (voir « Phishing et ingénierie sociale ») et pas seulement le cadenas. Si le navigateur affiche un avertissement de certificat, **ne passez pas outre** sur un site où vous saisissez des données sensibles.

### Chiffrement de bout en bout

Dans une messagerie à **chiffrement de bout en bout**, seuls l'expéditeur et le destinataire peuvent lire le message : ni le réseau ni le service ne le voient en clair. C'est le cas de plusieurs messageries courantes, mais la protection ne vaut que si vos appareils et vos comptes sont eux-mêmes sécurisés.

### Chiffrement du téléphone

Les téléphones récents chiffrent leur stockage quand un verrouillage est activé. Sans code de verrouillage, cette protection est moins utile. Voir « Sécuriser son téléphone et ses comptes ».

## 4. Pourquoi cette notion est-elle importante ?

Le chiffrement protège la confidentialité même quand le réseau n'est pas sûr. Le hachage protège l'intégrité et la manière dont les services gardent les mots de passe. Sans eux, des paiements, des messages et des données de santé ou d'école circuleraient en clair.

Comprendre ces notions évite aussi les faux sentiments de sécurité : un cadenas ne dit pas que le site est honnête.

## 5. Exemple concret de la vie quotidienne

Kadiatou consulte son compte sur un site depuis un cybercafé. Elle regarde l'adresse : elle commence par `https://` et le cadenas est présent. Les données sont chiffrées entre l'ordinateur et le site, donc un voisin sur le même réseau ne lit pas son mot de passe en transit. Mais elle sait que l'ordinateur lui-même peut être partagé : elle se déconnecte et ne coche pas « rester connecté ».

## 6. Schéma

Le schéma suit un message chiffré : le texte clair est chiffré avec une clé, circule illisible, puis déchiffré à l'arrivée avec la clé adaptée. Un tiers qui intercepte le milieu du trajet ne voit qu'un texte illisible.

## 7. Exemple pratique

Vérifier un fichier téléchargé : l'éditeur fictif publie l'empreinte `ab12…ef90` de son installateur. Vous calculez l'empreinte du fichier reçu avec l'outil de votre système. Si les deux sont identiques, le fichier n'a pas été modifié. Sinon, ne l'ouvrez pas et retéléchargez depuis la source officielle.

Dans cet exemple, la comparaison d'empreintes protège l'**intégrité** : une seule différence suffit à signaler un problème.

## 8. Exercice d'application

Pour chaque besoin, dites s'il faut chiffrer ou hacher, et pourquoi : (a) envoyer un contrat à un client sans que d'autres le lisent ; (b) vérifier qu'un PDF n'a pas été modifié après envoi ; (c) permettre à un site de reconnaître un mot de passe sans le stocker.

## 9. Quiz de compréhension

Passez le quiz affiché après la lecture. Revoyez : réversible contre à sens unique, clé publique et clé privée, et ce que le cadenas garantit ou pas. Visez au moins 60 %.

## 10. Correction expliquée

- **(a)** Chiffrer : le client doit pouvoir lire le contrat avec la bonne clé.
- **(b)** Hacher : on compare l'empreinte avant et après ; elle change si le fichier est modifié.
- **(c)** Hacher : le site garde l'empreinte, compare celle du mot de passe saisi, et ne conserve pas le mot de passe lui-même.

Retenez la règle : si l'on doit **retrouver** l'information, on chiffre ; si l'on veut seulement **vérifier**, on hache.

## 11. Résumé

- Chiffrer rend l'information illisible sans la clé et est réversible.
- Hacher produit une empreinte unique à sens unique.
- Symétrique : une clé ; asymétrique : paire publique et privée.
- HTTPS et cadenas chiffrent la connexion mais ne garantissent pas l'honnêteté du site.
- Le chiffrement de bout en bout limite la lecture aux deux personnes concernées.

## 12. Évaluation finale

Obtenez au moins 60 % au quiz. Puis réfléchissez :

1. Dans quels usages de votre quotidien le chiffrement vous protège-t-il déjà ?
2. Pourquoi un site frauduleux peut-il avoir un cadenas ?
3. Pourquoi est-il préférable qu'un site garde l'empreinte d'un mot de passe plutôt que le mot de passe ?
4. Comment contrôler un fichier téléchargé important ?

=====DIAGRAM=====
flowchart LR
    A["Texte clair"] --> B["Chiffrement avec une clé"]
    B --> C["Texte chiffré en transit"]
    C --> D["Déchiffrement avec la bonne clé"]
    D --> E["Texte clair reçu"]
    C -.-> F["Interception : texte illisible"]
=====EXERCISE=====
title: Chiffrer ou hacher ?
-----STATEMENT-----
Pour chaque situation, indiquez la meilleure technique et justifiez :

1. Une école veut envoyer les bulletins aux parents par e-mail sans qu'un tiers puisse les lire.
2. Une application veut détecter si un fichier de configuration a été modifié.
3. Une plateforme veut vérifier le mot de passe saisi sans le conserver en clair.
4. Deux collègues veulent échanger des messages privés sur une messagerie.
-----SOLUTION-----
1. **Chiffrement** : le parent doit pouvoir lire le bulletin avec une clé ou un mot de passe.
2. **Hachage** : on compare l'empreinte actuelle à l'empreinte de référence.
3. **Hachage** : on stocke l'empreinte et non le mot de passe ; on compare à la connexion.
4. **Chiffrement**, idéalement de bout en bout : seuls les deux correspondants lisent les messages.
=====EXERCISE=====
title: Évaluer la confiance accordée à un site
-----STATEMENT-----
Une amie vous dit : « Ce site de vente est sûr, il a un cadenas. » L'adresse est `https://promo-telephones-moins-chers.example.net`. Le site demande un paiement par mobile money avant livraison, sans coordonnées de vendeur ni avis.

1. Que garantit réellement le cadenas ?
2. Quels autres éléments examiner ?
3. Quelle décision prenez-vous ?
-----SOLUTION-----
1. Le cadenas garantit une **connexion chiffrée** vers ce site et un certificat valide pour cette adresse. Il ne garantit pas que le vendeur est honnête.
2. **À examiner** : ancienneté et réputation du site, coordonnées vérifiables, avis indépendants, prix anormalement bas, mode de paiement (paiement avant livraison sans recours), mentions légales.
3. **Décision prudente** : ne pas payer. Préférer un vendeur connu, la remise en main propre ou un paiement à la livraison. Le cadenas protège le transport, pas le contenu des promesses.
=====QUIZ=====
Q: Quelle propriété distingue le hachage du chiffrement ?
- Le hachage est réversible
* Le hachage est à sens unique
- Le hachage nécessite deux clés
- Le hachage ne produit jamais de résultat
E: Une empreinte ne permet pas de retrouver la donnée d'origine.

Q: Dans le chiffrement asymétrique, quelle clé garde-t-on secrète ?
- La clé publique
* La clé privée
- Les deux sont publiques
- Aucune
E: La clé privée reste secrète, la clé publique peut être diffusée.

Q: Que signifie le cadenas dans le navigateur ?
- Le site est forcément honnête
* La connexion est chiffrée et le certificat correspond à l'adresse
- Le site est gratuit
- Le site est officiel de l'État
E: Le cadenas concerne la connexion, pas la bonne foi du site.

Q: À quoi sert la comparaison d'empreintes d'un fichier téléchargé ?
- À accélérer le téléchargement
* À vérifier que le fichier n'a pas été modifié
- À le compresser
- À le supprimer
E: Si l'empreinte diffère, le fichier n'est pas identique à l'original.

Q: Que fait le chiffrement de bout en bout ?
- Il envoie le message à plus de personnes
* Il limite la lecture aux deux correspondants
- Il supprime le message après lecture
- Il remplace le mot de passe
E: Ni le réseau ni le service ne voient le message en clair.

Q: Pourquoi stocker l'empreinte d'un mot de passe plutôt que le mot de passe ?
- Pour économiser de la mémoire
* Pour ne pas conserver le mot de passe lisible
- Pour le rendre plus court
- Pour le partager
E: En cas de fuite, l'empreinte ne donne pas directement le mot de passe.

Q: Un navigateur affiche un avertissement de certificat sur un site de paiement. Que faire ?
* Quitter le site et ne rien saisir
- Cliquer sur continuer pour aller plus vite
- Donner quand même ses codes
- Actualiser dix fois
E: Un certificat invalide signifie que l'identité ou la protection du site n'est pas fiable.
