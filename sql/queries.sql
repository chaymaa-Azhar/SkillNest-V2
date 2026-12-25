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

-- 4. Nombre d'inscrits par cours, y compris 0 (LEFT JOIN + COUNT + GROUP BY)
SELECT c.titre, COUNT(e.id) AS nb_reels
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.titre
ORDER BY nb_reels DESC, c.titre;

-- 5. Durée totale des leçons de chaque cours, 0 si aucune leçon (LEFT JOIN + SUM)
SELECT c.titre, COALESCE(SUM(l.duree_minutes), 0) AS duree_totale_min
FROM courses c
LEFT JOIN lessons l ON l.course_id = c.id
GROUP BY c.id, c.titre
ORDER BY duree_totale_min DESC;

-- 6. Apprenants inscrits à au moins 2 cours (GROUP BY + HAVING)
SELECT u.nom, COUNT(e.id) AS nb_cours
FROM users u
INNER JOIN enrollments e ON e.user_id = u.id
GROUP BY u.id, u.nom
HAVING COUNT(e.id) >= 2
ORDER BY nb_cours DESC, u.nom;

-- 7. Comparer nb_inscrits (V1) et le nombre réel d'inscriptions
SELECT c.titre, c.nb_inscrits AS stocke, COUNT(e.id) AS reel,
       c.nb_inscrits - COUNT(e.id) AS ecart
FROM courses c
LEFT JOIN enrollments e ON e.course_id = c.id
GROUP BY c.id, c.titre, c.nb_inscrits
ORDER BY ecart DESC;