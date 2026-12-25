-- 1. Cours publiés avec le nom de leur catégorie (INNER JOIN sur 2 tables)
SELECT c.titre, c.formateur, c.prix, cat.nom AS categorie
FROM courses c
INNER JOIN categories cat ON cat.id = c.category_id
WHERE c.statut = 'publie'
ORDER BY cat.nom, c.titre;

-- 2. Leçons du cours 1, dans l'ordre
SELECT l.position, l.titre, l.duree_minutes
FROM lessons l
INNER JOIN courses c ON c.id = l.course_id
WHERE c.id = 1
ORDER BY l.position;

-- 3. Mes cours avec ma progression, apprenant 2 (INNER JOIN sur 3 tables)
SELECT u.nom AS apprenant, c.titre, e.progression, e.date_inscription
FROM enrollments e
INNER JOIN users u ON u.id = e.user_id
INNER JOIN courses c ON c.id = e.course_id
WHERE u.id = 2
ORDER BY e.date_inscription, c.titre;