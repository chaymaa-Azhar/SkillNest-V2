use skillnest;
INSERT INTO categories(nom,description) VALUES
('design degital','ui et ux'),
('Data', 'Analyse, statistiques et machine learning'),
('Marketing', 'Marketing digital, SEO et publicité en ligne'),
('Langues', 'Apprendre et perfectionner une langue'),
('Gestion de projet', 'Méthodes agiles et organisation du travail'),
('Développement Web', 'HTML, CSS, JavaScript et frameworks');

insert INTO courses(titre, description_courte, formateur, niveau, langue, duree_heures, prix, note, nb_inscrits, statut, date_publication, category_id)VALUES
('HTML et CSS pour débutants', 'Construire sa première page web', 'Sara Benali', 'debutant', 'fr', 10, 0.00, 4.6, 310, 'publie', '2026-01-12', 1),
('JavaScript pour débutants', 'Les bases du langage JavaScript', 'Sara Benali', 'debutant', 'fr', 12, 199.00, 4.5, 245, 'publie', '2026-01-28', 1),
('JavaScript avancé', 'Closures, asynchrone et modules', 'Sara Benali', 'avance', 'fr', 18, 349.00, 4.7, 98, 'publie', '2026-03-15', 1),
('React de zéro à pro', 'Créer des interfaces avec React', 'Youssef El Amrani', 'intermediaire', 'fr', 20, 299.00, 4.4, 156, 'publie', '2026-04-02', 1),
('Node.js and Express', 'Build REST APIs with Node.js', 'Youssef El Amrani', 'intermediaire', 'en', 16, 279.00, 4.3, 87, 'publie', '2026-05-10', 1),
('Introduction à PHP et MySQL', 'Sites dynamiques en arabe', 'Youssef El Amrani', 'intermediaire', 'ar', 22, 249.00, 4.1, 64, 'publie', '2026-02-20', 1),
('Introduction à SQL', 'Requêtes SQL pour débutants', 'Khadija Alaoui', 'debutant', 'fr', 8, 0.00, 4.8, 520, 'publie', '2026-01-20', 2),
('Python pour la data', 'Analyser des données avec Python', 'Khadija Alaoui', 'intermediaire', 'fr', 24, 299.00, 4.6, 210, 'publie', '2026-03-05', 2),
('Tableaux de bord avec Power BI', 'Visualisation de données interactive', 'Khadija Alaoui', 'intermediaire', 'fr', 14, 229.00, 4.2, 132, 'publie', '2026-06-18', 2),
('Machine Learning Basics', 'First steps in machine learning', 'Khadija Alaoui', 'avance', 'en', 30, 499.00, 4.7, 75, 'publie', '2026-08-25', 2),
('Statistiques pour la data', 'Les statistiques essentielles en arabe', 'Omar Tazi', 'debutant', 'ar', 10, 0.00, 4.0, 190, 'publie', '2026-02-09', 2),
('Design UI avec Figma', 'Maquettes et prototypes', 'Imane Chraibi', 'debutant', 'fr', 12, 179.00, 4.5, 143, 'publie', '2026-02-25', 3),
('Illustrator en arabe', 'Créer des illustrations vectorielles', 'Imane Chraibi', 'intermediaire', 'ar', 18, 219.00, 4.2, 58, 'publie', '2026-07-07', 3),
('Design System Mastery', 'Build scalable design systems', 'Imane Chraibi', 'avance', 'en', 20, 389.00, NULL, 12, 'publie', '2026-11-03', 3),
('Marketing digital pour débutants', 'Les fondamentaux du marketing en ligne', 'Omar Tazi', 'debutant', 'fr', 9, 149.00, 4.4, 280, 'publie', '2026-03-18', 4),
('SEO et référencement', 'Améliorer sa visibilité sur Google', 'Omar Tazi', 'intermediaire', 'fr', 11, 189.00, 4.1, 101, 'publie', '2026-04-14', 4),
('Publicité sur les réseaux sociaux', 'Campagnes Facebook et Instagram', 'Omar Tazi', 'intermediaire', 'ar', 13, 169.00, 3.9, 77, 'publie', '2026-09-09', 4),
('Email Marketing', 'Automate email campaigns', 'Hamza Idrissi', 'avance', 'en', 10, 249.00, NULL, 8, 'publie', '2026-10-20', 4),
('Anglais professionnel', 'Communiquer en anglais au travail', 'Salma Bennani', 'intermediaire', 'fr', 20, 0.00, 4.6, 405, 'publie', '2026-01-15', 5),
('Arabe pour débutants', 'Alphabet et vocabulaire de base', 'Karim Fassi', 'debutant', 'ar', 14, 99.00, 4.5, 167, 'publie', '2026-07-21', 5),
('Gestion de projet Agile', 'Scrum et Kanban en pratique', 'Hamza Idrissi', 'debutant', 'fr', 10, 0.00, 4.7, 233, 'publie', '2026-09-30', 6),
('TypeScript en pratique', 'Typage statique pour JavaScript', 'Youssef El Amrani', 'intermediaire', 'fr', 14, 229.00, NULL, 0, 'brouillon', NULL, 1),
('SQL avancé', 'Jointures, sous-requêtes et index', 'Khadija Alaoui', 'avance', 'fr', 16, 319.00, NULL, 0, 'brouillon', NULL, 2),
('Motion Design', 'Animer ses créations graphiques', 'Imane Chraibi', 'avance', 'fr', 15, 269.00, NULL, 0, 'brouillon', NULL, 3),
('Espagnol pour débutants', 'Bases de la conversation en espagnol', 'Karim Fassi', 'debutant', 'fr', 12, 119.00, NULL, 0, 'brouillon', NULL, 5);







-- 
-- 6 catégories et 25 cours
-- (3 niveaux, 3 langues, 8 formateurs, 5 cours gratuits, 4 brouillons, publiés sur plusieurs mois), 