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
('Développement Web', 'Cours HTML, CSS, JavaScript et frameworks'),
('Base de données', 'Modélisation et requêtes SQL');

SELECT * FROM categories;