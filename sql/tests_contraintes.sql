-- Test 1 : double inscription (user 2 est déjà inscrit au cours 1)
INSERT INTO enrollments (user_id, course_id) VALUES (2, 1);
-- ERREUR copiée ici (colle le message exact)
-- Explication : la contrainte UNIQUE (user_id, course_id) interdit
-- qu'un apprenant s'inscrive deux fois au même cours.

-- Test 2 : progression hors limites
INSERT INTO enrollments (user_id, course_id, progression) VALUES (9, 2, 120);
-- ERREUR copiée ici (colle le message exact)
-- Explication : le CHECK (progression BETWEEN 0 AND 100) refuse 120.