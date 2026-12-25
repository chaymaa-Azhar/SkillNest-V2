# SkillNest V2 : plateforme de cours en ligne (MySQL, PHP PDO et Docker Compose)

## Présentation du projet

SkillNest est une plateforme de cours en ligne, gratuits ou payants. La V1 contenait le catalogue (catégories et cours). La V2 ajoute les comptes, les leçons, les inscriptions, des requêtes multi-tables et une première application PHP.

- **Visiteur** : consulte et filtre les cours publiés, voit les leçons, crée un compte.
- **Apprenant** : se connecte, s'inscrit à un cours, consulte « Mes cours ».
- **Administrateur** : ajoute des cours (enregistrés en brouillon).

## Technologies

- MySQL 8.4
- PHP 8.3 avec Apache et PDO
- Docker et Docker Compose
- HTML et CSS
- Git et GitHub

## Diagrammes

### Cas d'utilisation
![Diagramme de cas d'utilisation](docs/use-case.png)

### ERD
![ERD](docs/erd.png)

## Base de données

| Table | Rôle |
|---|---|
| `categories` | Thèmes des cours |
| `courses` | Catalogue des cours |
| `users` | Comptes (apprenant ou admin), mot de passe haché |
| `lessons` | Leçons d'un cours |
| `enrollments` | Inscriptions (table d'association entre `users` et `courses`) |

**Relations**
- `categories` 1:N `courses`
- `courses` 1:N `lessons`
- `users` N:N `courses`, à travers `enrollments`

**Principales règles**
- Une seule leçon par position dans un cours : `UNIQUE (course_id, position)`.
- Une seule inscription par apprenant et par cours : `UNIQUE (user_id, course_id)`.
- Progression entre 0 et 100, position et durée supérieures à 0 : `CHECK`.
- La suppression d'un cours supprime ses leçons : `ON DELETE CASCADE`.
- Un cours qui a des inscrits ne peut pas être supprimé : `ON DELETE RESTRICT`.

## Lancement avec Docker Compose

```bash
git clone https://github.com/chaymaa-Azhar/SkillNest-V2.git
cd SkillNest-V2
docker compose up -d --build
docker compose ps
```

Application : http://localhost:8080

Au premier démarrage, MySQL exécute automatiquement `sql/schema.sql` puis `sql/seed.sql`.

```bash
# Arrêter le projet (les données sont conservées)
docker compose down

# Repartir d'une base neuve (efface les données)
docker compose down -v
docker compose up -d --build

# Exécuter les requêtes multi-tables
docker compose exec -T db mysql -uroot -proot skillnest -t < sql/queries.sql
```

## Comptes de test

| Rôle | Email | Mot de passe |
|---|---|---|
| Administrateur | `admin@skillnest.ma` | `Test1234!` |
| Apprenant | `sara@mail.com` | `Test1234!` |

## Structure du projet

```text
├── docker-compose.yml
├── Dockerfile
├── sql/            schema.sql, seed.sql, queries.sql, tests_contraintes.sql
├── src/            pages PHP, style.css, config/database.php
├── docs/           diagrammes et documentation
└── screenshots/    captures d'écran
```

## Tests des contraintes

Le fichier `sql/tests_contraintes.sql` contient deux insertions qui doivent échouer :

| Test | Erreur attendue | Raison |
|---|---|---|
| Double inscription | 1062 (Duplicate entry) | `UNIQUE (user_id, course_id)` |
| Progression à 120 | 3819 (Check constraint violated) | `CHECK (progression BETWEEN 0 AND 100)` |

## Pourquoi ne pas se fier à `nb_inscrits` ?

La colonne `courses.nb_inscrits`, héritée de la V1, est une valeur saisie à la main. Le nombre réel d'inscriptions se calcule avec `COUNT` sur la table `enrollments`, et les deux valeurs ne correspondent pas.

Quand la même information est stockée à deux endroits, ils peuvent se contredire. La source fiable est donc `enrollments` :

```sql
SELECT c.titre, c.nb_inscrits AS stocke, COUNT(e.id) AS reel
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.titre, c.nb_inscrits;
```

## Tests de sécurité : injection SQL

### Formulaire de connexion
Saisie dans le champ email : `' OR '1'='1`. La connexion est refusée.

![Injection dans la connexion](screenshots/v2/09-injection-login.png)

### URL d'un cours
URL testée : `course.php?id=' OR '1'='1`. Le résultat est « Cours introuvable ».

![Injection dans l'URL](screenshots/v2/10-injection-url.png)

### Protections utilisées
- Les requêtes qui reçoivent une saisie sont préparées (`prepare` et `execute`) : la saisie reste une donnée et n'est pas exécutée comme du SQL.
- Les textes affichés sont échappés avec `htmlspecialchars`.
- Les mots de passe sont hachés avec `password_hash` et vérifiés avec `password_verify`.

## Documentation

Les concepts du Sprint IV sont regroupés dans [docs/SkillNest_Documentation.pdf](docs/SkillNest_Documentation.pdf).
