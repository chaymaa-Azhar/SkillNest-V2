SET NAMES utf8mb4;
DROP DATABASE IF EXISTS skillnest;
CREATE DATABASE skillnest;
USE skillnest;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    date_creation DATE NOT NULL DEFAULT (CURRENT_DATE)
);

INSERT INTO categories (nom, description) VALUES
('Base de données', 'Modélisation et requêtes SQL');

SELECT * FROM categories;

create TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    description_courte VARCHAR(255) NOT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau ENUM('debutant', 'intermediaire', 'avance') NOT NULL,
    langue ENUM('fr', 'ar', 'en') NOT NULL DEFAULT 'fr',
    duree_heures INT NOT NULL CHECK (duree_heures > 0),
    prix decimal(8,2) not null default 0 check(prix >= 0),
    note DECIMAL(2,1) CHECK (note BETWEEN 0 AND 5),
    nb_inscrits INT NOT NULL DEFAULT 0 CHECK (nb_inscrits >= 0),
    statut ENUM('publie', 'brouillon') NOT NULL DEFAULT 'brouillon',
    date_publication DATE,
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);
SELECT * FROM courses;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin') NOT NULL DEFAULT 'apprenant',
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE lessons (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    position INT NOT NULL CHECK (position > 0),
    duree_minutes INT NOT NULL CHECK (duree_minutes > 0),
    UNIQUE (course_id, position),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE),
    progression INT NOT NULL DEFAULT 0 CHECK (progression BETWEEN 0 AND 100),
    UNIQUE (user_id, course_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE RESTRICT
);





-- identifiant automatique et, tous obligatoires : titre, description courte, formateur, niveau (debutant, intermediaire ou avance), langue (fr, ar ou en, fr par défaut) et durée en heures (supérieure à 0), afin de décrire chaque cours.
-- prix en DH (0 par défaut, jamais négatif),
--     une note facultative entre 0 et 5 avec une décimale, 
--     un nombre d'inscrits (0 par défaut, jamais négatif),
--     un état publié ou brouillon (brouillon par défaut) et
--    une date de publication facultative, afin de suivre la vie de chaque cours (DEFAULT, CHECK).
-- En tant que Product Owner, je veux que chaque cours soit relié à une seule catégorie existante, qu'on ne puisse pas supprimer une catégorie qui contient des cours, et que les cours suivent si l'identifiant d'une catégorie change, afin de protéger le catalogue (FOREIGN KEY, ON DELETE RESTRICT, ON UPDATE CASCADE).
-- En tant que développeur, je vais vérifier mes tables avec SHOW TABLES et DESCRIBE (capture d'écran), afin de prouver qu'elles respectent le besoin.