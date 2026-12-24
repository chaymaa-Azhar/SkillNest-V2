select*from categories;
select*from courses;
select prix,formateur,titre from courses;
select*from courses where statut=publie and prix =0 and langue =fr and niveau= debutant;
select*from courses where prix  BETWEEN 100 and 300 and titre like 'javascript' and langue in('ar','fr');
select*FROM courses order by date_publication DESC ;
select*FROM courses order by note DESC limit 5;
select DISTINCT formateur from courses;
select*from courses where note is null;
-- j5
SELECT
    COUNT(*)                         AS nb_cours_publies,
    ROUND(AVG(CASE WHEN prix > 0 THEN prix END), 2) AS prix_moyen_payants,
    MAX(prix)                        AS prix_max,
    MIN(prix)                        AS prix_min,
    SUM(nb_inscrits)                 AS total_inscrits,
    SUM(prix * nb_inscrits)          AS chiffre_affaires_theorique
FROM courses
WHERE statut = 'publie';

SELECT niveau, COUNT(*) AS nb_cours
    FROM courses
    GROUP BY niveau;

SELECT formateur, SUM(nb_inscrits) AS total_inscrits
    FROM courses
    GROUP BY formateur
    ORDER BY total_inscrits DESC;

    select formateur , count(*) as nb_cours 
    from courses where statut='publie' 
    group by formateur 
    having count(*) <=3;





