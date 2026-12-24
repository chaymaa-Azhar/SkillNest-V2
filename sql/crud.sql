USE skillnest;
INSERT INTO courses(titre, description_courte, formateur, niveau, langue, duree_heures, prix, note, nb_inscrits, statut, date_publication, category_id),
VALUES ('Node.js', 'Apprenez node js.', 'Youssef Benali', 'intermediaire', 'Fr', 32.5, 49.99, 4.8, 1250, 'publie', '2026-01-15', 1);
update courses set  date_publication = '2026-01-15',statut='publie'where id=26;
update courses set nb_inscrits = nb_inscrits +1 where id=2;
update courses set prix =prix*0.2 where category_id = 1;
delete FROM courses WHERE statut = 'brouillon';
-- test
delete from categories where id=2; 
-- imposible supprimer une categorie FOREIGN KEY delete RESTRICT 
INSERT into courses (titre, description_courte, formateur, niveau, langue, duree_heures, prix, note, nb_inscrits, statut, date_publication, category_id)
VALUES('UI', 'new course', 'laila', 'debutant', 'fr', 0, 0.00, 4.5, 320, 'publie', '2026-01-15', 1);
-- improsible care ckeck la duree_heures>0
INSERT into categories (nom)
VALUES('design degital');
-- immpossible car j'ai deja declarer le nom category unique


