# SkillNest — Base de Données Catalogue (MySQL & Docker)

## Présentation du projet
SkillNest souhaite lancer sa plateforme de cours en ligne (gratuits ou payants : Développement Web, Data, Design, Marketing, Langues…). Ce projet consiste à mettre en place une base de données relationnelle fiable en ligne de commande pour structurer le catalogue : chaque cours appartient à une seule catégorie (`1:N`), avec les contraintes d'intégrité nécessaires, l'insertion d'un jeu de données de test, les opérations CRUD, les requêtes de consultation et les statistiques.

## Technologies
- **MySQL** (base de données relationnelle en ligne de commande)
- **Docker** (conteneurisation de la base de données `skillnest-db`)
- **SQL (DDL, DML, DQL)**
- **Git & GitHub** (gestion de version, branches, commits et Pull Requests)

## Informations et types de chaque table

### Table `categories`
Permet de regrouper les cours par thème.

| Colonne | Type SQL | Contraintes / Détails |
| :--- | :--- | :--- |
| `id` | `INT` | `AUTO_INCREMENT`, `PRIMARY KEY` |
| `nom` | `VARCHAR(100)` | `NOT NULL`, `UNIQUE` |
| `description` | `TEXT` | Facultative |
| `date_creation` | `DATE` | `NOT NULL`, valeur par défaut `(CURRENT_DATE)` |

### Table `courses`
Stocke les informations et le suivi de chaque cours, reliée à `categories` via `category_id`.

| Colonne | Type SQL | Contraintes / Détails |
| :--- | :--- | :--- |
| `id` | `INT` | `AUTO_INCREMENT`, `PRIMARY KEY` |
| `titre` | `VARCHAR(150)` | `NOT NULL` |
| `description_courte` | `VARCHAR(255)` | `NOT NULL` |
| `formateur` | `VARCHAR(100)` | `NOT NULL` |
| `niveau` | `ENUM('debutant', 'intermediaire', 'avance')` | `NOT NULL` |
| `langue` | `ENUM('fr', 'ar', 'en')` | `NOT NULL`, défaut `'fr'` |
| `duree_heures` | `INT` | `NOT NULL`, `CHECK (duree_heures > 0)` |
| `prix` | `DECIMAL(8,2)` | `NOT NULL`, défaut `0`, `CHECK (prix >= 0)` |
| `note` | `DECIMAL(2,1)` | Facultative, `CHECK (note BETWEEN 0 AND 5)` |
| `nb_inscrits` | `INT` | `NOT NULL`, défaut `0`, `CHECK (nb_inscrits >= 0)` |
| `statut` | `ENUM('publie', 'brouillon')` | `NOT NULL`, défaut `'brouillon'` |
| `date_publication` | `DATE` | Facultative |
| `category_id` | `INT` | `NOT NULL`, `FOREIGN KEY` vers `categories(id)` avec `ON DELETE RESTRICT` et `ON UPDATE CASCADE` |

## Commandes Docker et MySQL utilisées

### Docker
```bash
# Démarrer le conteneur MySQL
docker start skillnest-db

# Ou créer et lancer un nouveau conteneur MySQL
docker run -d --name skillnest-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 mysql:8.0

# Ouvrir un terminal interactif dans le conteneur
docker exec -it skillnest-db bash
```

### MySQL (en ligne de commande)
```bash
# Se connecter au serveur MySQL
mysql -u root -p

# Vérifier les bases, tables et structure
SHOW DATABASES;
USE skillnest;
SHOW TABLES;
DESCRIBE categories;
DESCRIBE courses;
```

### Exécution des scripts SQL depuis le terminal
```bash
docker exec -i skillnest-db mysql -u root -p < schema.sql
docker exec -i skillnest-db mysql -u root -p < seed.sql
docker exec -i skillnest-db mysql -u root -p < crud.sql
docker exec -i skillnest-db mysql -u root -p < queries.sql
```

## Ordre d'exécution des scripts
Les scripts doivent être exécutés dans cet ordre précis sur une base propre :

1. **`schema.sql`** : supprime la base si elle existe, crée la base `skillnest` ainsi que les tables `categories` et `courses` avec leurs clés et contraintes.
2. **`seed.sql`** : insère les données initiales (catégories et cours) pour alimenter le catalogue et tester les requêtes.
3. **`crud.sql`** : exécute les opérations d'ajout (`INSERT`), de mise à jour (`UPDATE`), de suppression (`DELETE`) ainsi que les tests de contraintes d'intégrité.
4. **`queries.sql`** : exécute les requêtes de consultation du catalogue (filtres, tris, limites, valeurs distinctes/nulles) et les requêtes statistiques (`COUNT`, `AVG`, `ROUND`, `MIN`, `MAX`, `SUM`, `GROUP BY`, `HAVING`).