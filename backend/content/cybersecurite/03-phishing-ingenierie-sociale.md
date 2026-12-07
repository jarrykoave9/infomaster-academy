---
module: Comprendre les menaces
title: Phishing et ingénierie sociale
minutes: 25
---
# Phishing et ingénierie sociale

## 1. Présentation de la notion

La plupart des fraudes numériques ne cassent aucune machine : elles **trompent une personne**. Un message urgent, un appel d'un « agent », un lien qui ressemble à celui d'un service connu : on clique, on donne un code, et le mal est fait.

Ce chapitre apprend à **reconnaître** ces pièges avant d'agir. Il s'appuie sur « Les principes de la sécurité » et sur « Virus, ransomwares et autres logiciels malveillants » (un lien piégé peut installer un malware). Tous les messages donnés ici sont **fictifs**, destinés à s'entraîner.

## 2. Définition simple

L'**ingénierie sociale** est l'art de manipuler une personne pour qu'elle donne une information ou fasse une action qu'elle ne devrait pas faire.

Le **phishing** (hameçonnage) est la forme la plus courante : un faux message, imitant un organisme connu, qui pousse à cliquer sur un lien ou à donner des informations. Selon le canal, on parle de :
- **phishing** : par e-mail ;
- **smishing** : par SMS ;
- **vishing** : par appel vocal.

## 3. Explication approfondie

### Le ressort psychologique

Les fraudeurs jouent sur des émotions plus que sur la technique :

| Levier | Exemple de formule |
|---|---|
| Urgence | « Votre compte sera fermé dans 1 heure » |
| Peur | « Une opération suspecte a été détectée » |
| Cupidité | « Vous avez gagné un téléphone » |
| Autorité | « Message de la direction », « de l'opérateur » |
| Confiance | « C'est moi, ton cousin, j'ai changé de numéro » |
| Curiosité | « Regarde cette vidéo de toi » |

Le but est de vous faire **agir vite sans réfléchir**.

### Les indices d'un message piégé

1. **Expéditeur** : adresse ou numéro qui imite le vrai (une lettre changée), ou numéro inconnu qui prétend être un service officiel.
2. **Lien** : l'adresse affichée ne correspond pas au vrai site ; elle est raccourcie ou contient des mots en trop.
3. **Ton** : urgent, menaçant ou trop beau pour être vrai.
4. **Demande** : mot de passe, code reçu par SMS, code PIN, numéro de carte. **Un service sérieux ne demande jamais vos codes secrets.**
5. **Forme** : fautes, salutation générique (« Cher client »), logo flou.
6. **Pièce jointe inattendue** : facture, « document important ».

### Lire une adresse de site

Dans l'adresse `https://compte.mon-operateur.example.com/connexion`, la partie qui compte est celle juste avant la **fin de domaine**. Ici, le vrai domaine est `example.com` : `compte.mon-operateur` n'est qu'un sous-domaine, choisi par le propriétaire du domaine. Une adresse comme `mon-operateur.example-securite.net` n'appartient donc pas à « mon-operateur ». Dans le doute, **ne cliquez pas** : ouvrez vous-même l'application officielle ou tapez l'adresse connue.

### Les formes courantes d'ingénierie sociale

- **Faux support technique** : « Votre téléphone est infecté, donnez votre code pour le réparer. »
- **Faux proche en difficulté** : on prétend être un parent qui a besoin d'argent vite.
- **Faux recruteur ou faux gain** : « Payez des frais pour recevoir votre prix ou emploi. »
- **Hameçonnage ciblé** : message personnalisé avec votre nom ou votre entreprise.
- **Usurpation de la direction** : un faux message du chef demande un virement urgent.
- **Prétexte** : l'inconnu invente une histoire crédible pour obtenir des informations pas à pas.

### La méthode STOP

Devant un message qui demande une action sensible :

1. **S**topper : ne pas répondre dans l'urgence.
2. **T**ester l'expéditeur : ce numéro ou cette adresse est-il vraiment celui du service ?
3. **O**bserver les indices : lien, ton, demande de code, fautes.
4. **P**asser par un canal officiel : appeler le numéro connu ou ouvrir l'application soi-même.

### Ce qu'il ne faut jamais communiquer

Mot de passe, code PIN, code de validation reçu par SMS, réponse aux questions de sécurité, photo d'une pièce d'identité à un inconnu. Si une personne qui vous appelle vous demande un code qui vient d'arriver par SMS, c'est une alerte : ce code sert à **valider une action à votre nom**.

## 4. Pourquoi cette notion est-elle importante ?

Le phishing est souvent la porte d'entrée d'incidents graves : compte vidé, compte de messagerie volé, malware installé, fraude visant toute une entreprise. Aucun antivirus ne peut vous empêcher de **donner vous-même** un code.

Bonne nouvelle : le coup d'arrêt est gratuit. Prendre dix secondes pour vérifier suffit souvent à échouer le piège.

## 5. Exemple concret de la vie quotidienne

Fatoumata reçoit ce SMS fictif :

> « MOBILE-INFO : Votre compte sera suspendu dans 30 minutes. Confirmez vos données ici : http://verif-compte-mobile.example.net »

Elle remarque : urgence, expéditeur non identifié, lien étrange, demande de données. Elle ne clique pas, ouvre l'application officielle de son opérateur : aucune alerte. Elle supprime le SMS et le signale à l'opérateur.

## 6. Schéma

Le schéma montre le parcours d'un message suspect : on s'arrête, on vérifie, et seulement si tout est confirmé par un canal officiel, on agit. Dans tous les autres cas, on supprime et on signale.

## 7. Exemple pratique

Analyse d'un e-mail fictif :

```text
De : service-client@banque-securite.example.org
Objet : URGENT - Action requise sous 24h
Bonjour cher client,
Une connexion inhabituelle a été détectée. Cliquez ici pour
vérifier votre identité et entrez votre mot de passe.
```

| Indice | Observation |
|---|---|
| Salutation | « Cher client » : message générique |
| Urgence | « Sous 24h » |
| Demande | Mot de passe via un lien |
| Domaine | Ne correspond pas à un domaine officiel connu |

**Verdict** : tentative de phishing. Action : ne pas cliquer, signaler, vérifier via l'application officielle.

## 8. Exercice d'application

Vous recevez un appel : « Bonjour, ici le service sécurité de votre opérateur. Une fraude est en cours sur votre compte. Pour l'annuler, donnez-moi le code que vous venez de recevoir par SMS. »

Dites si c'est légitime, listez les indices et indiquez la bonne réaction.

## 9. Quiz de compréhension

Passez le quiz affiché après la lecture. Revoyez les leviers psychologiques (urgence, peur, cupidité), la règle « jamais de code à un tiers » et la méthode STOP. Visez au moins 60 %.

## 10. Correction expliquée

- **Légitime ?** Non, c'est du vishing.
- **Indices** : urgence, appel non sollicité, demande d'un code reçu par SMS, ce code servant à valider une action. Un vrai service ne demande jamais ce code.
- **Réaction** : raccrocher sans donner aucun code, puis appeler vous-même le numéro officiel de l'opérateur pour vérifier. Si le code a déjà été donné, appliquez « Réagir à un incident ».

## 11. Résumé

- Le phishing et l'ingénierie sociale trompent des personnes, pas des machines.
- Leviers : urgence, peur, cupidité, autorité, confiance.
- Indices : expéditeur, lien, ton, demande de code, fautes.
- Ne jamais donner mot de passe, PIN ou code SMS.
- Méthode STOP : stopper, tester, observer, passer par un canal officiel.

## 12. Évaluation finale

Obtenez au moins 60 % au quiz. Puis réfléchissez :

1. Quel message suspect avez-vous déjà reçu ? Quels indices pouviez-vous y voir ?
2. Quel est le canal officiel pour joindre votre opérateur ou votre banque ?
3. Comment expliqueriez-vous à une personne âgée de votre famille de ne jamais donner un code SMS ?
4. Quelles émotions vous mettent le plus facilement sous pression ?

=====DIAGRAM=====
flowchart TD
    A["Message ou appel suspect"] --> B["Stopper : pas de réponse immédiate"]
    B --> C["Observer : lien, ton, demande de code"]
    C --> D{"Demande de code ou d'argent ?"}
    D -->|"Oui"| E["Ne rien donner"]
    D -->|"Non"| F["Vérifier par canal officiel"]
    E --> G["Supprimer et signaler"]
    F --> H["Agir seulement si confirmé"]
=====EXERCISE=====
title: Analyser trois messages fictifs
-----STATEMENT-----
Pour chaque message fictif, dites « suspect » ou « probablement légitime » et justifiez :

A. SMS : « Félicitations ! Vous avez gagné 500 000 FCFA. Envoyez 5 000 FCFA de frais pour recevoir votre gain. »

B. Notification de l'application officielle de votre opérateur : « Votre forfait expire demain. »

C. E-mail : « Direction : virement urgent de 800 000 FCFA à effectuer ce soir sur ce numéro, ne parlez de ceci à personne. »
-----SOLUTION-----
**A. Suspect.** Un gain que vous n'avez jamais tenté de gagner et des frais à payer d'avance : schéma classique d'arnaque. Un vrai gain n'exige pas de paiement préalable.

**B. Probablement légitime.** Elle apparaît dans l'application officielle, ne demande ni code ni argent immédiat, et vous pouvez vérifier dans l'application.

**C. Suspect.** Usurpation de la direction : urgence, montant élevé, secret demandé. Il faut vérifier par un autre canal (appeler la direction sur son numéro connu) avant tout virement.
=====EXERCISE=====
title: Vérifier des adresses de sites
-----STATEMENT-----
Votre opérateur fictif s'appelle « Sahel Mobile » et son site officiel est `sahelmobile.example.ml`. Parmi ces adresses, lesquelles méritent la méfiance ?

1. `https://sahelmobile.example.ml/connexion`
2. `https://sahelmobile.example.ml.verification-compte.example.net`
3. `https://sahe1mobile.example.ml`
4. `https://support.sahelmobile.example.ml`

Expliquez, puis dites quel geste adopter.
-----SOLUTION-----
1. **Correcte** : le domaine est bien `sahelmobile.example.ml`.
2. **Suspecte** : le vrai domaine est `verification-compte.example.net` ; `sahelmobile.example.ml` n'est qu'un préfixe trompeur.
3. **Suspecte** : un « l » est remplacé par le chiffre 1.
4. **Correcte** : `support` est un sous-domaine du domaine officiel.

**Geste** : ne pas cliquer sur un lien reçu, taper l'adresse connue ou ouvrir l'application officielle.
=====QUIZ=====
Q: Que désigne le « smishing » ?
- Le phishing par e-mail
* Le phishing par SMS
- Le phishing par appel vocal
- Une sauvegarde de SMS
E: Le smishing est une tentative d'hameçonnage par SMS.

Q: Un « agent » vous appelle et demande le code reçu par SMS. Que faire ?
- Le donner s'il connaît votre nom
* Raccrocher et rappeler le numéro officiel
- Le donner partiellement
- Le noter dans un message
E: Ce code valide une action à votre nom. Aucun service sérieux ne le demande.

Q: Quel signal est le plus typique du phishing ?
- Une adresse très courte
* Un message urgent demandant des informations sensibles via un lien
- Un message écrit sans faute
- Une notification dans l'application officielle
E: L'urgence combinée à une demande sensible est la signature classique du piège.

Q: Pourquoi les fraudeurs créent-ils une urgence ?
- Pour économiser du temps
* Pour vous empêcher de réfléchir et de vérifier
- Pour protéger vos données
- Pour tester votre connexion
E: La pression pousse à agir avant de vérifier.

Q: Dans `https://compte.banque.example.net.verif.example.org`, quel est le vrai domaine ?
- compte.banque
- banque.example.net
* verif.example.org
- compte
E: On lit le domaine à la fin, juste avant la dernière partie : `example.org` est le domaine, les mots précédents ne sont que des sous-domaines.

Q: Un message de la « direction » demande un virement secret et urgent. Quelle est la meilleure réaction ?
- Exécuter rapidement pour ne pas déplaire
* Vérifier par un autre canal avant toute action
- Répondre en donnant votre mot de passe
- Transférer le message à tous
E: La vérification par un autre canal est la défense principale contre l'usurpation d'identité.

Q: Que signifie la lettre « T » de la méthode STOP ?
- Télécharger
* Tester l'expéditeur
- Taper le code
- Transférer
E: On vérifie que l'expéditeur est bien celui qu'il prétend être.

Q: Quelle information ne devez-vous jamais communiquer à un tiers ?
- Le nom de votre quartier
* Un code de validation reçu par SMS
- La date d'un événement public
- Le nom de votre école
E: Un code de validation sert d'autorisation personnelle pour une opération.
