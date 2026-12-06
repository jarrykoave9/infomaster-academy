-- InfoMaster Academy — contenu initial
-- Les 12 formations sont créées ; seule la formation 1 contient pour l'instant un chapitre rédigé
-- et publié. Les autres restent en 'draft' : elles ne sont pas visibles des apprenants tant que
-- leurs chapitres ne sont pas écrits (aucun faux contenu).

insert into courses (slug, title, description, level, position, status) values
('introduction',        'Introduction à l''informatique',        'Définitions, histoire, fonctionnement général et métiers.', 'beginner',     1,  'published'),
('architecture',        'Architecture des ordinateurs',          'CPU, mémoires, stockage, bus, binaire et hexadécimal.',      'beginner',     2,  'draft'),
('bureautique',         'Bureautique',                           'Word, Excel, PowerPoint, Access, LibreOffice, Google Docs/Sheets.', 'beginner', 3, 'draft'),
('programmation',       'Programmation et algorithmique',        'Logique, algorithmes, Python, JavaScript, Java, C/C++, HTML/CSS.', 'intermediate', 4, 'draft'),
('reseaux',             'Réseaux informatiques',                 'LAN/WAN, IP, DNS, DHCP, modèles OSI et TCP/IP, protocoles.', 'intermediate', 5,  'draft'),
('cybersecurite',       'Cybersécurité et éthique informatique', 'Protection des données, phishing, chiffrement, bonnes pratiques (défensif uniquement).', 'intermediate', 6, 'draft'),
('bases-de-donnees',    'Bases de données',                      'Modélisation, SQL, PostgreSQL, MySQL, SQLite.',              'intermediate', 7,  'draft'),
('developpement-web',   'Développement web',                     'HTML, CSS, JavaScript, APIs, JSON, déploiement.',            'intermediate', 8,  'draft'),
('intelligence-artificielle', 'Intelligence artificielle',       'Machine learning, deep learning, IA générative, usage responsable.', 'advanced', 9, 'draft'),
('systemes-exploitation','Systèmes d''exploitation',             'Windows, Linux, Android, macOS, terminal, permissions.',     'intermediate', 10, 'draft'),
('maintenance',         'Maintenance informatique',              'Diagnostic, entretien, installation, sauvegarde et restauration.', 'beginner', 11, 'draft'),
('technologies-avancees','Technologies avancées',                'Cloud, DevOps, Docker, Git, IoT, Big Data, blockchain.',     'advanced',     12, 'draft');

with c as (select id from courses where slug = 'introduction')
insert into modules (course_id, title, position)
select c.id, t.title, t.pos from c, (values
    ('Comprendre l''informatique', 1),
    ('Histoire et évolution',      2),
    ('Métiers et vocabulaire',     3)
) as t(title, pos);

-- Chapitre pilote rédigé selon la méthode en 12 étapes
with m as (
    select m.id from modules m join courses c on c.id = m.course_id
    where c.slug = 'introduction' and m.position = 1
)
insert into lessons (module_id, title, estimated_minutes, position, status, diagram_mermaid, content_md)
select m.id, 'Qu''est-ce que l''informatique ?', 20, 1, 'published',
$mermaid$flowchart LR
    A[Données en entrée] --> B[Traitement par l'ordinateur]
    B --> C[Résultats en sortie]
    B --> D[(Stockage)]
    D --> B$mermaid$,
$md$
# Qu'est-ce que l'informatique ?

## 1. Présentation de la notion
Chaque jour, vous utilisez l'informatique : téléphone, paiement mobile, message, GPS. Ce chapitre explique ce qui se cache derrière.

## 2. Définition simple
L'**informatique** est la science et la technique du **traitement automatique de l'information** à l'aide de machines : les ordinateurs. Le mot vient de la contraction d'« information » et « automatique ».

## 3. Explication approfondie
Un système informatique reçoit des **données** (texte, nombres, images, sons), les **traite** en suivant des instructions (un **programme**), les **stocke** si nécessaire, puis produit un **résultat**. On résume ce cycle ainsi : **entrée → traitement → sortie**, avec un **stockage** au centre.

Deux éléments travaillent ensemble :
- le **matériel** (hardware) : les composants physiques (processeur, mémoire, écran…) ;
- le **logiciel** (software) : les programmes qui disent au matériel quoi faire.

## 4. Pourquoi cette notion est-elle importante ?
Comprendre ce cycle vous permet de savoir ce que fait réellement un appareil, de mieux choisir vos outils et de poser les bases de tout ce qui suit : programmation, réseaux, sécurité, etc.

## 5. Exemple concret de la vie quotidienne
Vous envoyez de l'argent par mobile : vous saisissez un montant (**entrée**), l'application vérifie votre solde et enregistre l'opération (**traitement** et **stockage**), puis affiche une confirmation (**sortie**).

## 6. Schéma
Voir le diagramme du cycle entrée → traitement → sortie avec stockage, affiché sous ce texte dans l'application.

## 7. Exemple pratique
Une calculatrice : vous tapez `12 + 8` (entrée), le processeur additionne (traitement), l'écran affiche `20` (sortie).

## 8. Exercice d'application
Pour chaque situation, identifiez l'entrée, le traitement et la sortie : (a) rechercher un mot sur un moteur de recherche ; (b) prendre une photo avec un téléphone.

## 9. Quiz de compréhension
Le quiz de ce chapitre est disponible juste après la lecture.

## 10. Correction expliquée
(a) Entrée : le mot tapé. Traitement : le moteur cherche dans son index. Sortie : la liste de résultats.
(b) Entrée : la lumière captée par le capteur. Traitement : conversion en image numérique. Sortie : la photo affichée et enregistrée.

## 11. Résumé
- L'informatique est le traitement automatique de l'information.
- Cycle : entrée → traitement → sortie, avec stockage.
- Matériel + logiciel travaillent ensemble.

## 12. Évaluation finale
Réussissez le quiz avec au moins 60 % pour valider le chapitre.
$md$
from m;

insert into exercises (lesson_id, title, statement_md, solution_md, position)
select l.id, 'Repérer entrée, traitement et sortie',
 E'Pour chaque situation, indiquez l''entrée, le traitement et la sortie :\n(a) rechercher un mot sur un moteur de recherche ;\n(b) prendre une photo avec un téléphone.',
 E'(a) Entrée : le mot tapé. Traitement : recherche dans l''index du moteur. Sortie : liste de résultats.\n(b) Entrée : lumière captée par le capteur. Traitement : conversion en image numérique. Sortie : photo affichée et enregistrée.',
 1
from lessons l where l.title = 'Qu''est-ce que l''informatique ?';

with q as (
    insert into quizzes (lesson_id, title, pass_percent)
    select l.id, 'Quiz — Qu''est-ce que l''informatique ?', 60
    from lessons l where l.title = 'Qu''est-ce que l''informatique ?'
    returning id
)
insert into quiz_questions (quiz_id, prompt, options, correct_index, explanation, position)
select q.id, t.prompt, t.options::jsonb, t.correct, t.expl, t.pos from q, (values
 ('Que signifie traiter l''information de façon automatique ?',
  '["La modifier à la main","La faire traiter par une machine suivant des instructions","La supprimer","La imprimer"]', 1,
  'Le traitement automatique est réalisé par une machine qui exécute un programme.', 1),
 ('Quel est le cycle de base d''un système informatique ?',
  '["Sortie → entrée → traitement","Entrée → traitement → sortie","Traitement → sortie → entrée","Stockage → impression"]', 1,
  'On reçoit des données (entrée), on les traite, puis on produit un résultat (sortie).', 2),
 ('Lequel de ces éléments est un logiciel ?',
  '["Le processeur","L''écran","Une application de messagerie","Le clavier"]', 2,
  'Un logiciel est un programme ; les autres éléments sont du matériel.', 3)
) as t(prompt, options, correct, expl, pos);
