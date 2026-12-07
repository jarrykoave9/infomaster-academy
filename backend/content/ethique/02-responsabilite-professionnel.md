---
module: Fondements de l'éthique numérique
title: La responsabilité du professionnel et du développeur
minutes: 25
---
# La responsabilité du professionnel et du développeur

## 1. Présentation de la notion

Prérequis : le chapitre « Qu'est-ce que l'éthique informatique ? » (morale, droit, déontologie).

Un développeur d'application, un technicien réseau, un gérant de cybercafé, un administrateur de système scolaire : tous ont un pouvoir particulier. Ils savent comment les systèmes fonctionnent, souvent mieux que les utilisateurs. Ils peuvent donc protéger, mais aussi nuire, volontairement ou par négligence.

Ce chapitre explique ce qu'on attend d'un professionnel du numérique : compétence, honnêteté, respect des données, prise en compte des effets de son travail. Il s'adresse aussi aux apprenants, car vos premiers projets (un site, une application pour un atelier de couture, une base de clients) engagent déjà votre responsabilité.

## 2. Définition simple

- **Responsabilité** : le fait de devoir répondre de ses actes et de leurs conséquences.
- **Professionnel** : une personne qui exerce un métier en échange d'une rémunération, avec des compétences reconnues.
- **Code de conduite (ou charte)** : un document qui énonce les principes qu'une organisation ou une profession demande de respecter.
- **Conflit d'intérêts** : situation où votre intérêt personnel risque d'influencer une décision que vous devez prendre dans l'intérêt d'un client ou du public.
- **Lanceur d'alerte** : personne qui signale de bonne foi un danger ou une faute grave dont elle a connaissance.

## 3. Explication approfondie

### Les trois niveaux de responsabilité

1. **Envers le client ou l'employeur** : livrer un travail conforme, honnête sur les délais et les limites, protéger les informations confidentielles.
2. **Envers les utilisateurs** : un utilisateur ne voit pas le code. Il fait confiance. Le professionnel doit éviter de lui nuire (données mal protégées, fonctions trompeuses).
3. **Envers la société** : certains systèmes touchent la santé, l'argent, la sécurité ou l'éducation de nombreuses personnes.

### Les principes généralement reconnus

De nombreux codes de conduite professionnels dans le monde reprennent des idées proches. Vous les retrouverez sous des formulations variées.

- **Compétence** : n'accepter que des travaux que l'on sait réaliser, ou le dire clairement et se former.
- **Honnêteté** : ne pas promettre l'impossible, ne pas cacher une faille connue.
- **Confidentialité** : ne pas divulguer les informations d'un client ou d'utilisateurs.
- **Intégrité** : refuser la corruption, les pots-de-vin, les faux rapports.
- **Prise en compte des conséquences** : se demander qui peut être lésé par le système.
- **Respect de la loi** et des droits d'autrui.

### Quand le code est une décision éthique

Un logiciel n'est jamais neutre : chaque choix de conception est une décision.

| Choix de conception | Question éthique |
|---|---|
| Collecter beaucoup de données | Sont-elles vraiment nécessaires ? |
| Cacher une option de désabonnement | Respecte-t-on la liberté de l'utilisateur ? |
| Stocker un mot de passe en clair | Protège-t-on correctement la personne ? |
| Ne pas tester sur de vieux téléphones | Exclut-on une partie du public ? |

Le principe de **minimisation** est utile : ne collecter que ce qui est nécessaire au service rendu.

### Négligence, erreur et faute

- Une **erreur** honnête arrive à tout le monde. L'important est de la reconnaître, la corriger et prévenir les personnes touchées.
- La **négligence** est l'absence de précautions normales (aucune sauvegarde, aucun test, mot de passe d'administrateur laissé par défaut).
- La **faute intentionnelle** est un acte voulu pour nuire ou pour tromper.

Cette distinction compte pour juger une responsabilité, mais elle ne dispense jamais de réparer ni d'informer.

### Les pressions du métier

Le professionnel subit des pressions : délais courts, budget réduit, demande d'un supérieur. Exemples fictifs : « Livrez ce soir, on testera plus tard » ou « Gardez toutes les données, ça pourra servir ». Une attitude éthique consiste à :

1. identifier clairement le risque ;
2. le **documenter** par écrit (courriel, note) ;
3. proposer une alternative réaliste (version minimale sécurisée, livraison en deux étapes) ;
4. escalader vers un responsable si le risque est grave.

### Le cas de l'alerte

Quand un danger sérieux est ignoré par la hiérarchie, certains professionnels envisagent de le signaler à l'extérieur. C'est un sujet délicat : il engage des risques personnels et des règles de confidentialité. Les protections prévues pour les lanceurs d'alerte varient d'un pays à l'autre ; il faut se renseigner dans les textes officiels et, au besoin, auprès d'un conseil juridique qualifié. Nous nous limitons ici à présenter le dilemme : fidélité à l'employeur d'un côté, protection du public de l'autre.

## 4. Pourquoi cette notion est-elle importante ?

- Les utilisateurs ne peuvent pas vérifier eux-mêmes la sécurité d'une application. Ils font confiance au professionnel.
- Une négligence dans un système de paiement ou de dossiers scolaires peut toucher des centaines de personnes.
- La réputation est un capital : un professionnel sérieux est recommandé.
- Les bonnes habitudes se prennent dès l'apprentissage : sauvegarder, tester, documenter.

## 5. Exemple concret de la vie quotidienne

Kadiatou crée pour une coopérative de femmes un petit tableau de suivi des cotisations. Elle y met les noms, numéros de téléphone et montants de chacune. Elle partage le fichier à toutes les adhérentes par un lien ouvert, « pour aller plus vite ».

Problème : n'importe qui possédant le lien peut voir les montants et les numéros. Une adhérente est contactée par un inconnu. Kadiatou a agi sans mauvaise intention, mais sans précaution.

Une démarche responsable aurait été : limiter l'accès aux seules personnes concernées, n'afficher à chacune que ses propres informations, expliquer à la coopérative où sont stockées les données, et prévoir une sauvegarde.

## 6. Schéma

Le schéma représente un arbre de décision simple pour un professionnel recevant une demande douteuse. Lisez-le de haut en bas : on vérifie d'abord la légalité, puis le risque pour les personnes, puis on cherche une alternative avant de refuser ou d'alerter.

## 7. Exemple pratique

Une checklist de responsabilité à utiliser avant de livrer un petit projet.

```text
[ ] J'ai collecté uniquement les données utiles.
[ ] Les mots de passe ne sont jamais stockés en clair.
[ ] L'accès est limité aux personnes autorisées.
[ ] J'ai testé sur un téléphone modeste et avec une connexion lente.
[ ] J'ai une sauvegarde et un plan en cas de panne.
[ ] J'ai expliqué au client ce que le système ne fait PAS.
[ ] J'ai noté par écrit les risques connus.
```

Application : Ibrahima livre une application de prise de rendez-vous pour un salon de coiffure. Il coche chaque ligne et découvre qu'il n'a pas testé sur un téléphone d'entrée de gamme. Il corrige avant de livrer.

## 8. Exercice d'application

Un patron demande à Seydou, technicien dans un magasin, d'installer sur les téléphones vendus un petit programme qui envoie secrètement la position des clients à un partenaire, sans les prévenir. Le patron dit : « Tout le monde le fait, et ça rapporte. » Que doit faire Seydou ? Listez trois étapes de réponse responsable.

## 9. Quiz de compréhension

Passez maintenant le quiz. Revoyez avant : les trois niveaux de responsabilité (client, utilisateur, société), la différence entre erreur, négligence et faute, et le principe de minimisation des données. Visez au moins 60 % de réussite.

## 10. Correction expliquée

1. **Identifier le problème** : collecter la position sans informer les personnes touche leur vie privée et leur confiance. Seydou doit aussi se demander si cette pratique est encadrée par les lois sur les données personnelles de son pays (textes officiels à consulter ; aucun conseil juridique ici).
2. **Documenter et exposer le risque** : il explique au patron, par écrit, que cela expose le magasin à des plaintes, à une perte de confiance et à des sanctions possibles.
3. **Proposer une alternative** : une version où les clients sont informés et donnent un accord clair, ou pas de collecte du tout.

Si le patron insiste, Seydou peut refuser, demander conseil à une personne qualifiée ou à un organisme compétent, tout en étant conscient de ses propres risques professionnels. L'argument « tout le monde le fait » ne justifie pas un acte : la fréquence d'une pratique n'en fait pas une bonne pratique.

## 11. Résumé

- Un professionnel est responsable envers son client, les utilisateurs et la société.
- Les principes courants : compétence, honnêteté, confidentialité, intégrité, prise en compte des conséquences.
- Chaque choix de conception est une décision éthique.
- Il faut distinguer erreur, négligence et faute, tout en réparant toujours.
- Face à une pression : identifier, documenter, proposer une alternative, escalader.

## 12. Évaluation finale

Réussissez le quiz à 60 % minimum, puis réfléchissez :

1. Quelle serait votre réaction si un client vous demandait de conserver des données inutiles ?
2. Où passe la limite entre loyauté envers un employeur et protection du public ?
3. Quel projet personnel pourriez-vous améliorer avec la checklist de l'exemple pratique ?
4. Pourquoi documenter par écrit un risque est-il utile ?

=====DIAGRAM=====
flowchart TD
    A["Demande reçue"] --> B{"Est-ce légal ?"}
    B -- "Non" --> R["Refuser et expliquer"]
    B -- "Oui" --> C{"Risque pour des personnes ?"}
    C -- "Non" --> OK["Réaliser avec soin"]
    C -- "Oui" --> D["Proposer une alternative"]
    D --> E{"Accepté ?"}
    E -- "Oui" --> OK
    E -- "Non" --> F["Documenter et escalader"]
=====EXERCISE=====
title: Erreur, négligence ou faute ?
-----STATEMENT-----
Classez chaque situation fictive (erreur honnête, négligence, faute intentionnelle) et dites ce que la personne devrait faire ensuite.

1. Aminata envoie par erreur la liste des élèves à un mauvais destinataire.
2. Drissa laisse le mot de passe administrateur « 1234 » sur le serveur du lycée pendant un an malgré un avertissement.
3. Lassana modifie volontairement des notes dans la base de l'école contre de l'argent.
-----SOLUTION-----
1. **Erreur honnête** : Aminata doit signaler l'incident au responsable, demander la suppression du message et informer les personnes concernées si nécessaire. L'important est de corriger vite et de la transparence.
2. **Négligence** : le danger était connu et aucune précaution normale n'a été prise. Drissa doit changer le mot de passe, vérifier si des accès non autorisés ont eu lieu et adopter une politique de mots de passe.
3. **Faute intentionnelle** : c'est une tromperie volontaire, contraire à l'intégrité et probablement à la loi. Le responsable de l'école devrait être alerté et les notes rétablies à partir des sauvegardes.

La distinction compte parce que la gravité de la responsabilité n'est pas la même, mais dans les trois cas, il faut corriger, informer et réparer.
=====EXERCISE=====
title: Le tableau de la coopérative
-----STATEMENT-----
Reprenez l'exemple de Kadiatou (tableau de cotisations partagé par lien ouvert). Rédigez un plan en cinq mesures pour corriger la situation et proposez comment lui expliquer, avec bienveillance, ce qui n'allait pas. Discutez aussi un argument pour garder le partage ouvert (simplicité) et un argument contre.
-----SOLUTION-----
**Plan en cinq mesures**
1. Fermer immédiatement le lien ouvert.
2. Partager avec des personnes précises, ou réaliser un tableau où chaque adhérente ne voit que sa ligne.
3. Prévenir les adhérentes qu'un partage trop large a eu lieu et leur conseiller de se méfier des appels inconnus.
4. Réduire les données : ne garder que le nom et le montant, retirer les numéros s'ils ne sont pas utiles.
5. Faire une sauvegarde et désigner une personne responsable de l'accès.

**Explication bienveillante** : « Ton intention était bonne, et on gagne du temps ainsi. Mais un lien ouvert se transmet sans qu'on le contrôle. Voici une façon aussi simple et plus sûre. »

**Pour le partage ouvert** : rapidité, aucune connexion à gérer, utile pour un public peu habitué aux outils numériques.

**Contre** : perte de contrôle, exposition de numéros et de montants, confiance des adhérentes en jeu.

**Conclusion** : la simplicité ne doit pas se payer par la perte de confidentialité ; on peut garder un outil simple tout en restreignant l'accès.
=====QUIZ=====
Q: Qu'appelle-t-on « conflit d'intérêts » ?
- Une dispute entre deux clients
* Une situation où l'intérêt personnel peut fausser une décision prise pour autrui
- Une panne de réseau
- Un désaccord sur le prix d'un logiciel
E: Le conflit d'intérêts met en tension l'avantage personnel et le devoir envers le client ou le public.

Q: Quel principe consiste à ne collecter que les données nécessaires ?
- La persistance
* La minimisation
- La duplication
- La synchronisation
E: La minimisation limite les risques : ce qui n'est pas collecté ne peut être ni volé ni mal utilisé.

Q: Laisser un mot de passe administrateur par défaut malgré un avertissement est :
- Une erreur honnête sans conséquence
- Une faute intentionnelle uniquement
* Une négligence
- Un acte de déontologie
E: La négligence est l'absence de précautions normales alors que le risque est connu.

Q: Face à une pression pour livrer sans tests, quelle démarche est la plus responsable ?
- Livrer en silence
* Signaler le risque par écrit et proposer une alternative réaliste
- Démissionner immédiatement dans tous les cas
- Cacher les défauts aux utilisateurs
E: Documenter et proposer une solution permet de protéger les utilisateurs tout en restant professionnel.

Q: Pourquoi « tout le monde le fait » n'est-il pas un bon argument éthique ?
- Parce que c'est toujours faux
* Parce que la fréquence d'une pratique ne prouve pas qu'elle soit juste
- Parce que seuls les ingénieurs ont le droit de décider
- Parce que la loi interdit toute pratique courante
E: Une pratique répandue peut être injuste ou illégale ; il faut l'évaluer sur ses effets et ses principes.

Q: Qui est un lanceur d'alerte ?
- Un hacker qui vend des failles
* Une personne qui signale de bonne foi un danger ou une faute grave
- Un utilisateur qui critique un produit
- Un responsable de la sécurité qui bloque les accès
E: Le lanceur d'alerte agit de bonne foi pour protéger l'intérêt général ; les protections dépendent des textes en vigueur.

Q: Pourquoi tester une application sur un téléphone modeste est-il un enjeu éthique ?
- Pour économiser du temps de développement
* Pour ne pas exclure les personnes qui n'ont pas un appareil récent
- Pour augmenter le prix de l'application
- Pour réduire la taille du code uniquement
E: L'accessibilité matérielle fait partie de la responsabilité : un service inutilisable sur un appareil courant exclut une partie du public.
